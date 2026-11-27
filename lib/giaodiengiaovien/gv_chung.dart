import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ungdungonthi/giaodiengiaovien/canhan/gv_canhan.dart';
import 'package:ungdungonthi/giaodiengiaovien/chambaivan/gv_dscham.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_nganhangcauhoi.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_quanlydethi.dart';
import 'package:ungdungonthi/giaodiengiaovien/trangchu/gv_dashboard.dart';

/// FILE DÙNG CHUNG CỦA GIAO DIỆN GIÁO VIÊN

const String kGvLuong = 'gv_luong';

Future<void> gvMoLuong(BuildContext context, Widget manHinh) {
  return Navigator.push<void>(
    context,
    MaterialPageRoute(
      settings: const RouteSettings(name: kGvLuong),
      builder: (context) => manHinh,
    ),
  );
}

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

    // Back ở tab gốc: về Trang chủ; ở Trang chủ thì thoát app (không quay lại màn Đăng nhập).
    return PopScope(
      canPop: Navigator.of(context).canPop(),
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (chiSo != 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => cacMuc[0].trang()),
          );
        } else {
          SystemNavigator.pop();
        }
      },
      child: Container(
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
                      if (i == chiSo) return; 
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
    ));
  }
}

class _MucNav {
  final String nhan;
  final IconData icon;
  final IconData iconChon;
  final Widget Function() trang;
  _MucNav(this.nhan, this.icon, this.iconChon, this.trang);
}
