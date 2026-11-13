import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_draft.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_widgets.dart';

class ThongBaoHT06ChiTietThongBao extends StatefulWidget {
  const ThongBaoHT06ChiTietThongBao({super.key});
  @override
  ThongBaoHT06ChiTietThongBaoState createState() =>
      ThongBaoHT06ChiTietThongBaoState();
}

class ThongBaoHT06ChiTietThongBaoState
    extends State<ThongBaoHT06ChiTietThongBao> {
  static const _navy = Color(0xFF0E4974);
  Map<String, dynamic>? _n;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // GET /api/Admin/notifications rồi tìm theo mã (API chưa có GET theo id)
  Future<void> _load() async {
    if (!_loading || _error != null) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final data = await ApiService.get('/api/Admin/notifications') as List;
      final id = ThongBaoDraft.selectedId;
      final found = data.cast<Map<String, dynamic>>().where(
        (e) => id == null || id.isEmpty || e['notificationId'] == id,
      );
      if (!mounted) return;
      setState(() {
        _n = found.isEmpty ? null : found.first;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  String _fmt(String? iso) {
    if (iso == null) return 'chưa gửi';
    final d = DateTime.parse(iso).toLocal();
    String t(int v) => v.toString().padLeft(2, '0');
    return '${t(d.day)}/${t(d.month)}/${d.year} ${t(d.hour)}:${t(d.minute)}';
  }

  String _num(dynamic v) => v == null ? '—' : v.toString();

  Widget _metric(String value, String label, Color color, {bool gap = true}) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: gap ? 12 : 0),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: color,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: _navy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: kGrey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic>? _roleStatistics(String roleName) {
    final statistics = _n?['roleReadRates'];
    if (statistics is! List) return null;
    for (final item in statistics) {
      if (item is Map<String, dynamic> && item['roleName'] == roleName) {
        return item;
      }
    }
    return null;
  }

  Widget _role(
    String roleName,
    String label, {
    bool last = false,
  }) {
    final statistics = _roleStatistics(roleName);
    final readCount = statistics?['readCount'] is num
        ? (statistics!['readCount'] as num).toInt()
        : 0;
    final recipientCount = statistics?['recipientCount'] is num
        ? (statistics!['recipientCount'] as num).toInt()
        : 0;
    final rawRate = statistics?['readRate'];
    final percent = rawRate is num
        ? rawRate.toDouble().clamp(0.0, 1.0).toDouble()
        : 0.0;
    return Container(
      margin: EdgeInsets.only(bottom: last ? 0 : 12),
      padding: const EdgeInsets.fromLTRB(15, 13, 15, 13),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.black, fontSize: 13),
              ),
              Row(
                children: [
                  Text(
                    '$readCount/$recipientCount',
                    style: const TextStyle(color: kGrey, fontSize: 12),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${(percent * 100).round()}%',
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 8,
              color: kBlue,
              backgroundColor: const Color(0xFFEEF1F7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerIcon(String url, {double size = 30, double? rightMargin}) {
    return Container(
      margin: rightMargin == null ? null : EdgeInsets.only(right: rightMargin),
      width: size,
      height: size,
      child: Image.network(
        url,
        fit: BoxFit.fill,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      ),
    );
  }

  Widget _spacer() => const Expanded(child: SizedBox());

  Widget _footer() {
    const base =
        'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';
    return Container(
      color: const Color(0xFFD8EFF4),
      padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 14),
      width: double.infinity,
      child: Row(
        children: [
          _footerIcon('${base}9h62e07j_expires_30_days.png', rightMargin: 41),
          _footerIcon('${base}398wxrgb_expires_30_days.png', size: 25),
          _spacer(),
          _footerIcon('${base}pki0cq07_expires_30_days.png'),
          _spacer(),
          _footerIcon('${base}v7g5r44f_expires_30_days.png'),
          _spacer(),
          _footerIcon('${base}01vx1alw_expires_30_days.png'),
        ],
      ),
    );
  }

  Widget _loadState() {
    if (_loading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              _error ?? 'Không tìm thấy thông báo.',
              textAlign: TextAlign.center,
            ),
            if (_error != null)
              TextButton(onPressed: _load, child: const Text('Thử lại')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final n = _n;
    final received = _num(n?['recipientCount']);
    return ThongBaoPage(
      title: 'Chi tiết thông báo',
      bottomBar: _footer(),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (n == null) _loadState(),
            if (n != null) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color(0xFFD9F0F4),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      n['title'] ?? '',
                      style: const TextStyle(
                        color: kNavy,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      n['content'] ?? '',
                      style: const TextStyle(color: kNavy, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Gửi ${_fmt(n['sentDate'])} • ${n['createdBy'] ?? ''}',
                      style: const TextStyle(color: kGrey, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    _metric(received, 'Người nhận', const Color(0xFFD4E8D1)),
                    _metric(
                      _num(n['readCount']),
                      'Đã đọc',
                      const Color(0xFFF6E4F6),
                      gap: false,
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  'Tỷ lệ đọc theo vai trò',
                  style: TextStyle(
                    color: kNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _role('STUDENT', 'Học sinh'),
              _role('TEACHER', 'Giáo viên'),
              _role('HEAD_OF_SUBJECT', 'Trưởng bộ môn'),
              _role('ADMIN', 'Quản trị viên', last: true),
            ],
          ],
        ),
      ),
    );
  }
}
