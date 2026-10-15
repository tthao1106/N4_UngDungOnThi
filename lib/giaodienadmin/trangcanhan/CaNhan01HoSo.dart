import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlydanhmuc/DanhMuc01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan02ChinhSuaThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan03DoiMatKhau.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan04XacNhanDangXuat.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan05NhatKyHoatDong.dart';

const _navy = Color(0xFF072C56);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';
const _blue = Color(0xFF144497);
const _title = Color(0xFF0E4974);
const _sub = Color(0xFF6796C6);
const _muted = Color(0xFF7A9BB0);
const _bg = Color(0xFFF0F4F8);
const _white = Colors.white;

Widget _img(String file, double size) => SizedBox(
      width: size,
      height: size,
      child: Image.network('$_base$file', fit: BoxFit.fill),
    );

const _menuItems = [
  'Thông tin cá nhân',
  'Đổi mật khẩu',
  'Nhật ký hoạt động',
  'Cài đặt thông báo',
];



class CaNhan01HoSo extends StatefulWidget {
  const CaNhan01HoSo({super.key});

  @override
  CaNhan01HoSoState createState() => CaNhan01HoSoState();
}

class CaNhan01HoSoState extends State<CaNhan01HoSo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4F0),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 36, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _profile(),
                          ..._menuItems.map((label) => _menuButton(label)),
                          _logoutButton(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _bottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _header() => Padding(
        padding: const EdgeInsets.fromLTRB(27, 0, 20, 13),
        child: Row(children: [
          IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardIPhone13145()));}, icon: Icon(Icons.arrow_back)),
          const SizedBox(width: 18),
          const Expanded(
            child: Text(
              'Cá nhân',
              style: TextStyle(color: _navy, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ]),
      );

  Widget _profile() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                print('Pressed');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD9F0F4),
                foregroundColor: const Color(0xFF0E4974),
                elevation: 0,
                shape: const CircleBorder(),
                fixedSize: const Size(80, 80),
                padding: EdgeInsets.zero,
                textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              child: const Text('QT'),
            ),
            const SizedBox(height: 6),
            const Text(
              'Quản Trị',
              style: TextStyle(color: _navy, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Quản trị viên hệ thống • quantri@oncuoi.vn',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF4A5B6B), fontSize: 12),
            ),
          ],
        ),
      );

  ButtonStyle get _rowStyle => ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: _navy,
        elevation: 0,
        padding: const EdgeInsets.all(15),
        textStyle: const TextStyle(fontSize: 15),
        side: const BorderSide(color: Colors.black),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      );

  Widget _menuButton(String label) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: ElevatedButton(
          onPressed: () {
            if(label == 'Thông tin cá nhân')
            {
              _openPage(const CaNhan02ChinhSuaThongTin());
            }
            else if(label == 'Đổi mật khẩu')
            {
              _openPage(const CaNhan03DoiMatKhau());
            }
            else if(label == 'Nhật ký hoạt động')
            {
              _openPage(const CaNhan05NhatKyHoatDong());
            }
            else if(label == 'Cài đặt thông báo')
            {
              
            }
            
          },
          style: _rowStyle,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(label)),
              const Text('›', style: TextStyle(color: Color(0xFF0A3694), fontSize: 22)),
            ],
          ),
        ),
      );

  Widget _logoutButton() => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const CaNhan04XacNhanDangXuat()))
            ;
          },
          style: _rowStyle.copyWith(
            foregroundColor: const WidgetStatePropertyAll(Color(0xFFC0392B)),
          ),
          child: const Align(alignment: Alignment.centerLeft, child: Text('Đăng xuất')),
        ),
      );

  void _openPage(Widget page) 
  {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => page),
  );
  }  

  Widget _bottomNav() {
  final items = [
    (Icons.home, 'Trang chủ'),
    (Icons.view_list, 'Danh mục'),
    (Icons.padding, 'Tổng quan'),
    (Icons.bar_chart, 'Thống kê'),
    (Icons.person, 'Cá nhân'),
  ];

  return Container(
    color: const Color(0xFFD8EFF4),
    padding: const EdgeInsets.symmetric(
      vertical: 12,
      horizontal: 8,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: items.map((item) {
        return InkWell(
          onTap: () {
            switch (item.$2) {
              case 'Trang chủ':
                _openPage(DashboardIPhone13145());
                break;
              case 'Danh mục':
                _openPage(DashboardMenuMoRong());
                break;
              case 'Tổng quan':
                _openPage(DanhMuc01TongQuan());
                break;
              case 'Thống kê':
                _openPage(ThongKe01TongQuan());
                break;
              case 'Cá nhân':
                
                break;
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(item.$1, size: 26, color: _title),
                const SizedBox(height: 3),
                Text(
                  item.$2,
                  style: const TextStyle(
                    fontSize: 10,
                    color: _title,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    ),
  );

}

}