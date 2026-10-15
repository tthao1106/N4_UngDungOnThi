import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu03DanhSachTaiLieu.dart';

class TaiLieu02DanhSachChuyenDe extends StatefulWidget {
  const TaiLieu02DanhSachChuyenDe({super.key});

  @override
  TaiLieu02DanhSachChuyenDeState createState() => TaiLieu02DanhSachChuyenDeState();
}

class TaiLieu02DanhSachChuyenDeState extends State<TaiLieu02DanhSachChuyenDe> {
  final List<_TopicItem> _topics = const [
    _TopicItem('Hàm số và đồ thị', '7 tài liệu', Color(0xFFFFFFFF)),
    _TopicItem('Mũ • Logarit', '5 tài liệu', Color(0xFFD9F0F4)),
    _TopicItem('Nguyên hàm • Tích phân', '6 tài liệu', Color(0xFFFFFFFF)),
    _TopicItem('Số phức', '4 tài liệu', Color(0xFFD9F0F4)),
    _TopicItem('Hình học không gian', '8 tài liệu', Color(0xFFFFFFFF)),
    _TopicItem('Tổ hợp • Xác suất', '6 tài liệu', Color(0xFFD9F0F4)),
    _TopicItem('Phương pháp tọa độ trong không gian', '6 tài liệu', Color(0xFFFFFFFF)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFF6F4F0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 36, left: 15, right: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 12, bottom: 13),
                        child: Row(
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: () => Navigator.maybePop(context),
                              child: const SizedBox(
                                width: 35,
                                height: 35,
                                child: Icon(Icons.arrow_back_ios_new, color: Color(0xFF072C56), size: 24),
                              ),
                            ),
                            const SizedBox(width: 18),
                            Text(
                              'Tài liệu • Toán',
                              style: TextStyle(
                                color: Color(0xFF072C56),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Text(
                          '8 chuyên đề • 42 tài liệu',
                          style: TextStyle(color: Color(0xFF4A5B6B), fontSize: 12),
                        ),
                      ),
                      ..._topics.map(_topicButton),
                      const SizedBox(height: 146),
                    ],
                  ),
                ),
              ),
              const AdminClassicBottomNavigation(currentIndex: 1, allowActiveTap: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topicButton(_TopicItem topic) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TaiLieu03DanhSachTaiLieu(),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
          color: topic.color,
        ),
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(topic.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 3),
                  Text(topic.subtitle, style: const TextStyle(color: Color(0xFF4A5B6B), fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF0A3694), size: 22),
          ],
        ),
      ),
    );
  }
}

class _TopicItem {
  const _TopicItem(this.name, this.subtitle, this.color);

  final String name;
  final String subtitle;
  final Color color;
}
