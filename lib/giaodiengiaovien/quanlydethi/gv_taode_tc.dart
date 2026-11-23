import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/exam_draft.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_td.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tt.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_xemtt.dart';

/// Tạo đề - Bước 2: chọn câu hỏi thủ công (chỉ câu ĐÃ DUYỆT)
class GvTOBC2ThCNg extends StatefulWidget {
  const GvTOBC2ThCNg({super.key});
  @override
  State<GvTOBC2ThCNg> createState() => _GvTOBC2ThCNgState();
}

class _GvTOBC2ThCNgState extends State<GvTOBC2ThCNg> {
  String _q = '';

  void _toggle(CauHoi q) {
    setState(() {
      if (ExamDraft.questions.containsKey(q.id)) {
        ExamDraft.questions.remove(q.id);
      } else {
        ExamDraft.questions[q.id] = q;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final picked = ExamDraft.questions.length;
    final items = QuanLyStore.cauHoi(QuanLyStore.gv, status: TT.daDuyet, tuKhoa: _q);
    return ScreenShell(
      title: ExamDraft.examId == null ? 'Tạo đề' : 'Sửa đề',
      showBack: true,
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(children: [
            const ExamSteps(current: 1),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: PrimaryButton('Chọn thủ công', onTap: null)),
              const SizedBox(width: 8),
              Expanded(
                child: PrimaryButton('Tự động theo mức độ', outlined: true, onTap: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GvTOBC2TNg()));
                }),
              ),
            ]),
            const SizedBox(height: 10),
            SearchBox(hint: 'Tìm câu hỏi đã duyệt...', onChanged: (v) => setState(() => _q = v)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Đã chọn $picked / ${ExamDraft.target} câu', style: tsBody(13, FontWeight.w700)),
            ),
          ]),
        ),
        Expanded(
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), children: [
            if (items.isEmpty) const EmptyNote('Chưa có câu hỏi đã duyệt.'),
            for (final q in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  onTap: () => _toggle(q),
                  child: Row(children: [
                    Checkbox(value: ExamDraft.questions.containsKey(q.id), onChanged: (_) => _toggle(q), activeColor: kBlue),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(plain(q.content), maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(13)),
                        const SizedBox(height: 4),
                        difficultyPill(q.difficulty),
                      ]),
                    ),
                  ]),
                ),
              ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: PrimaryButton('Quay lại', outlined: true, onTap: () => Navigator.pop(context))),
            const SizedBox(width: 10),
            Expanded(
              child: PrimaryButton('Tiếp tục', onTap: picked == 0
                  ? null
                  : () => Navigator.push(context, MaterialPageRoute(builder: (_) => GvTOBC3()))),
            ),
          ]),
        ),
      ]),
    );
  }
}
