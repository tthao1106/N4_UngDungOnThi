import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT02SoanThongBao.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT06ChiTietThongBao.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_draft.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_widgets.dart';

class ThongBaoHT01DanhSachDaGui extends StatefulWidget {
  const ThongBaoHT01DanhSachDaGui({super.key});
  @override
  ThongBaoHT01DanhSachDaGuiState createState() =>
      ThongBaoHT01DanhSachDaGuiState();
}

class ThongBaoHT01DanhSachDaGuiState extends State<ThongBaoHT01DanhSachDaGui> {
  static const _filters = ['Tất cả', 'Đã gửi', 'Lên lịch', 'Nháp'];
  String _filter = 'Tất cả';
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  // GET /api/Admin/notifications
  Future<List<Map<String, dynamic>>> _load() async {
    final data = await ApiService.get('/api/Admin/notifications') as List;
    return data.cast<Map<String, dynamic>>();
  }

  void _reload() => setState(() => _future = _load());

  // API không có cột "trạng thái" nên suy ra từ ngày gửi.
  String _statusOf(Map<String, dynamic> n) {
    if (n['isScheduled'] == true) return 'Lên lịch';
    final sent = n['sentDate'];
    if (sent == null) return 'Nháp';
    return DateTime.parse(sent).isAfter(DateTime.now().toUtc())
        ? 'Lên lịch'
        : 'Đã gửi';
  }

  String _fmt(String? iso) {
    if (iso == null) return 'chưa gửi';
    final d = DateTime.parse(iso).toLocal();
    String t(int v) => v.toString().padLeft(2, '0');
    return '${t(d.day)}/${t(d.month)}/${d.year} ${t(d.hour)}:${t(d.minute)}';
  }

  Widget _card(Map<String, dynamic> n) {
    final status = _statusOf(n);
    final (bg, fg) = switch (status) {
      'Đã gửi' => (const Color(0xFFD4E8D1), const Color(0xFF168763)),
      'Lên lịch' => (const Color(0xFFFDF7D6), const Color(0xFF9A6B00)),
      _ => (const Color(0xFFEEF1F7), const Color(0xFF4A5B6B)),
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          ThongBaoDraft.selectedId = n['notificationId'];
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ThongBaoHT06ChiTietThongBao(),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 13, 15, 13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      n['title'] ?? '',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: bg,
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: fg,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '${n['createdBy'] ?? ''} • ${n['recipientCount'] ?? 0} người nhận • ${_fmt(n['sentDate'])}',
                style: const TextStyle(color: kGrey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _list() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError) {
          return Column(
            children: [
              Text('Không tải được thông báo: ${snap.error}'),
              const SizedBox(height: 8),
              ElevatedButton(onPressed: _reload, child: const Text('Thử lại')),
            ],
          );
        }
        final items = snap.data!
            .where((n) => _filter == 'Tất cả' || _statusOf(n) == _filter)
            .toList();
        if (items.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: Text('Không có thông báo nào trong danh sách này.'),
            ),
          );
        }
        return Column(children: items.map(_card).toList());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ThongBaoPage(
      title: 'Thông báo hệ thống',
      floatingActionButton: FloatingActionButton(
        key: const ValueKey('system-notifications-compose'),
        backgroundColor: kBlue,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ThongBaoHT02SoanThongBao(),
          ),
        ).then((_) => _reload()),
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters
                    .map(
                      (f) => ThongBaoChip(
                        label: f,
                        selected: _filter == f,
                        onTap: () => setState(() => _filter = f),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            _list(),
          ],
        ),
      ),
    );
  }
}
