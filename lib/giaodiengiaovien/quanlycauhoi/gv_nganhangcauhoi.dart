import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_chitietcauhoi.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_taocauhoi.dart';

/// Ngân hàng câu hỏi của Giáo viên

class GvNgNHNgCUHI extends StatefulWidget {
  final String? initialStatus;
  const GvNgNHNgCUHI({super.key, this.initialStatus});
  @override
  State<GvNgNHNgCUHI> createState() => _GvNgNHNgCUHIState();
}

class _GvNgNHNgCUHIState extends State<GvNgNHNgCUHI> {
  static const Map<String?, String> _statuses = {
    null: 'Tất cả',
    TT.nhap: 'Nháp',
    TT.choDuyet: 'Chờ duyệt',
    TT.daDuyet: 'Đã duyệt',
    TT.tuChoi: 'Từ chối',
  };
  static const Map<String?, String> _loai = {null: 'Tất cả', 'MCQ': 'Trắc nghiệm', 'ESSAY': 'Tự luận'};

  String? _status;
  String? _topic;
  String? _level;
  String? _de;
  String? _loaiCau;
  bool _mine = false;
  String _q = '';
  int _hienThi = 40;

  @override
  void initState() {
    super.initState();
    _status = widget.initialStatus;
    _mine = widget.initialStatus != null;
  }

  Future<void> _pick(String title, Map<String?, String> options, String? current, ValueChanged<String?> onPick) async {
    final r = await showModalBottomSheet<List<String?>>(
      context: context,
      isScrollControlled: true,
      builder: (c) => Theme(
        data: kLightTheme,
        child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.7),
          child: ListView(shrinkWrap: true, children: [
            Padding(padding: const EdgeInsets.all(16), child: Text(title, style: tsBody(15, FontWeight.w700))),
            for (final e in options.entries)
              ListTile(
                title: Text(e.value),
                trailing: e.key == current ? const Icon(Icons.check, color: kBlue) : null,
                onTap: () => Navigator.pop(c, [e.key]),
              ),
          ]),
        ),
      )),
    );
    if (r != null) {
      setState(() {
        onPick(r.first);
        _hienThi = 40;
      });
    }
  }

  Widget _filter(String label, String? value, VoidCallback onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: value != null ? kBlue : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: value != null ? kBlue : kBorder),
          ),
          child: Text(value ?? label, style: tsBody(12, FontWeight.w600, value != null ? Colors.white : kMuted)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final me = QuanLyStore.gv;
    return ScreenShell(
      title: 'Ngân hàng câu hỏi',
      bottom: const GvBottomNav(chiSo: 1),
      fab: InkWell(
        onTap: () => gvMoLuong(context, GvTOCUHI()),
        child: Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: kBlue, borderRadius: BorderRadius.circular(28)),
          child: Text('+', style: tsTitle(28).copyWith(color: Colors.white)),
        ),
      ),
      body: StoreView<List<CauHoi>>(
        loader: () => QuanLyStore.cauHoi(me, chiCuaToi: _mine, status: _status, topic: _topic, difficulty: _level, deNguon: _de, loai: _loaiCau, tuKhoa: _q),
        builder: (context, items, _) {
          final shown = items.take(_hienThi).toList();
          return ListView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 88), children: [
            SearchBox(hint: 'Tìm câu hỏi...', onChanged: (v) => setState(() {
                  _q = v;
                  _hienThi = 40;
                })),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                _filter('Của tôi', _mine ? 'Của tôi' : null, () => setState(() => _mine = !_mine)),
                const SizedBox(width: 8),
                _filter('Đề nguồn', _de, () => _pick('Đề nguồn', {null: 'Tất cả', for (final d in QuanLyStore.dsDeNguon) d: d}, _de, (v) => _de = v)),
                if (QuanLyStore.monTuLuan || items.any((q) => !q.isEssay)) ...[
                  const SizedBox(width: 8),
                  _filter('Loại câu', _loaiCau == null ? null : _loai[_loaiCau], () => _pick('Loại câu', _loai, _loaiCau, (v) => _loaiCau = v)),
                ],
                if (QuanLyStore.coNhieuChuyenDe) ...[
                  const SizedBox(width: 8),
                  _filter('Chuyên đề', _topic, () => _pick('Chuyên đề', {null: 'Tất cả', for (final c in QuanLyStore.chuyenDe) c: c}, _topic, (v) => _topic = v)),
                ],
                if (QuanLyStore.coMucDo) ...[
                  const SizedBox(width: 8),
                  _filter('Mức độ', _level, () => _pick('Mức độ', {null: 'Tất cả', for (final l in kMucDo) l: l}, _level, (v) => _level = v)),
                ],
                const SizedBox(width: 8),
                _filter('Trạng thái', _status == null ? null : _statuses[_status], () => _pick('Trạng thái', _statuses, _status, (v) => _status = v)),
              ]),
            ),
            const SizedBox(height: 8),
            Text('${items.length} câu hỏi', style: tsBody(12, FontWeight.w600, kMuted)),
            const SizedBox(height: 8),
            if (items.isEmpty) const EmptyNote('Không có câu hỏi phù hợp.'),
            for (final q in shown)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppCard(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GvChiTiTCUHI(questionId: q.id))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(plain(q.content), maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(13)),
                    const SizedBox(height: 6),
                    Wrap(spacing: 6, runSpacing: 4, children: [
                      Pill(q.isEssay ? 'Tự luận' : 'Trắc nghiệm'),
                      if (q.difficulty != null) difficultyPill(q.difficulty),
                      statusPill(q.status),
                      if (q.imageUrl != null) const Pill('Có hình', bg: Color(0xFFF1F5F9), fg: kMuted),
                    ]),
                    const SizedBox(height: 6),
                    Text('${q.deNguon ?? q.topicName}${q.authorId == me.id ? '' : ' · ${q.authorName}'}', style: tsMuted(11)),
                  ]),
                ),
              ),
            if (items.length > shown.length)
              Center(child: TextButton(onPressed: () => setState(() => _hienThi += 40), child: Text('Tải thêm (${shown.length}/${items.length})'))),
          ]);
        },
      ),
    );
  }
}
