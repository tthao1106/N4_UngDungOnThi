import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

import 'LichHocData.dart';

class ThemLichHoc extends StatefulWidget {
  final DateTime? initialDate;
  final HocSchedule? schedule;

  const ThemLichHoc({super.key, this.initialDate, this.schedule});

  @override
  State<ThemLichHoc> createState() => ThemLichHocState();
}

class ThemLichHocState extends State<ThemLichHoc> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  final subjects = const [
    'Toán',
    'Ngữ văn',
    'Tiếng Anh',
    'Vật lý',
    'Hóa học',
    'Sinh học',
    'Lịch sử',
    'Địa lý',
    'Khác',
  ];

  String subject = 'Toán';
  late DateTime selectedDate;
  TimeOfDay startTime = const TimeOfDay(hour: 8, minute: 30);
  TimeOfDay endTime = const TimeOfDay(hour: 10, minute: 0);
  bool _isSaving = false;

  static const pink = Color(0xFFFC8888);
  static const blue = Color(0xFF4587E0);

  bool get editing => widget.schedule != null;

  @override
  void initState() {
    super.initState();

    final old = widget.schedule;
    final initialDate = LichHocData.onlyDate(
      widget.initialDate ?? DateTime.now(),
    );
    selectedDate =
        old?.date ??
        (LichHocData.isPastDate(initialDate)
            ? LichHocData.onlyDate(DateTime.now())
            : initialDate);

    if (old != null) {
      _titleController.text = old.title;
      _noteController.text = old.note;
      subject = old.subject;
      startTime = old.startTime;
      endTime = old.endTime;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _chooseDate() async {
    final today = LichHocData.onlyDate(DateTime.now());
    final date = await showDatePicker(
      context: context,
      initialDate: LichHocData.isPastDate(selectedDate) ? today : selectedDate,
      firstDate: today,
      lastDate: DateTime(2100),
      helpText: 'Chọn ngày học',
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> _chooseTime({required bool isStart}) async {
    final selected = await showTimePicker(
      context: context,
      initialTime: isStart ? startTime : endTime,
      helpText: isStart ? 'Chọn giờ bắt đầu' : 'Chọn giờ kết thúc',
    );

    if (selected != null) {
      setState(() {
        if (isStart) {
          startTime = selected;
        } else {
          endTime = selected;
        }
      });
    }
  }

  Future<void> _save() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    if (!editing && LichHocData.isPastDate(selectedDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Không thể tạo lịch học trong ngày đã qua.'),
        ),
      );
      return;
    }

    if (LichHocData.minutes(endTime) <= LichHocData.minutes(startTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Giờ kết thúc phải sau giờ bắt đầu.')),
      );
      return;
    }

    final old = widget.schedule;

    final item = HocSchedule(
      id: old?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      subject: subject,
      date: LichHocData.onlyDate(selectedDate),
      startTime: startTime,
      endTime: endTime,
      note: _noteController.text.trim(),
      completed: old?.completed ?? false,
    );

    setState(() => _isSaving = true);
    try {
      if (editing) {
        await LichHocData.update(item);
      } else {
        await LichHocData.add(item);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Không lưu được lịch học: $error')),
        );
      }
      return;
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          editing
              ? 'Cập nhật lịch học thành công!'
              : 'Thêm lịch học thành công!',
        ),
      ),
    );

    Navigator.pop(context, editing ? true : item);
  }

  Widget _fieldTitle(String title, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          if (required) const Text(' *', style: TextStyle(color: Colors.red)),
        ],
      ),
    );
  }

  Widget _selectionBox({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFCFD5DE)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: blue),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
            const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: Colors.white),
      appBar: AppBar(
        title: Text(
          editing ? 'Chỉnh sửa lịch học' : 'Thêm lịch học',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFBEFF1),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              _fieldTitle('Tên lịch học', required: true),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Ví dụ: Ôn tập Hàm số',
                  prefixIcon: const Icon(Icons.edit_note_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Vui lòng nhập tên lịch học';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 22),

              _fieldTitle('Môn học', required: true),
              DropdownButtonFormField<String>(
                initialValue: subject,
                isExpanded: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.school_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: subjects.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => subject = value);
                  }
                },
              ),

              const SizedBox(height: 22),

              _fieldTitle('Ngày học', required: true),
              _selectionBox(
                icon: Icons.calendar_month_outlined,
                text: LichHocData.dateText(selectedDate),
                onTap: _chooseDate,
              ),

              const SizedBox(height: 22),

              _fieldTitle('Thời gian', required: true),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Bắt đầu',
                          style: TextStyle(color: Color(0xFF5B6472)),
                        ),
                        const SizedBox(height: 8),
                        _selectionBox(
                          icon: Icons.access_time,
                          text: LichHocData.timeText(startTime),
                          onTap: () => _chooseTime(isStart: true),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Kết thúc',
                          style: TextStyle(color: Color(0xFF5B6472)),
                        ),
                        const SizedBox(height: 8),
                        _selectionBox(
                          icon: Icons.access_time,
                          text: LichHocData.timeText(endTime),
                          onTap: () => _chooseTime(isStart: false),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              _fieldTitle('Ghi chú'),
              TextFormField(
                controller: _noteController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Nhập nội dung học tập, mục tiêu...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _save,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(
                    _isSaving
                        ? 'Đang lưu...'
                        : editing
                        ? 'Lưu thay đổi'
                        : 'Lưu lịch học',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Hủy bỏ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
