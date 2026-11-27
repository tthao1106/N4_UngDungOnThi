import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/GiaoBaiData.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_giaobai.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Chấm một bài tự luận: nhập điểm + nhận xét, "Lưu nháp" hoặc "Trả kết quả" (lưu vào database).
/// Bài đã trả vẫn sửa lại điểm / nhận xét được.
class GvChMBIVN extends StatefulWidget {
  final BaiNop bai;
  const GvChMBIVN({super.key, required this.bai});

  @override
  State<GvChMBIVN> createState() => _GvChMBIVNState();
}

class _GvChMBIVNState extends State<GvChMBIVN> {
  late final TextEditingController _diem;
  late final TextEditingController _nhanXet;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final s = widget.bai.score;
    _diem = TextEditingController(text: s == null ? '' : '$s');
    _nhanXet = TextEditingController(text: widget.bai.comment);
  }

  @override
  void dispose() {
    _diem.dispose();
    _nhanXet.dispose();
    super.dispose();
  }

  Future<void> _luu(bool traKetQua) async {
    if (_busy) return;
    final d = double.tryParse(_diem.text.trim().replaceAll(',', '.'));
    if (d == null || d < 0 || d > 10) {
      toast(context, 'Hãy nhập điểm hợp lệ (0 - 10).', error: true);
      return;
    }
    setState(() => _busy = true);
    try {
      await GiaoBaiApi.cham(
        widget.bai.id,
        diem: d,
        nhanXet: _nhanXet.text,
        traKetQua: traKetQua,
      );
      if (!mounted) return;
      toast(
        context,
        traKetQua ? 'Đã trả kết quả cho học sinh.' : 'Đã lưu nháp.',
      );
      Navigator.pop(context, true);
    } on LoiNghiepVu catch (e) {
      if (mounted) toast(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bai;
    return ScreenShell(
      title: 'Chấm bài',
      showBack: true,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        b.studentName,
                        style: tsBody(15, FontWeight.w700),
                      ),
                    ),
                    Pill(
                      b.daCham ? 'Đã chấm' : 'Cần chấm',
                      bg: b.daCham ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7),
                      fg: b.daCham ? kGreen : const Color(0xFFB45309),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${b.assignmentTitle} · Lớp ${b.className} · Nộp ${fmtGio(b.submittedAt)}',
                  style: tsMuted(12),
                ),
              ],
            ),
          ),
          nhan('Bài làm của học sinh'),
          AppCard(child: Text(b.content, style: tsBody(13, FontWeight.w400))),
          nhan('Điểm (0 - 10)'),
          TextField(
            controller: _diem,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: oNhap('Ví dụ: 7.5'),
          ),
          nhan('Nhận xét'),
          TextField(
            controller: _nhanXet,
            maxLines: 4,
            decoration: oNhap('Nhận xét cho học sinh'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (!b.daCham) ...[
                Expanded(
                  child: PrimaryButton(
                    'Lưu nháp',
                    outlined: true,
                    onTap: _busy ? null : () => _luu(false),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: PrimaryButton(
                  b.daCham ? 'Cập nhật kết quả' : 'Trả kết quả',
                  onTap: _busy ? null : () => _luu(true),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
