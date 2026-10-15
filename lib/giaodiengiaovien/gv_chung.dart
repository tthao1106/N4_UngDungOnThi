import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodiengiaovien/canhan/gv_canhan.dart';
import 'package:ungdungonthi/giaodiengiaovien/chambaivan/gv_dscham.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_nganhangcauhoi.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_quanlydethi.dart';
import 'package:ungdungonthi/giaodiengiaovien/trangchu/gv_dashboard.dart';

/// ============================================================
/// FILE DÙNG CHUNG CỦA GIAO DIỆN GIÁO VIÊN
/// 1) GvBottomNav : thanh điều hướng 5 tab ở dưới cùng
/// 2) gvMoLuong / gvKetThucLuong : mở & đóng 1 "luồng nhiều bước"
/// ============================================================

/// Tên đặt cho route đầu tiên của 1 luồng (tạo đề, tạo câu hỏi...).
const String kGvLuong = 'gv_luong';

/// Mở màn hình ĐẦU TIÊN của 1 luồng nhiều bước.
/// Dùng thay cho Navigator.push khi màn hình đó là điểm bắt đầu của luồng,
/// để sau này gvKetThucLuong biết phải quay về đâu.
void gvMoLuong(BuildContext context, Widget manHinh) {
  Navigator.push(
    context,
    MaterialPageRoute(
      settings: const RouteSettings(name: kGvLuong),
      builder: (context) => manHinh,
    ),
  );
}

/// Đóng cả luồng: quay về màn hình đã mở luồng (dù đang ở bước thứ mấy).
void gvKetThucLuong(BuildContext context) {
  final nav = Navigator.of(context);
  var timThay = false;
  nav.popUntil((route) {
    if (route.settings.name == kGvLuong) {
      timThay = true;
      return true;
    }
    return route.isFirst;
  });
  if (timThay) nav.pop();
}

class GvBottomNav extends StatelessWidget {
  /// Tab đang chọn: 0 Trang chủ, 1 Câu hỏi, 2 Đề thi, 3 Chấm bài, 4 Cá nhân
  /// (-1 = không tab nào được tô sáng)
  final int chiSo;

  const GvBottomNav({super.key, required this.chiSo});

  @override
  Widget build(BuildContext context) {
    final List<_MucNav> cacMuc = [
      _MucNav('Trang chủ', Icons.home_outlined, Icons.home, () => GvDashboard()),
      _MucNav('Câu hỏi', Icons.help_outline, Icons.help, () => GvNgNHNgCUHI()),
      _MucNav('Đề thi', Icons.description_outlined, Icons.description, () => GvQuNLThi()),
      _MucNav('Chấm bài', Icons.edit_note_outlined, Icons.edit_note, () => GvDanhSChChChM()),
      _MucNav('Cá nhân', Icons.person_outline, Icons.person, () => GvCNhN()),
    ];

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(width: 1, color: Color(0xFFE2E8F0))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              for (int i = 0; i < cacMuc.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () {
                      if (i == chiSo) return; // đang đứng ở tab này rồi
                      // pushReplacement: thay màn hình hiện tại, tránh chồng nhiều trang
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => cacMuc[i].trang()),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            i == chiSo ? cacMuc[i].iconChon : cacMuc[i].icon,
                            size: 22,
                            color: i == chiSo ? const Color(0xFF2563EB) : const Color(0xFF64748B),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            cacMuc[i].nhan,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: i == chiSo ? const Color(0xFF2563EB) : const Color(0xFF64748B),
                              fontSize: 10,
                              fontFamily: 'Inter',
                              fontWeight: i == chiSo ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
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

class _MucNav {
  final String nhan;
  final IconData icon;
  final IconData iconChon;
  final Widget Function() trang;
  _MucNav(this.nhan, this.icon, this.iconChon, this.trang);
}
