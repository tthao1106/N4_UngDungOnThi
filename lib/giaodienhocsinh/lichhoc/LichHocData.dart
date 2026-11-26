import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/ChinhSuaThongTinCaNhan.dart';

class HocSchedule {
  final String id;
  final String title;
  final String subject;
  final DateTime date;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final String note;
  final bool completed;

  const HocSchedule({
    required this.id,
    required this.title,
    required this.subject,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.note = '',
    this.completed = false,
  });

  factory HocSchedule.fromJson(Map<String, dynamic> json) {
    final date = DateTime.parse(json['date'] as String);

    return HocSchedule(
      id: json['id'] as String,
      title: json['title'] as String,
      subject: json['subject'] as String,
      date: LichHocData.onlyDate(date),
      startTime: TimeOfDay(
        hour: json['startHour'] as int,
        minute: json['startMinute'] as int,
      ),
      endTime: TimeOfDay(
        hour: json['endHour'] as int,
        minute: json['endMinute'] as int,
      ),
      note: json['note'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'subject': subject,
    'date': date.toIso8601String(),
    'startHour': startTime.hour,
    'startMinute': startTime.minute,
    'endHour': endTime.hour,
    'endMinute': endTime.minute,
    'note': note,
    'completed': completed,
  };

  HocSchedule copyWith({
    String? title,
    String? subject,
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    String? note,
    bool? completed,
  }) {
    return HocSchedule(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      note: note ?? this.note,
      completed: completed ?? this.completed,
    );
  }
}

class LichHocData {
  LichHocData._();

  static final SharedPreferencesAsync _storage = SharedPreferencesAsync();
  static const FlutterSecureStorage _legacyStorage = FlutterSecureStorage();
  static const String _storageKeyPrefix = 'student_schedules_';
  static String? _loadedKey;
  static String? _loadingKey;
  static Future<void>? _loadFuture;

  static List<HocSchedule> _sampleSchedules() => [
    HocSchedule(
      id: 'demo-1',
      title: 'Làm đề trắc nghiệm',
      subject: 'Toán',
      date: DateTime(2026, 11, 2),
      startTime: const TimeOfDay(hour: 8, minute: 30),
      endTime: const TimeOfDay(hour: 10, minute: 0),
      note: 'Luyện tập câu hỏi chương 1',
    ),
    HocSchedule(
      id: 'demo-2',
      title: 'Ôn tập lý thuyết',
      subject: 'Toán',
      date: DateTime(2026, 11, 2),
      startTime: const TimeOfDay(hour: 13, minute: 30),
      endTime: const TimeOfDay(hour: 15, minute: 0),
      note: 'Ôn lại kiến thức trọng tâm',
    ),
    HocSchedule(
      id: 'demo-3',
      title: 'Làm bài tập',
      subject: 'Vật lý',
      date: DateTime(2026, 11, 3),
      startTime: const TimeOfDay(hour: 7, minute: 0),
      endTime: const TimeOfDay(hour: 8, minute: 30),
    ),
  ];

  static final ValueNotifier<List<HocSchedule>> schedules =
      ValueNotifier<List<HocSchedule>>(_sampleSchedules());

  static String _keyForCurrentStudent() {
    final email =
        StudentProfile.data.value['email']?.trim().toLowerCase() ?? '';
    final encodedEmail = base64Url
        .encode(utf8.encode(email))
        .replaceAll('=', '');
    return '$_storageKeyPrefix$encodedEmail';
  }

  static Future<void> load() async {
    final key = _keyForCurrentStudent();
    if (_loadedKey == key) return;
    if (_loadingKey == key && _loadFuture != null) {
      await _loadFuture;
      return;
    }

    _loadingKey = key;
    final future = _loadFromStorage(key);
    _loadFuture = future;
    try {
      await future;
    } finally {
      if (_loadingKey == key) {
        _loadingKey = null;
        _loadFuture = null;
      }
    }
  }

  static Future<void> _loadFromStorage(String key) async {
    var stored = await _storage.getString(key);
    if (stored == null) {
      stored = await _legacyStorage.read(key: key);
      if (stored != null) {
        await _storage.setString(key, stored);
      }
    }

    if (stored != null) {
      final decoded = jsonDecode(stored);
      if (decoded is! List) {
        throw const FormatException('Dữ liệu lịch học không hợp lệ.');
      }

      schedules.value = decoded.map((item) {
        if (item is! Map) {
          throw const FormatException('Lịch học không hợp lệ.');
        }
        return HocSchedule.fromJson(Map<String, dynamic>.from(item));
      }).toList();
    } else {
      schedules.value = _sampleSchedules();
    }
    _loadedKey = key;
  }

  static DateTime onlyDate(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool isPastDate(DateTime date) =>
      onlyDate(date).isBefore(onlyDate(DateTime.now()));

  static List<HocSchedule> onDate(DateTime date) {
    final result = schedules.value
        .where((item) => DateUtils.isSameDay(item.date, date))
        .toList();

    result.sort((a, b) => minutes(a.startTime).compareTo(minutes(b.startTime)));

    return result;
  }

  static List<HocSchedule> upcoming() {
    final now = DateTime.now();

    final result = schedules.value.where((item) {
      final end = DateTime(
        item.date.year,
        item.date.month,
        item.date.day,
        item.endTime.hour,
        item.endTime.minute,
      );
      return !end.isBefore(now);
    }).toList();

    result.sort((a, b) {
      final compareDate = a.date.compareTo(b.date);
      if (compareDate != 0) return compareDate;
      return minutes(a.startTime).compareTo(minutes(b.startTime));
    });

    return result;
  }

  static int minutes(TimeOfDay time) => time.hour * 60 + time.minute;

  static String timeText(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';

  static String dateText(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/${date.year}';

  static String dayTitle(DateTime date) {
    const days = [
      'Thứ Hai',
      'Thứ Ba',
      'Thứ Tư',
      'Thứ Năm',
      'Thứ Sáu',
      'Thứ Bảy',
      'Chủ Nhật',
    ];

    return '${days[date.weekday - 1]}, '
        '${date.day} tháng ${date.month}, ${date.year}';
  }

  static String relativeDate(DateTime date) {
    final today = onlyDate(DateTime.now());
    final target = onlyDate(date);
    final difference = target.difference(today).inDays;

    if (difference == 0) return 'Hôm nay';
    if (difference == 1) return 'Ngày mai';
    if (difference == -1) return 'Hôm qua';

    return dateText(date);
  }

  static Future<void> add(HocSchedule item) async {
    if (isPastDate(item.date)) {
      throw ArgumentError('Không thể tạo lịch học trong ngày đã qua.');
    }
    await load();
    final updated = [...schedules.value, item];
    await _save(updated);
    schedules.value = updated;
  }

  static Future<void> update(HocSchedule item) async {
    await load();
    final updated = [
      for (final old in schedules.value)
        if (old.id == item.id) item else old,
    ];
    await _save(updated);
    schedules.value = updated;
  }

  static Future<void> delete(String id) async {
    await load();
    final updated = schedules.value.where((item) => item.id != id).toList();
    await _save(updated);
    schedules.value = updated;
  }

  static Future<void> toggleCompleted(String id) async {
    await load();
    final updated = [
      for (final item in schedules.value)
        if (item.id == id) item.copyWith(completed: !item.completed) else item,
    ];
    await _save(updated);
    schedules.value = updated;
  }

  static Future<void> _save(List<HocSchedule> items) async {
    final key = _keyForCurrentStudent();
    await _storage.setString(
      key,
      jsonEncode(items.map((item) => item.toJson()).toList()),
    );
    _loadedKey = key;
  }
}
