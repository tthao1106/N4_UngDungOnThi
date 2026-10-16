
import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhap.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/Dashboard09CanXuLy.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13146.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13147.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi01DanhSachMonHoc.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu01DanhSachMon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone13149.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT01DanhSachDaGui.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc01DanhSach.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan01HoSo.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DangNhap(),
      routes: {
        // Các route Admin
        AdminRouteNames.dashboard: (_) => DashboardIPhone13145(),
        AdminRouteNames.menu: (_) => DashboardMenuMoRong(),
        AdminRouteNames.notifications: (_) => DashboardIPhone13146(),
        AdminRouteNames.unreadNotifications: (_) => DashboardIPhone13147(),
        AdminRouteNames.pending: (_) => Dashboard09CanXuLy(),
        AdminRouteNames.profile: (_) => CaNhan01HoSo(),
        AdminRouteNames.accounts: (_) => TaiKhoanIPhone13149(),
        AdminRouteNames.schools: (_) => TruongHoc01DanhSach(),
        AdminRouteNames.questions: (_) => CauHoi01DanhSachMonHoc(),
        AdminRouteNames.exams: (_) => De01DanhSachDeThi(),
        AdminRouteNames.documents: (_) => TaiLieu01DanhSachMon(),
        AdminRouteNames.systemNotifications: (_) =>
            ThongBaoHT01DanhSachDaGui(),

        // Thêm route của các role khác vào đây nếu cần
      },
    ),
  );
}

// Widget buildAdminApp() {
//   return MaterialApp(
//     home: DangNhap(),
//     routes: {
//       AdminRouteNames.dashboard: (_) => DashboardIPhone13145(),
//       AdminRouteNames.menu: (_) => DashboardMenuMoRong(),
//       AdminRouteNames.notifications: (_) => DashboardIPhone13146(),
//       AdminRouteNames.unreadNotifications: (_) => DashboardIPhone13147(),
//       AdminRouteNames.pending: (_) => Dashboard09CanXuLy(),
//       AdminRouteNames.profile: (_) => CaNhan01HoSo(),
//       AdminRouteNames.accounts: (_) => TaiKhoanIPhone13149(),
//       AdminRouteNames.schools: (_) => TruongHoc01DanhSach(),
//       AdminRouteNames.questions: (_) => CauHoi01DanhSachMonHoc(),
//       AdminRouteNames.exams: (_) => De01DanhSachDeThi(),
//       AdminRouteNames.documents: (_) => TaiLieu01DanhSachMon(),
//       AdminRouteNames.systemNotifications: (_) => ThongBaoHT01DanhSachDaGui(),
//     },
//   );
// }
