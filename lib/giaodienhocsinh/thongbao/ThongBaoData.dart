import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';

class TBColors {
  static const bg = Color(0xFFF7F9FC);
  static const ink = Color(0xFF30394B);
  static const muted = Color(0xFF7D8797);
  static const mint = Color(0xFFD8F2E8);
  static const teal = Color(0xFF358C7C);
  static const blue = Color(0xFFDDEEFF);
  static const lavender = Color(0xFFEAE2FA);
  static const cream = Color(0xFFFFF0D8);
  static const pink = Color(0xFFFFE6EB);
}

class TBItem {
  final String id;
  final String type;
  final String title;
  final String message;
  final String time;
  final String date;
  final String subject;
  final String detail;
  final bool important;
  bool read;

  TBItem({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.time,
    required this.date,
    this.subject = '',
    this.detail = '',
    this.important = false,
    this.read = false,
  });

  factory TBItem.fromApiJson(Map<String, dynamic> json) {
    final id = json['notificationId'];
    if (id == null) {
      throw const FormatException('Thông báo thiếu mã định danh.');
    }

    final rawDate = json['receivedDate'] ?? json['sentDate'];
    final date = rawDate is String
        ? DateTime.tryParse(rawDate)?.toLocal()
        : null;
    String twoDigits(int value) => value.toString().padLeft(2, '0');
    final content = (json['content'] ?? '').toString();

    return TBItem(
      id: id.toString(),
      type: 'Thông báo hệ thống',
      title: (json['title'] ?? '').toString(),
      message: content,
      detail: content,
      time: date == null
          ? ''
          : '${twoDigits(date.hour)}:${twoDigits(date.minute)}',
      date: date == null
          ? ''
          : '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year}',
      read: json['isRead'] == true,
    );
  }
}

class TBStore {
  static final ValueNotifier<int> revision = ValueNotifier(0);

  static bool enabled = true;
  static bool loading = false;
  static String? error;

  static final Map<String, bool> categories = {
    'Nhắc lịch học': true,
    'Bài tập mới': true,
    'Kết quả làm bài': true,
    'Nhắc ôn tập': true,
    'Tài liệu mới': true,
    'Tập trung học': true,
  };

  static final List<TBItem> items = [];

  static void notify() {
    revision.value++;
  }

  static Future<void> refresh() async {
    loading = true;
    error = null;
    notify();
    try {
      final response = await ApiService.get('/api/Notifications');
      if (response is! List) {
        throw const FormatException('Danh sách thông báo trả về không hợp lệ.');
      }
      final loadedItems = response.map((value) {
        if (value is! Map) {
          throw const FormatException('Dữ liệu thông báo không hợp lệ.');
        }
        return TBItem.fromApiJson(Map<String, dynamic>.from(value));
      }).toList();
      items
        ..clear()
        ..addAll(loadedItems);
    } catch (exception) {
      error = '$exception';
    } finally {
      loading = false;
      notify();
    }
  }

  static Future<void> markRead(TBItem item) async {
    if (item.read) return;
    item.read = true;
    notify();
    try {
      await ApiService.post(
        '/api/Notifications/${Uri.encodeComponent(item.id)}/read',
        const {},
      );
    } catch (_) {
      item.read = false;
      notify();
      rethrow;
    }
  }

  static Future<void> markAllRead() async {
    final unreadItems = items.where((item) => !item.read).toList();
    if (unreadItems.isEmpty) return;
    for (final item in items) {
      item.read = true;
    }
    notify();
    try {
      await ApiService.post('/api/Notifications/read-all', const {});
    } catch (_) {
      for (final item in unreadItems) {
        item.read = false;
      }
      notify();
      rethrow;
    }
  }

  static Future<void> delete(TBItem item) async {
    final index = items.indexOf(item);
    if (index < 0) return;
    items.remove(item);
    notify();
    try {
      await ApiService.delete(
        '/api/Notifications/${Uri.encodeComponent(item.id)}',
      );
    } catch (_) {
      items.insert(index, item);
      notify();
      rethrow;
    }
  }

  static int get unread => items.where((item) => !item.read).length;

  static bool visible(TBItem item) {
    return enabled && (categories[item.type] ?? true);
  }
}

IconData tbIcon(String type) {
  switch (type) {
    case 'Nhắc lịch học':
      return Icons.event_note_rounded;
    case 'Bài tập mới':
      return Icons.assignment_rounded;
    case 'Kết quả làm bài':
      return Icons.emoji_events_rounded;
    case 'Nhắc ôn tập':
      return Icons.auto_stories_rounded;
    case 'Tài liệu mới':
      return Icons.folder_copy_rounded;
    default:
      return Icons.timer_rounded;
  }
}

Color tbTint(String type) {
  switch (type) {
    case 'Nhắc lịch học':
      return TBColors.mint;
    case 'Bài tập mới':
      return TBColors.blue;
    case 'Kết quả làm bài':
      return TBColors.cream;
    case 'Nhắc ôn tập':
      return TBColors.lavender;
    case 'Tài liệu mới':
      return TBColors.pink;
    default:
      return TBColors.mint;
  }
}
