import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/tbm_chung.dart';

/// Ngân hàng câu hỏi bộ môn (đã duyệt). "Ẩn / gỡ câu": chạm vào câu hỏi của trường để gỡ.
class TbmNgNHNgCUHI extends StatefulWidget {
  const TbmNgNHNgCUHI({super.key});
  @override
  State<TbmNgNHNgCUHI> createState() => _TbmNgNHNgCUHIState();
}

class _TbmNgNHNgCUHIState extends State<TbmNgNHNgCUHI> {
  String _q = '';
  String? _level;
  String? _teacher;
  String? _de;
  int _hienThi = 40;
  bool _hideMode = false;

  Future<void> _hide(CauHoi q) async {
    if (!await confirm(context, 'Gỡ câu hỏi', 'Câu hỏi sẽ bị ẩn khỏi ngân hàng. Tiếp tục?', ok: 'Gỡ')) return;
    try {
      QuanLyStore.goCauHoi(q.id);
      if (mounted) toast(context, 'Đã gỡ câu hỏi.');
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Ngân hàng câu hỏi',
      bottom: const TbmBottomNav(chiSo: 2),
      actions: [
        InkWell(
          onTap: () => setState(() => _hideMode = !_hideMode),
          child: Text(_hideMode ? 'Xong' : 'Ẩn / gỡ câu', style: tsBody(13, FontWeight.w700, _hideMode ? kRed : kBlue)),
        ),
      ],
      body: StoreView<List<CauHoi>>(
        loader: () => QuanLyStore.nganHangBoMon(tacGiaId: _teacher, difficulty: _level, tuKhoa: _q, deNguon: _de),
        builder: (context, all, _) {
          final items = all.take(_hienThi).toList();
          return ListView(padding: const EdgeInsets.all(16), children: [
          SearchBox(hint: 'Tìm trong ngân hàng bộ môn...', onChanged: (v) => setState(() => _q = v)),
          const SizedBox(height: 8),
          ChipBar(
            options: [
              const MapEntry<String?, String>(null, 'Tất cả GV'),
              for (final t in QuanLyStore.dsGiaoVien) MapEntry<String?, String>(t.id, t.ten),
            ],
            value: _teacher,
            onChanged: (v) => setState(() => _teacher = v),
          ),
          const SizedBox(height: 8),
          ChipBar(
            options: [const MapEntry<String?, String>(null, 'Mọi đề'), for (final d in QuanLyStore.dsDeNguon) MapEntry<String?, String>(d, d)],
            value: _de,
            onChanged: (v) => setState(() {
              _de = v;
              _hienThi = 40;
            }),
          ),
          if (QuanLyStore.coMucDo) ...[
            const SizedBox(height: 8),
            ChipBar(
              options: [const MapEntry<String?, String>(null, 'Mọi mức độ'), for (final l in kMucDo) MapEntry<String?, String>(l, l)],
              value: _level,
              onChanged: (v) => setState(() => _level = v),
            ),
          ],
          const SizedBox(height: 8),
          Text('${all.length} câu đã duyệt', style: tsBody(12, FontWeight.w600, kMuted)),
          if (_hideMode)
            Padding(padding: const EdgeInsets.only(top: 4), child: Text('Chạm vào câu hỏi của trường để gỡ.', style: tsBody(12, FontWeight.w500, kRed))),
          const SizedBox(height: 8),
          if (items.isEmpty) const EmptyNote('Không có câu hỏi phù hợp.'),
          for (final q in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                onTap: _hideMode ? () => _hide(q) : null,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(plain(q.content), maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(13)),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, children: [Pill(q.isEssay ? 'Tự luận' : 'Trắc nghiệm'), if (q.difficulty != null) difficultyPill(q.difficulty)]),
                  const SizedBox(height: 6),
                  Text('${q.deNguon ?? ''} · ${q.authorName}'
                      '${q.correctRate != null ? ' · ${q.correctRate}% học sinh làm đúng${q.correctRate! < 15 ? ' — cần xem lại' : ''}' : ''}',
                      style: tsMuted(11)),
                ]),
              ),
            ),
          if (all.length > items.length)
            Center(child: TextButton(onPressed: () => setState(() => _hienThi += 40), child: Text('Tải thêm (${items.length}/${all.length})'))),
        ]);
        },
      ),
    );
  }
}
