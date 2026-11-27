import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT02SoanThongBao.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT05GuiThanhCong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_draft.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_widgets.dart';

class ThongBaoHT04XacNhanGui extends StatefulWidget {
  const ThongBaoHT04XacNhanGui({super.key});
  @override
  ThongBaoHT04XacNhanGuiState createState() => ThongBaoHT04XacNhanGuiState();
}

class ThongBaoHT04XacNhanGuiState extends State<ThongBaoHT04XacNhanGui> {
  bool _sending = false;

  // POST /api/Admin/notifications
  Future<void> _send() async {
    setState(() => _sending = true);
    try {
      final body = {
        'title': ThongBaoDraft.title,
        'content': ThongBaoDraft.content,
        'notificationType': 'OTHER',
        'schoolIds': ThongBaoDraft.schoolIds,
        'roleNames': ThongBaoDraft.recipientRoleNames,
        'scheduledAt': ThongBaoDraft.scheduledAt?.toUtc().toIso8601String(),
        'isDraft': false,
      };
      final editingId = ThongBaoDraft.editingId;
      final res = editingId == null
          ? await ApiService.post('/api/Admin/notifications', body)
          : await ApiService.put(
              '/api/Admin/notifications/${Uri.encodeComponent(editingId)}',
              body,
            );
      ThongBaoDraft.lastSent = Map<String, dynamic>.from(res as Map);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              AdminMenuBack(child: const ThongBaoHT05GuiThanhCong()),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gửi thất bại: $e')));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Container(
          color: const Color(0x70000000),
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          alignment: Alignment.center,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 21),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Gửi thông báo?',
                  style: TextStyle(
                    color: kNavy,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    ThongBaoDraft.scheduledAt == null
                        ? 'Thông báo sẽ được gửi ngay tới ${ThongBaoDraft.schoolName} và không thể thu hồi.'
                        : 'Thông báo sẽ tự động gửi tới ${ThongBaoDraft.schoolName} vào ${ThongBaoDraft.scheduledAt}.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: kGrey, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 12),
                ThongBaoButton(
                  text: _sending
                      ? 'Đang xử lý...'
                      : ThongBaoDraft.scheduledAt == null
                      ? ThongBaoDraft.editingId == null
                            ? 'Gửi ngay'
                            : 'Cập nhật và gửi ngay'
                      : ThongBaoDraft.editingId == null
                      ? 'Lên lịch gửi'
                      : 'Cập nhật lịch gửi',
                  onTap: _sending ? null : _send,
                  margin: const EdgeInsets.only(
                    bottom: 12,
                    left: 20,
                    right: 20,
                  ),
                ),
                ThongBaoButton(
                  text: 'Quay lại chỉnh sửa',
                  outlined: true,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ThongBaoHT02SoanThongBao(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
