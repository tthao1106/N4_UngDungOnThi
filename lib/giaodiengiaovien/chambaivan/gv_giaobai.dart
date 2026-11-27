import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodiengiaovien/theodoiketqua/gv_theodoikq.dart';
import 'package:ungdungonthi/main/GiaoBaiData.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_giaobai.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Giao bài: danh sách bài đã giao (lấy từ database) + nút "+ Giao bài".
class GvGiaoBI extends StatefulWidget {
  /// Đề được chọn sẵn khi bấm "Giao bài" từ danh sách đề đã duyệt.
  final String? examId;
  const GvGiaoBI({super.key, this.examId});

  @override
  State<GvGiaoBI> createState() => _GvGiaoBIState();
}

class _GvGiaoBIState extends State<GvGiaoBI> {
  final GlobalKey<AsyncViewState<List<BaiGiao>>> _key =
      GlobalKey<AsyncViewState<List<BaiGiao>>>();

  @override
  void initState() {
    super.initState();
    if (widget.examId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _giaoMoi(examId: widget.examId);
      });
    }
  }

  Future<void> _giaoMoi({String? examId}) async {
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => GvGiaoBaiMoi(examId: examId)),
    );
    if (ok == true) _key.currentState?.reload();
  }

  Future<void> _xoa(BaiGiao b, Future<void> Function() reload) async {
    final dongY = await confirm(
      context,
      'Xoá bài đã giao?',
      '${b.title} - lớp ${b.className}',
      ok: 'Xoá',
    );
    if (!dongY || !mounted) return;
    try {
      await GiaoBaiApi.xoaBaiGiao(b.id);
      if (!mounted) return;
      toast(context, 'Đã xoá bài đã giao.');
      await reload();
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    }
  }

  (Color, Color) _mau(String state) => switch (state) {
    'OPEN' => (const Color(0xFFDCFCE7), kGreen),
    'UPCOMING' => (const Color(0xFFFEF3C7), const Color(0xFFB45309)),
    _ => (const Color(0xFFE5E7EB), kGrey),
  };

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Giao bài',
      showBack: true,
      actions: [
        InkWell(
          onTap: () => _giaoMoi(),
          child: Text('+ Giao bài', style: tsBody(13, FontWeight.w700, kBlue)),
        ),
      ],
      body: AsyncView<List<BaiGiao>>(
        key: _key,
        loader: GiaoBaiApi.dsBaiGiao,
        builder: (context, ds, reload) {
          if (ds.isEmpty) {
            return const EmptyNote(
              'Chưa giao bài nào.\nBấm "+ Giao bài" để giao đề cho học sinh.',
            );
          }
          return RefreshIndicator(
            onRefresh: reload,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final b in ds)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  b.title,
                                  style: tsBody(14, FontWeight.w700),
                                ),
                              ),
                              Pill(
                                b.trangThai,
                                bg: _mau(b.state).$1,
                                fg: _mau(b.state).$2,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Lớp ${b.className} · ${b.totalQuestions} câu · ${b.duration} phút',
                            style: tsMuted(12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Mở bài: ${fmtGio(b.start)}',
                            style: tsMuted(12),
                          ),
                          Text(
                            'Hạn nộp: ${fmtGio(b.due)}',
                            style: tsBody(12, FontWeight.w600, kInk),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Đã nộp ${b.submittedCount} / ${b.studentCount} học sinh',
                            style: tsMuted(12),
                          ),
                          if (b.dong) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Đã hết hạn - không nhận bài nộp nữa.',
                              style: tsBody(12, FontWeight.w500, kRed),
                            ),
                          ],
                          if (b.note.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text('Ghi chú: ${b.note}', style: tsMuted(12)),
                          ],
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: PrimaryButton(
                                  'Xem kết quả',
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => GvTheoDIKTQu(bai: b),
                                    ),
                                  ),
                                ),
                              ),
                              if (b.submittedCount == 0) ...[
                                const SizedBox(width: 8),
                                Expanded(
                                  child: PrimaryButton(
                                    'Xoá',
                                    color: kRed,
                                    outlined: true,
                                    onTap: () => _xoa(b, reload),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Form giao bài mới (có kiểm tra thời gian giao bài / hạn nộp).
class GvGiaoBaiMoi extends StatefulWidget {
  final String? examId;
  const GvGiaoBaiMoi({super.key, this.examId});

  @override
  State<GvGiaoBaiMoi> createState() => _GvGiaoBaiMoiState();
}

class _GvGiaoBaiMoiState extends State<GvGiaoBaiMoi> {
  late final List<DeThi> _des;
  DeThi? _de;
  final TextEditingController _lop = TextEditingController(text: '12A1');
  final TextEditingController _note = TextEditingController(
    text: 'Làm bài nghiêm túc, không dùng tài liệu.',
  );
  late DateTime _start;
  late DateTime _due;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final me = QuanLyStore.gv;
    _des = [...QuanLyStore.deCuaToi(me, TT.daDuyet), ...QuanLyStore.thuVienDe()];
    for (final d in _des) {
      if (d.id == widget.examId) _de = d;
    }
    _de ??= _des.isEmpty ? null : _des.first;
    final n = DateTime.now();
    _start = DateTime(n.year, n.month, n.day, n.hour, n.minute);
    _due = _macDinhHan(_start);
  }

  @override
  void dispose() {
    _lop.dispose();
    _note.dispose();
    super.dispose();
  }

  DateTime _macDinhHan(DateTime s) =>
      DateTime(s.year, s.month, s.day + 7, 23, 59);

  Future<DateTime?> _chonGio(DateTime init) async {
    final homNay = DateTime.now();
    final dau = DateTime(homNay.year, homNay.month, homNay.day);
    final d = await showDatePicker(
      context: context,
      initialDate: init.isBefore(dau) ? dau : init,
      firstDate: dau,
      lastDate: dau.add(const Duration(days: 365)),
    );
    if (d == null || !mounted) return null;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(init),
    );
    if (t == null) return null;
    return DateTime(d.year, d.month, d.day, t.hour, t.minute);
  }

  Future<void> _giao() async {
    if (_busy) return;
    final loi = GiaoBaiApi.kiemTraGiaoBai(
      de: _de,
      lop: _lop.text,
      start: _start,
      due: _due,
    );
    if (loi != null) {
      toast(context, loi, error: true);
      return;
    }
    setState(() => _busy = true);
    try {
      await GiaoBaiApi.giaoBai(
        de: _de!,
        lop: _lop.text,
        start: _start,
        due: _due,
        note: _note.text,
      );
      if (!mounted) return;
      toast(context, 'Đã giao bài cho lớp ${_lop.text.trim()}.');
      Navigator.pop(context, true);
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _chonThoiGian(String tieuDe, DateTime gia, ValueChanged<DateTime> khiDoi) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        nhan(tieuDe),
        AppCard(
          onTap: () async {
            final t = await _chonGio(gia);
            if (t != null) khiDoi(t);
          },
          child: Row(
            children: [
              Expanded(child: Text(fmtGio(gia), style: tsBody(14))),
              const Icon(Icons.calendar_today_outlined, size: 18, color: kMuted),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Giao bài mới',
      showBack: true,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          nhan('Đề thi (đã duyệt)'),
          if (_des.isEmpty)
            const EmptyNote('Chưa có đề đã duyệt để giao.')
          else
            AppCard(
              child: DropdownButton<String>(
                isExpanded: true,
                underline: const SizedBox.shrink(),
                value: _de?.id,
                items: [
                  for (final d in _des)
                    DropdownMenuItem<String>(
                      value: d.id,
                      child: Text(
                        '${d.name} · ${d.questionIds.length} câu · ${d.duration} phút',
                        overflow: TextOverflow.ellipsis,
                        style: tsBody(13),
                      ),
                    ),
                ],
                onChanged: (v) => setState(() {
                  for (final d in _des) {
                    if (d.id == v) _de = d;
                  }
                }),
              ),
            ),
          nhan('Giao cho lớp'),
          ChipBar(
            options: [
              for (final l in ['12A1', '12A2', '12A3', '12A4'])
                MapEntry<String?, String>(l, l),
            ],
            value: _lop.text.trim(),
            onChanged: (v) => setState(() => _lop.text = v ?? ''),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _lop,
            decoration: oNhap('Hoặc nhập tên lớp khác'),
            onChanged: (_) => setState(() {}),
          ),
          _chonThoiGian('Thời gian giao bài (mở bài)', _start, (t) {
            setState(() {
              _start = t;
              if (!_due.isAfter(_start)) _due = _macDinhHan(_start);
            });
          }),
          _chonThoiGian('Hạn nộp (hết hạn là đóng, không nhận bài)', _due, (t) {
            setState(() => _due = t);
          }),
          nhan('Thời gian làm bài'),
          AppCard(child: Text('${_de?.duration ?? 0} phút (theo đề)', style: tsBody(14))),
          nhan('Ghi chú cho học sinh'),
          TextField(controller: _note, maxLines: 3, decoration: oNhap()),
          const SizedBox(height: 8),
          Text(
            'Quá hạn nộp, bài tự động đóng và không nhận bài nộp nữa (giống Google Classroom).',
            style: tsMuted(12),
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            _busy ? 'Đang giao...' : 'Giao bài',
            onTap: _busy || _de == null ? null : _giao,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
