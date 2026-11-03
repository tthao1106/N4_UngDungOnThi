
import 'package:flutter/material.dart';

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
  final int id;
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
}

class TBStore {
  static final ValueNotifier<int> revision = ValueNotifier(0);

  static bool enabled = true;

  static final Map<String, bool> categories = {
    'Nhắc lịch học': true,
    'Bài tập mới': true,
    'Kết quả làm bài': true,
    'Nhắc ôn tập': true,
    'Tài liệu mới': true,
    'Tập trung học': true,
  };

  static final List<TBItem> items = [
    TBItem(
      id: 1,
      type: 'Nhắc lịch học',
      title: 'Sắp đến giờ học Toán',
      message: 'Bạn có lịch học Toán sau 30 phút.',
      time: '10:00',
      date: '24/10/2026',
      subject: 'Toán',
      detail: 'Thời gian: 10:30 - 12:00\n'
          'Nội dung: Ôn tập đạo hàm và làm bài tập.',
      important: true,
    ),
    TBItem(
      id: 2,
      type: 'Bài tập mới',
      title: 'Bài tập Hàm số',
      message:
          'Giáo viên đã đăng bài tập “Hàm số” cho môn Toán.',
      time: '08:30',
      date: '24/10/2026',
      subject: 'Toán',
      detail: 'Hãy vào mục Ôn tập để xem nội dung bài tập mới.',
    ),
    TBItem(
      id: 3,
      type: 'Kết quả làm bài',
      title: 'Kết quả bài kiểm tra',
      message:
          'Bạn đã hoàn thành bài kiểm tra Tiếng Anh. '
          'Điểm: 8.5/10.',
      time: '07:15',
      date: '24/10/2026',
      subject: 'Tiếng Anh',
      detail: 'Tiếp tục luyện tập để cải thiện kết quả.',
      read: true,
    ),
    TBItem(
      id: 4,
      type: 'Nhắc ôn tập',
      title: 'Ôn lại câu trả lời sai',
      message: 'Bạn có một số câu hỏi cần ôn tập lại.',
      time: '19:00',
      date: '23/10/2026',
      subject: 'Toán',
      detail: 'Xem lại lời giải và ghi chú các câu đã làm sai.',
      important: true,
    ),
    TBItem(
      id: 5,
      type: 'Tài liệu mới',
      title: 'Tài liệu ôn tập mới',
      message: 'Có tài liệu mới trong thư viện ôn tập.',
      time: '15:20',
      date: '23/10/2026',
      detail: 'Mở mục Tài liệu ghi chú để xem tài liệu mới.',
      read: true,
    ),
    TBItem(
      id: 6,
      type: 'Tập trung học',
      title: 'Duy trì thói quen học tập',
      message:
          'Đừng quên hoàn thành phiên tập trung hôm nay nhé!',
      time: '09:00',
      date: '22/10/2026',
      detail:
          'Bạn có thể tạo phiên tập trung 25 phút để bắt đầu.',
    ),
  ];

  static void notify() {
    revision.value++;
  }

  static void markRead(TBItem item) {
    item.read = true;
    notify();
  }

  static void markAllRead() {
    for (final item in items) {
      item.read = true;
    }
    notify();
  }

  static void delete(TBItem item) {
    items.remove(item);
    notify();
  }

  static int get unread =>
      items.where((item) => !item.read).length;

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
