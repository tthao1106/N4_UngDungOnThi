import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlycauhoi/tbm_lydotuchoi.dart';

class TbmChiTiTDuyTCUHI extends StatefulWidget {
  final List<String> ids;
  final int index;
  const TbmChiTiTDuyTCUHI({super.key, required this.ids, this.index = 0});
  @override
  State<TbmChiTiTDuyTCUHI> createState() => _TbmChiTiTDuyTCUHIState();
}

class _TbmChiTiTDuyTCUHIState extends State<TbmChiTiTDuyTCUHI> {
  late int _i = widget.index;

  void _next() {
    if (_i + 1 < widget.ids.length) {
      setState(() => _i++);
    } else {
      Navigator.pop(context);
    }
  }

  Future<void> _approve(String id) async {
    try {
      await QuanLyStore.duyetCauHoi(id);
      if (!mounted) return;
      toast(context, 'Đã duyệt câu hỏi.');
      _next();
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    }
  }

  Future<void> _reject(String id) async {
    final done = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => TbmNhPLDoTChI(questionId: id)));
    if (done == true && mounted) {
      toast(context, 'Đã từ chối và gửi lý do cho giáo viên.');
      _next();
    }
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.ids[_i];
    final q = QuanLyStore.layCauHoi(id);
    if (q == null) return const ScreenShell(title: 'Duyệt câu hỏi', showBack: true, body: EmptyNote('Câu hỏi không còn tồn tại.'));
    return ScreenShell(
      title: 'Duyệt câu hỏi (${_i + 1}/${widget.ids.length})',
      showBack: true,
      body: ListView(padding: const EdgeInsets.all(16), children: [
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('GV: ${q.authorName} · ${q.subjectName} · ${q.deNguon ?? q.topicName} · ${timeAgo(q.createdDate)}', style: tsMuted(11)),
            const SizedBox(height: 8),
            Wrap(spacing: 6, children: [Pill(q.loaiText), if (q.difficulty != null) difficultyPill(q.difficulty), statusPill(q.status)]),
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
        const SizedBox(height: 16),
        if (q.status == TT.choDuyet)
          Row(children: [
            Expanded(child: PrimaryButton('Từ chối', color: kRed, outlined: true, onTap: () => _reject(id))),
            const SizedBox(width: 8),
            Expanded(child: PrimaryButton('Yêu cầu sửa', color: kAmber, outlined: true, onTap: () => _reject(id))),
            const SizedBox(width: 8),
            Expanded(child: PrimaryButton('Duyệt', color: kGreen, onTap: () => _approve(id))),
          ])
        else
          Center(child: Text('Câu hỏi này đã được xử lý.', style: tsMuted(12))),
      ]),
    );
  }
}
