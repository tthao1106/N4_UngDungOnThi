import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi01DanhSachMonHoc.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu01DanhSachMon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone13149.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT01DanhSachDaGui.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc01DanhSach.dart';

class DashboardMenuMoRong extends StatefulWidget {
  const DashboardMenuMoRong({super.key});
  @override
  DashboardMenuMoRongState createState() => DashboardMenuMoRongState();
}

class DashboardMenuMoRongState extends State<DashboardMenuMoRong> {
  Future<void> _open(Widget page) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    color: Color(0xFFF6F4F0),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicWidth(
                            child: IntrinsicHeight(
                              child: Container(
                                margin: const EdgeInsets.only(
                                  bottom: 13,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    InkWell(
                                      onTap: () =>
                                          _open(const DashboardIPhone13145()),
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/51ed27dk_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Quản lý",
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 208,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFD4E8D1),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        bottom: 17,
                                        left: 16,
                                        right: 16,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () =>
                                            _open(const TaiKhoanIPhone13149()),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          _open(
                                                            const TaiKhoanIPhone13149(),
                                                          );
                                                        },
                                                        child: Container(
                                                          margin:
                                                              const EdgeInsets.only(
                                                                bottom: 2,
                                                              ),
                                                          child: Text(
                                                            "Tài khoản",
                                                            style: TextStyle(
                                                              color: Color(
                                                                0xFF0E4974,
                                                              ),
                                                              fontSize: 18,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox.shrink(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "›",
                                              style: TextStyle(
                                                color: Color(0xFF0A3694),
                                                fontSize: 26,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFF8EDED),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        bottom: 17,
                                        left: 16,
                                        right: 16,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () =>
                                            _open(const TruongHoc01DanhSach()),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 2,
                                                            ),
                                                        child: Text(
                                                          "Trường học",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF0E4974,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox.shrink(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "›",
                                              style: TextStyle(
                                                color: Color(0xFF0A3694),
                                                fontSize: 26,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFFDF7D6),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        bottom: 17,
                                        left: 16,
                                        right: 16,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () => _open(
                                          const CauHoi01DanhSachMonHoc(),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 2,
                                                            ),
                                                        child: Text(
                                                          "Câu hỏi",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF0E4974,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox.shrink(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "›",
                                              style: TextStyle(
                                                color: Color(0xFF0A3694),
                                                fontSize: 26,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFF6E4F6),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        bottom: 17,
                                        left: 16,
                                        right: 16,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () =>
                                            _open(const De01DanhSachDeThi()),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          _open(
                                                            const De01DanhSachDeThi(),
                                                          );
                                                        },
                                                        child: Container(
                                                          margin:
                                                              const EdgeInsets.only(
                                                                bottom: 2,
                                                              ),
                                                          child: Text(
                                                            "Đề ôn / thi",
                                                            style: TextStyle(
                                                              color: Color(
                                                                0xFF0E4974,
                                                              ),
                                                              fontSize: 18,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox.shrink(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "›",
                                              style: TextStyle(
                                                color: Color(0xFF0A3694),
                                                fontSize: 26,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFD9F0F4),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        bottom: 17,
                                        left: 16,
                                        right: 16,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () =>
                                            _open(const TaiLieu01DanhSachMon()),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 2,
                                                            ),
                                                        child: Text(
                                                          "Tài liệu chung",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF0E4974,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox.shrink(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "›",
                                              style: TextStyle(
                                                color: Color(0xFF0A3694),
                                                fontSize: 26,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFDFF0DC),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        bottom: 17,
                                        left: 16,
                                        right: 16,
                                      ),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () => _open(
                                          const ThongBaoHT01DanhSachDaGui(),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 2,
                                                            ),
                                                        child: Text(
                                                          "Thông báo hệ thống",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF0E4974,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(
                                                        "Soạn và theo dõi thông báo",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF4A5B6B,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "›",
                                              style: TextStyle(
                                                color: Color(0xFF0A3694),
                                                fontSize: 26,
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
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: const AdminBottomNavigation(currentIndex: 1),
      ),
    );
  }
}
