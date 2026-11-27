import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/exam_draft.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tt.dart';

/// Bước 3 "Xem lại" của luồng tạo đề (examId == null)
/// hoặc màn xem chi tiết một đề đã có (examId != null).
class GvTOBC3 extends StatefulWidget {
  final String? examId;
  const GvTOBC3({super.key, this.examId});
  @override
  State<GvTOBC3> createState() => _GvTOBC3State();
}

class _GvTOBC3State extends State<GvTOBC3> {
  bool _all = false;
  NguoiDung get me => QuanLyStore.gv;
  bool _busy = false;

  Future<void> _save(bool submit) async {
    if (_busy) return; // chống bấm 2 lần
    _busy = true;
    try {
      await ExamDraft.luu(me, guiDuyet: submit);
      if (!mounted) return;
      toast(context, submit ? 'Đã gửi Trưởng bộ môn duyệt.' : 'Đã lưu nháp.');
      gvKetThucLuong(context);
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    } finally {
      _busy = false;
    }
  }

  Widget _levels(List<CauHoi> qs) {
    final count = <String, int>{};
    for (final q in qs) {
      final k = q.difficulty ?? 'Chưa phân loại';
      count[k] = (count[k] ?? 0) + 1;
    }
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Số câu theo mức độ', style: tsBody(13, FontWeight.w700)),
        const SizedBox(height: 6),
        for (final e in count.entries)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(children: [
              Expanded(child: Text(e.key, style: tsBody(12, FontWeight.w500))),
              Text('${e.value} câu', style: tsBody(12)),
            ]),
          ),
      ]),
    );
  }

  Widget _questionList(List<CauHoi> qs) {
    final shown = _all ? qs : qs.take(5).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Text('Xem trước câu hỏi (${qs.length})', style: tsBody(13, FontWeight.w700))),
        if (qs.length > 5)
          InkWell(onTap: () => setState(() => _all = !_all), child: Text(_all ? 'Thu gọn' : 'Xem tất cả', style: tsBody(12, FontWeight.w600, kBlue))),
      ]),
      const SizedBox(height: 8),
      for (var i = 0; i < shown.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: AppCard(child: Text('Câu ${i + 1}. ${plain(shown[i].content)}', maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(12, FontWeight.w500))),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.examId != null) return _detail();
    final qs = ExamDraft.questions.values.toList();
    return ScreenShell(
      title: ExamDraft.examId == null ? 'Tạo đề' : 'Sửa đề',
      showBack: true,
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ExamSteps(current: 2),
        const SizedBox(height: 12),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ExamDraft.name, style: tsBody(15, FontWeight.w700)),
            const SizedBox(height: 4),
            Text('${me.mon} · ${ExamDraft.examType} · ${qs.length} câu · ${ExamDraft.duration} phút', style: tsMuted(12)),
            if (ExamDraft.description.isNotEmpty) ...[const SizedBox(height: 4), Text(ExamDraft.description, style: tsMuted(12))],
          ]),
        ),
        const SizedBox(height: 12),
        _levels(qs),
        const SizedBox(height: 12),
        _questionList(qs),
        const SizedBox(height: 16),
        PrimaryButton('Gửi Trưởng bộ môn duyệt', color: kGreen, onTap: () => _save(true)),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: PrimaryButton('Quay lại', outlined: true, onTap: () => Navigator.pop(context))),
          const SizedBox(width: 10),
          Expanded(child: PrimaryButton('Lưu nháp', outlined: true, onTap: () => _save(false))),
        ]),
      ]),
    );
  }

  Widget _detail() {
    final id = widget.examId!;
    return StoreView<DeThi?>(
      loader: () => QuanLyStore.layDe(id),
      builder: (context, d, _) {
        if (d == null) return const ScreenShell(title: 'Chi tiết đề', showBack: true, body: EmptyNote('Đề không còn tồn tại.'));
        final qs = QuanLyStore.cauHoiCuaDe(d);
        final mine = d.authorId == me.id;

        Future<void> run(Future<void> Function() f, String ok, {bool pop = false}) async {
          try {
            await f();
            if (!context.mounted) return;
            toast(context, ok);
            if (pop) Navigator.pop(context);
          } on LoiNghiepVu catch (e) {
            if (context.mounted) toast(context, e.message, error: true);
          }
        }

        return ScreenShell(
          title: 'Chi tiết đề',
          showBack: true,
          body: ListView(padding: const EdgeInsets.all(16), children: [
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(d.name, style: tsBody(15, FontWeight.w700))),
                  statusPill(d.status),
                ]),
                const SizedBox(height: 4),
                Text('${d.examType} · ${qs.length} câu · ${d.duration} phút · ${d.scope == 'SYSTEM' ? 'Hệ thống' : d.authorName}', style: tsMuted(12)),
                if (d.description.isNotEmpty) ...[const SizedBox(height: 4), Text(d.description, style: tsMuted(12))],
              ]),
            ),
            if (d.status == TT.tuChoi && (d.rejectReason ?? '').isNotEmpty) ...[
              const SizedBox(height: 12),
              AppCard(color: const Color(0xFFFEE2E2), child: Text('Lý do từ chối: ${d.rejectReason}', style: tsBody(12, FontWeight.w500, kRed))),
            ],
            const SizedBox(height: 12),
            _levels(qs),
            const SizedBox(height: 12),
            _questionList(qs),
            const SizedBox(height: 16),
            if (mine && d.scope == 'SCHOOL')
              Row(children: [
                Expanded(
                  child: PrimaryButton('Xoá', color: kRed, outlined: true, onTap: () async {
                    if (await confirm(context, 'Xoá đề', 'Bạn chắc chắn muốn xoá đề này?', ok: 'Xoá')) {
                      if (context.mounted) run(() => QuanLyStore.xoaDe(me, id), 'Đã xoá đề.', pop: true);
                    }
                  }),
                ),
                if (d.status == TT.nhap || d.status == TT.tuChoi) ...[
                  const SizedBox(width: 10),
                  Expanded(child: PrimaryButton('Gửi duyệt', color: kGreen, onTap: () => run(() => QuanLyStore.guiDuyetDe(me, id), 'Đã gửi duyệt.'))),
                ],
              ]),
          ]),
        );
      },
    );
  }
}
