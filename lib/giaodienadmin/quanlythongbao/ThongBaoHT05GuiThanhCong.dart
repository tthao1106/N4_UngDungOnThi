import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT01DanhSachDaGui.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT06ChiTietThongBao.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_draft.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_widgets.dart';

class ThongBaoHT05GuiThanhCong extends StatefulWidget {
  const ThongBaoHT05GuiThanhCong({super.key});
  @override
  ThongBaoHT05GuiThanhCongState createState() =>
      ThongBaoHT05GuiThanhCongState();
}

class ThongBaoHT05GuiThanhCongState extends State<ThongBaoHT05GuiThanhCong> {
  @override
  void initState() {
    super.initState();
    ThongBaoDraft.resetForm(); // đã gửi xong -> xóa nội dung đã soạn
  }

  void _openDetail() {
    ThongBaoDraft.selectedId = ThongBaoDraft.lastSent?['notificationId'];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ThongBaoHT06ChiTietThongBao(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = ThongBaoDraft.lastSent?['recipientCount'] ?? 0;
    final isScheduled = ThongBaoDraft.lastSent?['isScheduled'] == true;
    return ThongBaoPage(
      title: 'Thông báo hệ thống',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 130, 15, 178),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              InkWell(
                onTap: _openDetail,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 19,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(48),
                    color: const Color(0xFFD4E8D1),
                  ),
                  child: const Text(
                    '✅',
                    style: TextStyle(
                      color: Color(0xFF168763),
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  isScheduled ? 'Đã lên lịch gửi' : 'Đã gửi thông báo',
                  style: const TextStyle(
                    color: kNavy,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  isScheduled
                      ? 'Thông báo sẽ được gửi tự động tới $count tài khoản.'
                      : 'Thông báo đã được gửi tới $count tài khoản.',
                  style: const TextStyle(color: kGrey, fontSize: 13),
                ),
              ),
              ThongBaoButton(
                text: 'Xem chi tiết',
                onTap: _openDetail,
                margin: const EdgeInsets.only(bottom: 12, left: 30, right: 30),
              ),
              ThongBaoButton(
                text: 'Về danh sách',
                outlined: true,
                margin: const EdgeInsets.symmetric(horizontal: 30),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ThongBaoHT01DanhSachDaGui(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
