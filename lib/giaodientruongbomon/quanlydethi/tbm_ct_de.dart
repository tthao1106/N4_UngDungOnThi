import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Chi tiết đề chờ duyệt: Duyệt đề / Từ chối (kèm lý do)
class TbmChiTiTDuyT extends StatefulWidget {
  final String examId;
  const TbmChiTiTDuyT({super.key, required this.examId});
  @override
  State<TbmChiTiTDuyT> createState() => _TbmChiTiTDuyTState();
}

class _TbmChiTiTDuyTState extends State<TbmChiTiTDuyT> {
  bool _all = false;

  Future<void> _approve() async {
    try {
      await QuanLyStore.duyetDe(widget.examId);
      if (!mounted) return;
      toast(context, 'Đã duyệt đề.');
      Navigator.pop(context);
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    }
  }

  Future<void> _reject() async {
    final c = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => Theme(
        data: kLightTheme,
        child: AlertDialog(
        title: const Text('Lý do từ chối đề'),
        content: TextField(controller: c, minLines: 3, maxLines: 5, decoration: const InputDecoration(hintText: 'Nhập lý do gửi giáo viên')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Huỷ')),
          TextButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: const Text('Từ chối')),
        ],
      )),
    );
    c.dispose();
    if (reason == null || reason.isEmpty || !mounted) return;
    try {
      await QuanLyStore.tuChoiDe(widget.examId, reason);
      if (!mounted) return;
      toast(context, 'Đã từ chối đề.');
      Navigator.pop(context);
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = QuanLyStore.layDe(widget.examId);
    if (d == null) return const ScreenShell(title: 'Chi tiết đề', showBack: true, body: EmptyNote('Đề không còn tồn tại.'));
    final qs = QuanLyStore.cauHoiCuaDe(d);
    final byLevel = <String, int>{};
    for (final q in qs) {
      final k = q.difficulty ?? 'Chưa phân loại';
      byLevel[k] = (byLevel[k] ?? 0) + 1;
    }
    final shown = _all ? qs : qs.take(8).toList();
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
            Text('GV: ${d.authorName} · ${d.examType} · ${qs.length} câu · ${d.duration} phút', style: tsMuted(12)),
            if (d.description.isNotEmpty) ...[const SizedBox(height: 4), Text(d.description, style: tsMuted(12))],
          ]),
        ),
        if (d.status == TT.tuChoi && (d.rejectReason ?? '').isNotEmpty) ...[
          const SizedBox(height: 12),
          AppCard(color: const Color(0xFFFEE2E2), child: Text('Lý do từ chối: ${d.rejectReason}', style: tsBody(12, FontWeight.w500, kRed))),
        ],
        const SizedBox(height: 12),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Phân bố mức độ', style: tsBody(13, FontWeight.w700)),
            const SizedBox(height: 6),
            for (final e in byLevel.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(children: [
                  Expanded(child: Text(e.key, style: tsBody(12, FontWeight.w500))),
                  Text('${e.value} câu', style: tsBody(12)),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: Text('Danh sách câu hỏi (${qs.length})', style: tsBody(13, FontWeight.w700))),
          if (qs.length > 8)
            InkWell(onTap: () => setState(() => _all = !_all), child: Text(_all ? 'Thu gọn' : 'Xem tất cả', style: tsBody(12, FontWeight.w600, kBlue))),
        ]),
        const SizedBox(height: 8),
        for (var i = 0; i < shown.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AppCard(
              child: Row(children: [
                Expanded(
                  child: Text('Câu ${i + 1}. ${plain(shown[i].content)}',
                      maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(12, FontWeight.w500)),
                ),
                const SizedBox(width: 8),
                statusPill(shown[i].status),
              ]),
            ),
          ),
        const SizedBox(height: 16),
        if (d.status == TT.choDuyet)
          Row(children: [
            Expanded(child: PrimaryButton('Từ chối', color: kRed, outlined: true, onTap: _reject)),
            const SizedBox(width: 10),
            Expanded(child: PrimaryButton('Duyệt đề', color: kGreen, onTap: _approve)),
          ]),
      ]),
    );
  }
}
