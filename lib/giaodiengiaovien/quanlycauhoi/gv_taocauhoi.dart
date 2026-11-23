import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_importexcel.dart';

/// Tạo / sửa câu hỏi trắc nghiệm (Lưu nháp hoặc Gửi duyệt).
class GvTOCUHI extends StatefulWidget {
  final String? questionId; // null = tạo mới
  const GvTOCUHI({super.key, this.questionId});
  @override
  State<GvTOCUHI> createState() => _GvTOCUHIState();
}

class _GvTOCUHIState extends State<GvTOCUHI> {
  static const _letters = ['A', 'B', 'C', 'D'];

  final _content = TextEditingController();
  final _explain = TextEditingController();
  final _answers = List.generate(4, (_) => TextEditingController());
  String? _topic;
  String? _level;
  int _correct = 0;
  bool _tuLuan = QuanLyStore.monTuLuan; // môn Ngữ văn: câu tự luận
  final _goiY = TextEditingController();

  @override
  void initState() {
    super.initState();
    final q = widget.questionId == null ? null : QuanLyStore.layCauHoi(widget.questionId!);
    if (q != null) {
      _content.text = q.content;
      _explain.text = q.explanation;
      _topic = q.topicName;
      _level = q.difficulty;
      _tuLuan = q.isEssay;
      if (q.isEssay) _goiY.text = q.answers.first.content;
      for (final a in q.answers.where((a) => !q.isEssay)) {
        final i = _letters.indexOf(a.letter);
        if (i < 0) continue;
        _answers[i].text = a.content;
        if (a.isCorrect) _correct = i;
      }
    } else {
      _topic = QuanLyStore.chuyenDe.isEmpty ? null : QuanLyStore.chuyenDe.first;
    }
  }

  @override
  void dispose() {
    _content.dispose();
    _explain.dispose();
    _goiY.dispose();
    for (final c in _answers) {
      c.dispose();
    }
    super.dispose();
  }

  void _save(bool submit) {
    try {
      QuanLyStore.luuCauHoi(
        QuanLyStore.gv,
        id: widget.questionId,
        content: _content.text,
        difficulty: _level,
        topic: _topic ?? 'Tổng hợp đề thi',
        tuLuan: _tuLuan,
        explanation: _explain.text,
        guiDuyet: submit,
        answers: _tuLuan
            ? [DapAn('T', _goiY.text, true)]
            : [for (var i = 0; i < 4; i++) DapAn(_letters[i], _answers[i].text, i == _correct)],
      );
      toast(context, submit ? 'Đã gửi Trưởng bộ môn duyệt.' : 'Đã lưu nháp.');
      gvKetThucLuong(context);
    } on LoiNghiepVu catch (e) {
      toast(context, e.message, error: true);
    }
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

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: widget.questionId == null ? 'Tạo câu hỏi' : 'Sửa câu hỏi',
      showBack: true,
      actions: [
        if (widget.questionId == null)
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GvImportExcel())),
            child: Text('Import Excel', style: tsBody(12, FontWeight.w600, kBlue)),
          ),
      ],
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _label('Môn học'),
        AppCard(child: Text(QuanLyStore.gv.mon, style: tsBody(14))),
        _label('Loại câu hỏi'),
        Wrap(spacing: 8, children: [
          for (final t in const [MapEntry(false, 'Trắc nghiệm'), MapEntry(true, 'Tự luận')])
            ChoiceChip(
              label: Text(t.value),
              selected: _tuLuan == t.key,
              selectedColor: kBlue,
              labelStyle: tsBody(12, FontWeight.w600, _tuLuan == t.key ? Colors.white : kMuted),
              onSelected: widget.questionId == null ? (_) => setState(() => _tuLuan = t.key) : null,
            ),
        ]),
        if (QuanLyStore.chuyenDe.isNotEmpty) ...[
          _label('Chuyên đề'),
          DropdownButtonFormField<String>(
            initialValue: QuanLyStore.chuyenDe.contains(_topic) ? _topic : null,
            decoration: _dec('Chọn chuyên đề'),
            items: [for (final t in QuanLyStore.chuyenDe) DropdownMenuItem(value: t, child: Text(t))],
            onChanged: (v) => setState(() => _topic = v),
          ),
        ],
        _label('Mức độ (không bắt buộc)'),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final l in kMucDo)
            ChoiceChip(
              label: Text(l),
              selected: _level == l,
              selectedColor: kBlue,
              labelStyle: tsBody(12, FontWeight.w600, _level == l ? Colors.white : kMuted),
              onSelected: (_) => setState(() => _level = l),
            ),
        ]),
        _label('Nội dung câu hỏi'),
        TextField(controller: _content, minLines: 3, maxLines: 8, decoration: _dec('Nhập nội dung (công thức Toán viết dạng \$...\$)')),
        if (_tuLuan) ...[
          _label('Gợi ý trả lời / đáp án'),
          TextField(controller: _goiY, minLines: 4, maxLines: 10, decoration: _dec('Nhập gợi ý trả lời...')),
        ] else ...[
          _label('Đáp án (chọn đáp án đúng)'),
          for (var i = 0; i < 4; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(children: [
                Radio<int>(value: i, groupValue: _correct, activeColor: kGreen, onChanged: (v) => setState(() => _correct = v!)),
                Expanded(child: TextField(controller: _answers[i], decoration: _dec('${_letters[i]}.'))),
              ]),
            ),
        ],
        _label('Giải thích đáp án'),
        TextField(controller: _explain, minLines: 3, maxLines: 8, decoration: _dec('Nhập lời giải chi tiết...')),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(child: PrimaryButton('Lưu nháp', outlined: true, onTap: () => _save(false))),
          const SizedBox(width: 10),
          Expanded(child: PrimaryButton('Gửi duyệt', onTap: () => _save(true))),
        ]),
      ]),
    );
  }
}
