
import 'package:flutter/material.dart';

import 'LichHocData.dart';

const _calendarPink = Color(0xFFFC8888);
const _calendarBlue = Color(0xFF4587E0);

class StudentMonthCalendar extends StatefulWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime>? onDateSelected;
  final VoidCallback? onDayTenTap;

  const StudentMonthCalendar({
    super.key,
    this.selectedDate,
    this.onDateSelected,
    this.onDayTenTap,
  });

  @override
  State<StudentMonthCalendar> createState() =>
      _StudentMonthCalendarState();
}

class _StudentMonthCalendarState extends State<StudentMonthCalendar> {
  late DateTime _month;
  late DateTime _selected;

  static const weekdays = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedDate ?? DateTime.now();
    _month = DateTime(_selected.year, _selected.month);
  }

  @override
  void didUpdateWidget(covariant StudentMonthCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.selectedDate != null &&
        !DateUtils.isSameDay(widget.selectedDate, _selected)) {
      _selected = widget.selectedDate!;
      _month = DateTime(_selected.year, _selected.month);
    }
  }

  void _changeMonth(int offset) {
    setState(() {
      _month = DateTime(_month.year, _month.month + offset);
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstWeekday =
        DateTime(_month.year, _month.month, 1).weekday - 1;
    final daysInMonth =
        DateUtils.getDaysInMonth(_month.year, _month.month);
    final cellCount =
        ((firstWeekday + daysInMonth + 6) ~/ 7) * 7;

    return ValueListenableBuilder<List<HocSchedule>>(
      valueListenable: LichHocData.schedules,
      builder: (context, schedules, _) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F8FC),
            border: Border.all(color: const Color(0xFFE2E7F0)),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => _changeMonth(-1),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Text(
                      'Tháng ${_month.month}, ${_month.year}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _changeMonth(1),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
              Row(
                children: [
                  for (final day in weekdays)
                    Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5B6472),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cellCount,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final day = index - firstWeekday + 1;

                  if (day < 1 || day > daysInMonth) {
                    return const SizedBox.shrink();
                  }

                  final date =
                      DateTime(_month.year, _month.month, day);
                  final selected =
                      DateUtils.isSameDay(date, _selected);
                  final today =
                      DateUtils.isSameDay(date, DateTime.now());
                  final hasEvents = schedules.any(
                    (item) => DateUtils.isSameDay(item.date, date),
                  );

                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () {
                      setState(() => _selected = date);
                      widget.onDateSelected?.call(date);

                      if (day == 10) {
                        widget.onDayTenTap?.call();
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: selected
                            ? _calendarPink
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: today && !selected
                            ? Border.all(color: _calendarBlue)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$day',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF16202E),
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (hasEvents)
                            Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selected
                                    ? Colors.white
                                    : _calendarBlue,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class StudentWeekCalendar extends StatefulWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime>? onDateSelected;

  const StudentWeekCalendar({
    super.key,
    this.selectedDate,
    this.onDateSelected,
  });

  @override
  State<StudentWeekCalendar> createState() =>
      _StudentWeekCalendarState();
}

class _StudentWeekCalendarState extends State<StudentWeekCalendar> {
  late DateTime _selected;

  static const weekdays = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedDate ?? DateTime.now();
  }

  @override
  void didUpdateWidget(covariant StudentWeekCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedDate != null) {
      _selected = widget.selectedDate!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final monday = DateTime(
      _selected.year,
      _selected.month,
      _selected.day - _selected.weekday + 1,
    );

    return ValueListenableBuilder<List<HocSchedule>>(
      valueListenable: LichHocData.schedules,
      builder: (context, schedules, _) {
        return Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F3F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: List.generate(7, (index) {
              final date = monday.add(Duration(days: index));
              final selected =
                  DateUtils.isSameDay(date, _selected);
              final hasEvents = schedules.any(
                (item) => DateUtils.isSameDay(item.date, date),
              );

              return Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() => _selected = date);
                    widget.onDateSelected?.call(date);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFF2463D5)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          weekdays[index],
                          style: TextStyle(
                            fontSize: 10,
                            color: selected
                                ? Colors.white
                                : const Color(0xFF5B6472),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${date.day}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: selected
                                ? Colors.white
                                : const Color(0xFF16202E),
                          ),
                        ),
                        const SizedBox(height: 5),
                        SizedBox(
                          height: 5,
                          child: hasEvents
                              ? Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: selected
                                        ? Colors.white
                                        : _calendarPink,
                                  ),
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
