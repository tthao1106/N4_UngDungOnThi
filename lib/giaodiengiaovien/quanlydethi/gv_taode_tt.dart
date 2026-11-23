import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/exam_draft.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tc.dart';

/// Tạo đề - Bước 1: Thông tin đề
class GvTOBC1 extends StatefulWidget {
  /// true khi mở từ "Tiếp tục soạn / Sửa và gửi lại" (giữ nguyên bản nháp đã nạp)
  final bool keepDraft;
  const GvTOBC1({super.key, this.keepDraft = false});
  @override
  State<GvTOBC1> createState() => _GvTOBC1State();
}

class _GvTOBC1State extends State<GvTOBC1> {
  final _name = TextEditingController();
  final _desc = TextEditingController();
  final _duration = TextEditingController();
  final _target = TextEditingController();
  String _type = 'Luyện tập';

  @override
  void initState() {
    super.initState();
    if (!widget.keepDraft) ExamDraft.reset();
    _name.text = ExamDraft.name;
    _desc.text = ExamDraft.description;
    _duration.text = '${ExamDraft.duration}';
    _target.text = '${ExamDraft.target}';
    _type = ExamDraft.examType;
  }

  @override
  void dispose() {
    _name.dispose();
    _desc.dispose();
    _duration.dispose();
    _target.dispose();
    super.dispose();
  }

  InputDecoration _dec(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: tsMuted(13),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: kBorder)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: kBorder)),
      );

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(top: 14, bottom: 6), child: Text(t, style: tsBody(13, FontWeight.w700)));

  void _next() {
    final dur = int.tryParse(_duration.text.trim()) ?? 0;
    final target = int.tryParse(_target.text.trim()) ?? 0;
    if (_name.text.trim().isEmpty) return toast(context, 'Nhập tên đề.', error: true);
    if (dur <= 0) return toast(context, 'Thời gian làm bài phải lớn hơn 0.', error: true);
    if (target <= 0) return toast(context, 'Số câu phải lớn hơn 0.', error: true);
    ExamDraft.name = _name.text.trim();
    ExamDraft.description = _desc.text.trim();
    ExamDraft.duration = dur;
    ExamDraft.target = target;
    ExamDraft.examType = _type;
    Navigator.push(context, MaterialPageRoute(builder: (_) => GvTOBC2ThCNg()));
  }

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: ExamDraft.examId == null ? 'Tạo đề' : 'Sửa đề',
      showBack: true,
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ExamSteps(current: 0),
        _label('Tên đề'),
        TextField(controller: _name, decoration: _dec('VD: Thi thử Toán 04')),
        _label('Môn học'),
        AppCard(child: Text(QuanLyStore.gv.mon, style: tsBody(14))),
        _label('Số câu dự kiến'),
        TextField(controller: _target, keyboardType: TextInputType.number, decoration: _dec('VD: 40')),
        _label('Loại đề'),
        Row(children: [
          for (final t in ['Thi thử', 'Luyện tập'])
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(t),
                selected: _type == t,
                selectedColor: kBlue,
                labelStyle: tsBody(12, FontWeight.w600, _type == t ? Colors.white : kMuted),
                onSelected: (_) => setState(() => _type = t),
              ),
            ),
        ]),
        _label('Thời gian làm bài (phút)'),
        TextField(controller: _duration, keyboardType: TextInputType.number, decoration: _dec('VD: 50')),
        _label('Mô tả (không bắt buộc)'),
        TextField(controller: _desc, minLines: 2, maxLines: 5, decoration: _dec('Mô tả ngắn về đề thi')),
        const SizedBox(height: 20),
        PrimaryButton('Tiếp tục', onTap: _next),
      ]),
    );
  }
}

/// Thanh 3 bước: Thông tin / Chọn câu hỏi / Xem lại
class ExamSteps extends StatelessWidget {
  final int current;
  const ExamSteps({super.key, required this.current});
  @override
  Widget build(BuildContext context) {
    const names = ['Thông tin', 'Chọn câu hỏi', 'Xem lại'];
    return Row(children: [
      for (var i = 0; i < names.length; i++)
        Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i == 2 ? 0 : 6),
            padding: const EdgeInsets.symmetric(vertical: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: i == current ? kBlue : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: i == current ? kBlue : kBorder),
            ),
            child: Text(names[i], style: tsBody(12, FontWeight.w600, i == current ? Colors.white : kMuted)),
          ),
        ),
    ]);
  }
}
