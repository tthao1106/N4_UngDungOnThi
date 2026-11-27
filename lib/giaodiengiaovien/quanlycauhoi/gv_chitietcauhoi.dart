import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_taocauhoi.dart';

/// Chi tiết câu hỏi (GV).
class GvChiTiTCUHI extends StatelessWidget {
  final String questionId;
  const GvChiTiTCUHI({super.key, required this.questionId});

  @override
  Widget build(BuildContext context) {
    final me = QuanLyStore.gv;
    return StoreView<CauHoi?>(
      loader: () => QuanLyStore.layCauHoi(questionId),
      builder: (context, q, _) {
        if (q == null) return const ScreenShell(title: 'Chi tiết câu hỏi', showBack: true, body: EmptyNote('Câu hỏi không còn tồn tại.'));
        final mine = q.authorId == me.id;
        final canEdit = mine && (q.status == TT.nhap || q.status == TT.tuChoi);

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
          title: 'Chi tiết câu hỏi',
          showBack: true,
          body: ListView(padding: const EdgeInsets.all(16), children: [
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Wrap(spacing: 6, children: [Pill(q.loaiText), if (q.difficulty != null) difficultyPill(q.difficulty), statusPill(q.status)]),
                const SizedBox(height: 8),
                Text('${q.deNguon ?? q.topicName}${q.tuApi ? '' : ' · Tạo ngày ${fmtDate(q.createdDate)}'}${mine ? '' : ' · ${q.authorName}'}', style: tsMuted(11)),
                const SizedBox(height: 10),
                MathText(q.content, style: tsBody(14)),
                if (q.imageUrl != null) NetImage(q.imageUrl!),
              ]),
            ),
            const SizedBox(height: 12),
            if (q.isEssay)
              AppCard(
                color: const Color(0xFFDCFCE7),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Gợi ý trả lời / đáp án', style: tsBody(13, FontWeight.w700, kGreen)),
                  const SizedBox(height: 6),
                  MathText(q.answers.first.content, style: tsBody(13, FontWeight.w400)),
                ]),
              )
            else
              for (final a in q.answers)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    color: a.isCorrect ? const Color(0xFFDCFCE7) : Colors.white,
                    child: Row(children: [
                      Text('${a.letter}. ', style: tsBody(13, FontWeight.w600)),
                      Expanded(child: MathText(a.content, style: tsBody(13, FontWeight.w500))),
                      if (a.isCorrect) const Icon(Icons.check_circle, color: kGreen, size: 18),
                    ]),
                  ),
                ),
            if (q.explanation.trim().isNotEmpty) ...[
              const SizedBox(height: 4),
              AppCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Giải thích', style: tsBody(13, FontWeight.w700)),
                  const SizedBox(height: 4),
                  MathText(q.explanation, style: tsMuted(12)),
                ]),
              ),
            ],
            if (q.status == TT.tuChoi && (q.rejectReason ?? '').isNotEmpty) ...[
              const SizedBox(height: 12),
              AppCard(
                color: const Color(0xFFFEE2E2),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Lý do từ chối của Trưởng bộ môn', style: tsBody(13, FontWeight.w700, kRed)),
                  const SizedBox(height: 4),
                  Text(q.rejectReason!, style: tsBody(12, FontWeight.w400)),
                ]),
              ),
            ],
            const SizedBox(height: 16),
            if (mine)
              Row(children: [
                Expanded(
                  child: PrimaryButton('Xoá', color: kRed, outlined: true, onTap: () async {
                    if (await confirm(context, 'Xoá câu hỏi', 'Bạn chắc chắn muốn xoá câu hỏi này?', ok: 'Xoá')) {
                      if (context.mounted) run(() => QuanLyStore.xoaCauHoi(me, q.id), 'Đã xoá câu hỏi.', pop: true);
                    }
                  }),
                ),
                if (canEdit) ...[
                  const SizedBox(width: 10),
                  Expanded(child: PrimaryButton(q.status == TT.tuChoi ? 'Sửa và gửi lại' : 'Sửa', onTap: () => gvMoLuong(context, GvTOCUHI(questionId: q.id)))),
                ],
                if (canEdit && q.status == TT.nhap) ...[
                  const SizedBox(width: 10),
                  Expanded(child: PrimaryButton('Gửi duyệt', color: kGreen, onTap: () => run(() => QuanLyStore.guiDuyetCauHoi(me, q.id), 'Đã gửi Trưởng bộ môn duyệt.'))),
                ],
              ]),
          ]),
        );
      },
    );
  }
}
