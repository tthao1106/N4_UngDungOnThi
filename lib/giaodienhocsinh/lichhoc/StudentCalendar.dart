import 'package:flutter/material.dart';

class StudentMonthCalendar extends StatefulWidget {
  const StudentMonthCalendar({super.key, this.onDayTenTap});

  final VoidCallback? onDayTenTap;

  @override
  State<StudentMonthCalendar> createState() => _StudentMonthCalendarState();
}

class _StudentMonthCalendarState extends State<StudentMonthCalendar> {
  DateTime _month = DateTime(2026, 10);
  DateTime _selectedDate = DateTime(2026, 10, 10);

  static const Set<int> _daysWithEvents = {3, 12, 17, 24, 31};
  static const List<String> _weekdays = [
    'T2',
    'T3',
    'T4',
    'T5',
    'T6',
    'T7',
    'CN',
  ];

  void _changeMonth(int offset) {
    setState(() {
      _month = DateTime(_month.year, _month.month + offset);
      final lastDay = DateUtils.getDaysInMonth(_month.year, _month.month);
      _selectedDate = DateTime(
        _month.year,
        _month.month,
        _selectedDate.day.clamp(1, lastDay).toInt(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstWeekday = DateTime(_month.year, _month.month).weekday - 1;
    final daysInMonth = DateUtils.getDaysInMonth(_month.year, _month.month);
    final weekCount = ((firstWeekday + daysInMonth) / 7).ceil();
    final dayCount = weekCount * 7;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEEE),
        border: Border.all(color: const Color(0xFFE2E7F0)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => _changeMonth(-1),
                icon: const Icon(Icons.chevron_left),
                visualDensity: VisualDensity.compact,
                tooltip: 'Tháng trước',
              ),
              Expanded(
                child: Text(
                  'Tháng ${_month.month}, ${_month.year}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF000000),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _changeMonth(1),
                icon: const Icon(Icons.chevron_right),
                visualDensity: VisualDensity.compact,
                tooltip: 'Tháng sau',
              ),
            ],
          ),
          Row(
            children: [
              for (final weekday in _weekdays)
                Expanded(
                  child: Center(
                    child: Text(
                      weekday,
                      style: const TextStyle(
                        color: Color(0xFF5B6472),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dayCount,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final day = index - firstWeekday + 1;
              final date = DateTime(_month.year, _month.month, day);
              final isCurrentMonth = day >= 1 && day <= daysInMonth;
              final isSelected = DateUtils.isSameDay(date, _selectedDate);
              final hasEvents = isCurrentMonth && _daysWithEvents.contains(day);

              return Semantics(
                button: true,
                selected: isSelected,
                label: '${date.day}/${date.month}/${date.year}',
                child: InkWell(
                  onTap: !isCurrentMonth
                      ? null
                      : () {
                          setState(() => _selectedDate = date);
                          if (date.day == 10) {
                            widget.onDayTenTap?.call();
                          }
                        },
                  borderRadius: BorderRadius.circular(10),
                  child: Center(
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFFC8888)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : isCurrentMonth
                                  ? const Color(0xFF000000)
                                  : const Color(0xFFBEBEBE),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          SizedBox(
                            height: 4,
                            child: hasEvents && !isSelected
                                ? const CircleAvatar(
                                    radius: 2,
                                    backgroundColor: Color(0xFF4587E0),
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class StudentWeekCalendar extends StatefulWidget {
  const StudentWeekCalendar({super.key});

  @override
  State<StudentWeekCalendar> createState() => _StudentWeekCalendarState();
}

class _StudentWeekCalendarState extends State<StudentWeekCalendar> {
  static const List<String> _weekdays = [
    'T2',
    'T3',
    'T4',
    'T5',
    'T6',
    'T7',
    'CN',
  ];
  static const Set<int> _daysWithEvents = {5, 6, 10, 11};
  DateTime _selectedDate = DateTime(2026, 10, 10);

  @override
  Widget build(BuildContext context) {
    final monday = _selectedDate.subtract(
      Duration(days: _selectedDate.weekday - DateTime.monday),
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (var index = 0; index < 7; index++)
            Expanded(
              child: Builder(
                builder: (context) {
                  final date = monday.add(Duration(days: index));
                  final selected = DateUtils.isSameDay(date, _selectedDate);
                  final hasEvents = _daysWithEvents.contains(date.day);

                  return Semantics(
                    button: true,
                    selected: selected,
                    label: '${date.day}/${date.month}/${date.year}',
                    child: InkWell(
                      onTap: () => setState(() => _selectedDate = date),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 62),
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFF2463D5)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _weekdays[index],
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF5B6472),
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${date.day}',
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF202124),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 3),
                            SizedBox(
                              height: 5,
                              child: hasEvents && !selected
                                  ? const CircleAvatar(
                                      radius: 2,
                                      backgroundColor: Color(0xFFFC8888),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
