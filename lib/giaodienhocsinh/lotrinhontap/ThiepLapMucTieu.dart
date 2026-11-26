import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/DuLieuLoTrinh.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class ThiepLapMucTieu extends StatefulWidget {
  const ThiepLapMucTieu({super.key, this.goal});

  final MucTieuOnTap? goal;

  @override
  State<ThiepLapMucTieu> createState() => _ThiepLapMucTieuState();
}

class _ThiepLapMucTieuState extends State<ThiepLapMucTieu> {
  static const Color blue = Color(0xFF3159C9);
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  DateTime? _targetDate;
  bool _isSaving = false;

  bool get _isEditing => widget.goal != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.goal?.tenMucTieu ?? '',
    );
    _targetDate = widget.goal?.ngayThi;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final today = MucTieuOnTap.dateOnly(DateTime.now());
    final oldDate = widget.goal?.ngayThi;
    final firstDate = oldDate != null && oldDate.isBefore(today)
        ? MucTieuOnTap.dateOnly(oldDate)
        : today;
    final lastDate = DateTime(today.year + 10);
    final currentDate = _targetDate ?? oldDate ?? today;
    final initialDate = currentDate.isBefore(firstDate)
        ? firstDate
        : currentDate.isAfter(lastDate)
        ? lastDate
        : currentDate;

    final selected = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: 'Chọn ngày mục tiêu',
    );

    if (selected != null && mounted) {
      setState(() {
        _targetDate = MucTieuOnTap.dateOnly(selected);
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final date = _targetDate;
    if (date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng chọn ngày mục tiêu.')),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      if (_isEditing) {
        await DuLieuLoTrinh.capNhat(
          widget.goal!.copyWith(
            tenMucTieu: _titleController.text,
            ngayThi: date,
          ),
        );
      } else {
        await DuLieuLoTrinh.them(_titleController.text, date);
      }

      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không lưu được mục tiêu: $error')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  String get _dateLabel {
    final date = _targetDate;
    if (date == null) return 'Chọn ngày trên lịch';
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: const Color(0xFFEEF1F7),
      ),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: Text(
          _isEditing ? 'Sửa mục tiêu' : 'Tạo mục tiêu',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Bạn đang hướng tới điều gì?',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const Text(
                'Đặt tên mục tiêu và chọn ngày cần đạt được để theo dõi đếm ngược.',
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                autofocus: !_isEditing,
                maxLength: 80,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'Tên mục tiêu',
                  hintText: 'Ví dụ: Thi tốt nghiệp THPT',
                  filled: true,
                  fillColor: StudentTheme.surface(context),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Hãy nhập tên mục tiêu.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _isSaving ? null : _selectDate,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: StudentTheme.surface(context),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: StudentTheme.border(
                        context,
                        light: const Color(0xFFD8DEEA),
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_month_outlined, color: blue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ngày mục tiêu',
                              style: TextStyle(
                                color: StudentTheme.mutedTextColor(
                                  const Color(0xFF70758A),
                                ),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              _dateLabel,
                              style: TextStyle(
                                color: _targetDate == null
                                    ? StudentTheme.mutedTextColor(
                                        const Color(0xFF70758A),
                                      )
                                    : StudentTheme.textColor(
                                        const Color(0xFF202124),
                                      ),
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isSaving
                          ? null
                          : () => Navigator.pop(context),
                      child: const Text('Hủy'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _isSaving ? null : _save,
                      style: FilledButton.styleFrom(backgroundColor: blue),
                      child: _isSaving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(_isEditing ? 'Lưu thay đổi' : 'Tạo mục tiêu'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
