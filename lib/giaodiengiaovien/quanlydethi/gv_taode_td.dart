import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/exam_draft.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tc.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tt.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_xemtt.dart';

/// Tạo đề - Bước 2: tạo ngẫu nhiên từ câu hỏi đã duyệt
class GvTOBC2TNg extends StatefulWidget {
  const GvTOBC2TNg({super.key});
  @override
  State<GvTOBC2TNg> createState() => _GvTOBC2TNgState();
}

class _GvTOBC2TNgState extends State<GvTOBC2TNg> {
  final Map<String, int> _need = {for (final l in kMucDo) l: 0};
  bool _byLevel = false; // chỉ dùng được khi câu hỏi có mức độ
  int _any = ExamDraft.target;

  int get _sum => _byLevel ? _need.values.fold(0, (a, b) => a + b) : _any;

  void _gen() {
    final (chon, thieu) = _byLevel
        ? QuanLyStore.tuDongChon(byDifficulty: {for (final e in _need.entries) if (e.value > 0) e.key: e.value})
        : QuanLyStore.tuDongChon(total: _any);
    if (chon.isEmpty) return toast(context, 'Không có câu hỏi đã duyệt phù hợp.', error: true);
    ExamDraft.questions.clear();
    for (final q in chon) {
      ExamDraft.questions[q.id] = q;
    }
    if (thieu.isNotEmpty) {
      toast(context, 'Không đủ câu hỏi ở một số mục: ${thieu.entries.map((e) => '${e.key} thiếu ${e.value}').join(', ')}.');
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => GvTOBC3()));
  }

  Widget _stepper(int value, ValueChanged<int> onChanged) => Row(children: [
        IconButton(onPressed: value > 0 ? () => onChanged(value - 1) : null, icon: const Icon(Icons.remove_circle_outline)),
        SizedBox(width: 28, child: Text('$value', textAlign: TextAlign.center, style: tsBody(14, FontWeight.w700))),
        IconButton(onPressed: () => onChanged(value + 1), icon: const Icon(Icons.add_circle_outline)),
      ]);

  @override
  Widget build(BuildContext context) {
    final stock = QuanLyStore.tonKho();
    final all = stock.values.fold(0, (a, b) => a + b);
    return ScreenShell(
      title: ExamDraft.examId == null ? 'Tạo đề' : 'Sửa đề',
      showBack: true,
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ExamSteps(current: 1),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
            child: PrimaryButton('Chọn thủ công', outlined: true, onTap: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GvTOBC2ThCNg()));
            }),
          ),
          const SizedBox(width: 8),
          Expanded(child: PrimaryButton('Tự động theo mức độ', onTap: null)),
        ]),
        const SizedBox(height: 12),
        if (QuanLyStore.coMucDo) AppCard(
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('Chọn số câu theo từng mức độ', style: tsBody(13)),
            subtitle: Text('Tắt = lấy ngẫu nhiên bất kỳ mức độ', style: tsMuted(11)),
            value: _byLevel,
            onChanged: (v) => setState(() => _byLevel = v),
          ),
        ),
        const SizedBox(height: 12),
        if (!_byLevel || !QuanLyStore.coMucDo)
          AppCard(
            child: Row(children: [
              Expanded(child: Text('Số câu ngẫu nhiên\n(có $all câu đã duyệt)', style: tsBody(13))),
              _stepper(_any, (v) => setState(() => _any = v)),
            ]),
          )
        else
          for (final l in kMucDo)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                child: Row(children: [
                  Expanded(child: Text('$l\ncó ${stock[l] ?? 0} câu', style: tsBody(13))),
                  _stepper(_need[l]!, (v) => setState(() => _need[l] = v)),
                ]),
              ),
            ),
        const SizedBox(height: 8),
        Text('Tổng: $_sum / ${ExamDraft.target} câu', style: tsBody(13, FontWeight.w700)),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: PrimaryButton('Quay lại', outlined: true, onTap: () => Navigator.pop(context))),
          const SizedBox(width: 10),
          Expanded(child: PrimaryButton('Tạo đề ngẫu nhiên', onTap: _sum == 0 ? null : _gen)),
        ]),
      ]),
    );
  }
}
