
import 'package:flutter/material.dart';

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

  static final ValueNotifier<List<HocSchedule>> schedules =
      ValueNotifier<List<HocSchedule>>([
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
  ]);

  static DateTime onlyDate(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static List<HocSchedule> onDate(DateTime date) {
    final result = schedules.value.where(
      (item) => DateUtils.isSameDay(item.date, date),
    ).toList();

    result.sort(
      (a, b) => minutes(a.startTime).compareTo(minutes(b.startTime)),
    );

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

  static int minutes(TimeOfDay time) =>
      time.hour * 60 + time.minute;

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

  static void add(HocSchedule item) {
    schedules.value = [...schedules.value, item];
  }

  static void update(HocSchedule item) {
    schedules.value = [
      for (final old in schedules.value)
        if (old.id == item.id) item else old,
    ];
  }

  static void delete(String id) {
    schedules.value =
        schedules.value.where((item) => item.id != id).toList();
  }

  static void toggleCompleted(String id) {
    schedules.value = [
      for (final item in schedules.value)
        if (item.id == id)
          item.copyWith(completed: !item.completed)
        else
          item,
    ];
  }
}
