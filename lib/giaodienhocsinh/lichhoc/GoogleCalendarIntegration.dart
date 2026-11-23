import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'LichHocData.dart';

String _calendarDateTime(DateTime date, TimeOfDay time) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');

  return '$year$month${day}T$hour${minute}00';
}

Future<void> openGoogleCalendar(
  BuildContext context,
  HocSchedule schedule,
) async {
  final uri = Uri.https('calendar.google.com', '/calendar/render', {
    'action': 'TEMPLATE',
    'text': '${schedule.title} - ${schedule.subject}',
    'dates':
        '${_calendarDateTime(schedule.date, schedule.startTime)}'
        '/${_calendarDateTime(schedule.date, schedule.endTime)}',
    'ctz': 'Asia/Ho_Chi_Minh',
    'details': schedule.note.isEmpty
        ? 'Môn học: ${schedule.subject}'
        : 'Môn học: ${schedule.subject}\n${schedule.note}',
  });

  try {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lịch đã lưu trong ứng dụng nhưng không mở được Google Calendar.',
          ),
        ),
      );
    }
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Lịch đã lưu trong ứng dụng nhưng không mở được Google Calendar: $error',
          ),
        ),
      );
    }
  }
}
