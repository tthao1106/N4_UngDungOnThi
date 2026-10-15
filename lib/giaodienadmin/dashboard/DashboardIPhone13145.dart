
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13146.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlydanhmuc/DanhMuc01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan01HoSo.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _title = Color(0xFF0E4974);
const _sub = Color(0xFF6796C6);
const _muted = Color(0xFF7A9BB0);
const _bg = Color(0xFFF0F4F8);
const _white = Colors.white;

class DashboardIPhone13145 extends StatefulWidget {
  const DashboardIPhone13145({super.key});

  @override
  State<DashboardIPhone13145> createState() =>
      DashboardIPhone13145State();
}

class DashboardIPhone13145State extends State<DashboardIPhone13145> {
  void _tap(String name) {
    debugPrint('Đã nhấn: $name');

    // TODO: Nối Navigator.push sang màn hình tương ứng.
  }

 Widget _img(
  String url, {
  double size = 40,
  VoidCallback? onTap,
}) 
{
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    ),
  );
}

  Widget _card({
    required Widget child,
    EdgeInsets padding = const EdgeInsets.all(16),
    EdgeInsets margin = const EdgeInsets.only(bottom: 16),
    double radius = 16,
    Color color = _white,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: margin,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: padding,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE8F0F8)),
              borderRadius: BorderRadius.circular(radius),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  Widget _heading(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          color: _title,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      margin: const EdgeInsets.only(bottom: 16),
      color: _white,
      child: Row(
        children: [
          _img(
            'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6p0c3iii_expires_30_days.png',
            size: 58
          ),

          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '☀ Chào buổi sáng!',
                  style: TextStyle(color: Color(0xFF5A7A8A), fontSize: 13),
                ),
                SizedBox(height: 3),
                Text(
                  'Quản trị viên',
                  style: TextStyle(
                    color: _title,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Hệ thống đang hoạt động tốt',
                  style: TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => _tap('Ảnh đại diện'),
            borderRadius: BorderRadius.circular(24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: _img(
                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5u24d36j_expires_30_days.png',
                size: 40,
                onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardIPhone13146()));}
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard({
    required String number,
    required String label,
    required String image,
    required String route,
  }) {
    return Expanded(
      child: _card(
        margin: EdgeInsets.zero,
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
        onTap: () => _tap(route),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _img(image, size: 34),
            const SizedBox(width: 7),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    number,
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    label,
                    style: const TextStyle(color: _sub, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _systemHealth() {
    return _card(
      onTap: () => _tap('Sức khỏe hệ thống'),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFD9F0F4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              '98%',
              style: TextStyle(
                color: _navy,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sức khỏe hệ thống',
                  style: TextStyle(
                    color: _title,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  '● Hoạt động ổn định',
                  style: TextStyle(
                    color: Color(0xFF168763),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Xem chi tiết vận hành và cảnh báo',
                  style: TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _alertRow({
    required String text,
    required String image,
    required String route,
  }) {
    return _card(
      radius: 8,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      onTap: () => _tap(route),
      child: Row(
        children: [
          _img(image, size: 25),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFFB41F1F),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: Color(0xFFB41F1F),
          ),
        ],
      ),
    );
  }

  Widget _quickCard({
    required String emoji,
    required String label,
    required String detail,
    required Color bg,
    required Color border,
    required Color foreground,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () => _tap(label),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 2),
          decoration: BoxDecoration(
            color: bg,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                detail,
                textAlign: TextAlign.center,
                style: TextStyle(color: foreground, fontSize: 9),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _activity() {
    return _card(
      radius: 10,
      padding: const EdgeInsets.all(12),
      onTap: () => _tap('Hoạt động gần đây'),
      child: const Row(
        children: [
          Icon(Icons.account_circle_outlined, color: _blue, size: 30),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Có 12 tài khoản chờ duyệt',
                  style: TextStyle(
                    color: _blue,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Cần kiểm tra và xử lý',
                  style: TextStyle(color: _blue, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '10:34',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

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
                _openPage(CaNhan01HoSo());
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          _statCard(
                            number: '24',
                            label: 'Trường học',
                            image:
                                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rvtrgtww_expires_30_days.png',
                            route: 'Trường học',
                          ),
                          const SizedBox(width: 12),
                          _statCard(
                            number: '1.284',
                            label: 'Tài khoản',
                            image:
                                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zg47q9xx_expires_30_days.png',
                            route: 'Tài khoản',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _systemHealth(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _heading('Cần xử lý'),
                          _alertRow(
                            text: '8 đề mẫu chưa duyệt',
                            image:
                                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d545dbac_expires_30_days.png',
                            route: 'Đề mẫu chưa duyệt',
                          ),
                          _alertRow(
                            text: '12 tài khoản cần xem xét',
                            image:
                                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/eraqs1cu_expires_30_days.png',
                            route: 'Tài khoản cần xem xét',
                          ),
                          const SizedBox(height: 4),
                          _heading('Truy cập nhanh'),
                          Row(
                            children: [
                              _quickCard(
                                emoji: '📝',
                                label: 'Câu hỏi',
                                detail: '8.540 đã duyệt',
                                bg: const Color(0xFFFDF7D6),
                                border: const Color(0xFFF5E878),
                                foreground: const Color(0xFF8B7000),
                              ),
                              const SizedBox(width: 10),
                              _quickCard(
                                emoji: '📄',
                                label: 'Đề thi',
                                detail: '42 đề',
                                bg: const Color(0xFFF6E4F6),
                                border: const Color(0xFFDBA8DB),
                                foreground: const Color(0xFF6B1A6B),
                              ),
                              const SizedBox(width: 10),
                              _quickCard(
                                emoji: '📚',
                                label: 'Tài liệu',
                                detail: '203 tài liệu',
                                bg: const Color(0xFFD9F0F4),
                                border: const Color(0xFF8ED4DF),
                                foreground: const Color(0xFF0B5A6B),
                              ),
                              const SizedBox(width: 10),
                              _quickCard(
                                emoji: '🔔',
                                label: 'Thông báo',
                                detail: 'Hệ thống',
                                bg: const Color(0xFFDFF0DC),
                                border: const Color(0xFF8ED48B),
                                foreground: const Color(0xFF0B4D0B),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          _heading('Hoạt động gần đây'),
                          _activity(),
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
}
