import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

import 'StudentCalendar.dart';
import 'ThemLichHoc.dart';
import 'LichHocData.dart';
import 'GoogleCalendarIntegration.dart';

class ChiTietLichHoc extends StatefulWidget {
  final DateTime? selectedDate;

  const ChiTietLichHoc({super.key, this.selectedDate});

  @override
  State<ChiTietLichHoc> createState() => ChiTietLichHocState();
}

class ChiTietLichHocState extends State<ChiTietLichHoc> {
  late DateTime selectedDate;
  bool _isUpdatingSchedule = false;

  static const blue = Color(0xFF4587E0);
  static const pink = Color(0xFFFC8888);

  @override
  void initState() {
    super.initState();
    selectedDate = widget.selectedDate ?? DateTime.now();
  }

  Future<void> _addSchedule() async {
    final result = await Navigator.push<Object?>(
      context,
      MaterialPageRoute(builder: (_) => ThemLichHoc(initialDate: selectedDate)),
    );
    if (result is HocSchedule && mounted) {
      await openGoogleCalendar(context, result);
    }
  }

  Future<void> _editSchedule(HocSchedule item) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ThemLichHoc(schedule: item)),
    );
  }

  Future<void> _deleteSchedule(HocSchedule item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Xóa lịch học'),
        content: Text('Bạn muốn xóa "${item.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _updateSchedule(() => LichHocData.delete(item.id));
    }
  }

  Future<void> _toggleCompleted(HocSchedule item) async {
    await _updateSchedule(() => LichHocData.toggleCompleted(item.id));
  }

  Future<void> _updateSchedule(Future<void> Function() update) async {
    if (_isUpdatingSchedule) return;
    setState(() => _isUpdatingSchedule = true);
    try {
      await update();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Không cập nhật được lịch học: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isUpdatingSchedule = false);
    }
  }

  Widget _scheduleCard(HocSchedule item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 56,
            child: Column(
              children: [
                Text(
                  LichHocData.timeText(item.startTime),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 3,
                  height: 90,
                  decoration: BoxDecoration(
                    color: pink.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  LichHocData.timeText(item.endTime),
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F9FF),
                border: Border.all(color: const Color(0xFFE2E7F0)),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE0E0),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.menu_book_outlined,
                          color: pink,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            decoration: item.completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Môn học: ${item.subject}',
                    style: const TextStyle(color: Color(0xFF5B6472)),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Thời gian: '
                    '${LichHocData.timeText(item.startTime)} - '
                    '${LichHocData.timeText(item.endTime)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF5B6472),
                    ),
                  ),
                  if (item.note.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(item.note, style: const TextStyle(fontSize: 13)),
                  ],
                  const SizedBox(height: 12),
                  const Divider(),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      TextButton.icon(
                        onPressed: _isUpdatingSchedule
                            ? null
                            : () => _toggleCompleted(item),
                        icon: Icon(
                          item.completed
                              ? Icons.undo
                              : Icons.check_circle_outline,
                          size: 18,
                        ),
                        label: Text(
                          item.completed ? 'Chưa hoàn thành' : 'Hoàn thành',
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _editSchedule(item),
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text('Sửa'),
                      ),
                      TextButton.icon(
                        onPressed: () => openGoogleCalendar(context, item),
                        icon: const Icon(Icons.event_outlined, size: 18),
                        label: const Text('Google Calendar'),
                      ),
                      TextButton.icon(
                        onPressed: _isUpdatingSchedule
                            ? null
                            : () => _deleteSchedule(item),
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: const Text('Xóa'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: Colors.white),
      appBar: AppBar(
        title: const Text(
          'Lịch học',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFBEFF1),
        actions: [
          IconButton(
            onPressed: _addSchedule,
            icon: const Icon(Icons.add_circle_outline),
            tooltip: 'Thêm lịch học',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedDate = selectedDate.subtract(
                      const Duration(days: 7),
                    );
                  });
                },
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Text(
                  'Tháng ${selectedDate.month}, ${selectedDate.year}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedDate = selectedDate.add(const Duration(days: 7));
                  });
                },
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          const SizedBox(height: 12),
          StudentWeekCalendar(
            selectedDate: selectedDate,
            onDateSelected: (date) {
              setState(() => selectedDate = date);
            },
          ),
          const SizedBox(height: 20),
          ValueListenableBuilder<List<HocSchedule>>(
            valueListenable: LichHocData.schedules,
            builder: (context, _, __) {
              final items = LichHocData.onDate(selectedDate);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F7FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            LichHocData.dayTitle(selectedDate),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          '${items.length} lịch học',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF5B6472),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (items.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 45),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.event_busy_outlined,
                              size: 56,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Ngày này chưa có lịch học',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: _addSchedule,
                              icon: const Icon(Icons.add),
                              label: const Text('Thêm lịch học'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...items.map(_scheduleCard),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
