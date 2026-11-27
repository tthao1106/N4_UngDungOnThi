import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Nhập lý do từ chối câu hỏi. Pop(true) khi thành công.
class TbmNhPLDoTChI extends StatefulWidget {
  final String questionId;
  const TbmNhPLDoTChI({super.key, required this.questionId});
  @override
  State<TbmNhPLDoTChI> createState() => _TbmNhPLDoTChIState();
}

class _TbmNhPLDoTChIState extends State<TbmNhPLDoTChI> {
  static const _reasons = ['Sai đáp án', 'Trùng câu hỏi', 'Sai mức độ', 'Lỗi chính tả', 'Khác'];
  String? _reason;
  final _detail = TextEditingController();

  @override
  void dispose() {
    _detail.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = [if (_reason != null) _reason!, if (_detail.text.trim().isNotEmpty) _detail.text.trim()].join(': ');
    if (text.isEmpty) return toast(context, 'Chọn hoặc nhập lý do từ chối.', error: true);
    try {
      await QuanLyStore.tuChoiCauHoi(widget.questionId, text);
      if (!mounted) return;
      Navigator.pop(context, true);
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Lý do từ chối',
      showBack: true,
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Lý do từ chối', style: tsBody(13, FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final r in _reasons)
            ChoiceChip(
              label: Text(r),
              selected: _reason == r,
              selectedColor: kBlue,
              labelStyle: tsBody(12, FontWeight.w600, _reason == r ? Colors.white : kMuted),
              onSelected: (_) => setState(() => _reason = r),
            ),
        ]),
        const SizedBox(height: 16),
        Text('Chi tiết gửi giáo viên', style: tsBody(13, FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(
          controller: _detail,
          minLines: 4,
          maxLines: 8,
          decoration: InputDecoration(
            hintText: 'VD: Đáp án B chưa chính xác, đề nghị kiểm tra lại cách giải.',
            hintStyle: tsMuted(13),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: kBorder)),
          ),
        ),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(child: PrimaryButton('Huỷ', outlined: true, onTap: () => Navigator.pop(context, false))),
          const SizedBox(width: 10),
          Expanded(child: PrimaryButton('Xác nhận từ chối', color: kRed, onTap: _submit)),
        ]),
      ]),
    );
  }
}
