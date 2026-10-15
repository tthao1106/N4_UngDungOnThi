import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi06DanhSachCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi08TimKiemCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi10ChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi23ChiTietCauHoiDungSai.dart';

class CauHoi07LocTheoLoaiDungSai extends StatefulWidget {
  const CauHoi07LocTheoLoaiDungSai({super.key});

  @override
  CauHoi07LocTheoLoaiDungSaiState createState() => CauHoi07LocTheoLoaiDungSaiState();
}

class CauHoi07LocTheoLoaiDungSaiState extends State<CauHoi07LocTheoLoaiDungSai> {
  final List<_QuestionItem> _questions = const [
    _QuestionItem(
      id: '#Q-0148',
      title: 'Cho hàm số f(x) = x³ - 3x. Xét tính đúng sai của các mệnh đề sau.',
      updatedAt: 'Cập nhật 28/09/2026',
      color: Color(0xFFDFF0DC),
    ),
    _QuestionItem(
      id: '#Q-0126',
      title: 'Cho hàm số y = (x - 1)/(x + 2). Xét tính đúng sai của các mệnh đề sau.',
      updatedAt: 'Cập nhật 18/09/2026',
      color: Color(0xFFFDF7D6),
    ),
    _QuestionItem(
      id: '#Q-0118',
      title: 'Một vật chuyển động có vận tốc v(t) = 3t² - 6t. Xét các mệnh đề sau.',
      updatedAt: 'Cập nhật 15/09/2026',
      color: Color(0xFFF6E4F6),
    ),
  ];

  void _back() {
    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0D99FF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CauHoi10ChonLoaiCauHoi(),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: const AdminClassicBottomNavigation(
          currentIndex: 1,
          allowActiveTap: true,
        ),
      ),
      body: SafeArea(
        bottom: false,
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
                      _Header(title: 'Danh sách câu hỏi', onBack: _back),
                      const Padding(
                        padding: EdgeInsets.only(left: 12, bottom: 12),
                        child: Text(
                          'Toán > Hàm số và đồ thị > Vận dụng',
                          style: TextStyle(
                            color: Color(0xFF144497),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _SearchBox(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const CauHoi08TimKiemCauHoi(),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: Row(
                          children: [
                            _FilterChipButton(
                              'Tất cả',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const CauHoi06DanhSachCauHoi(),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _FilterChipButton(
                                'Nhiều lựa chọn',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const CauHoi06DanhSachCauHoi(),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            const _FilterChipButton('Đúng sai', selected: true),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _FilterChipButton(
                                'Trả lời ngắn',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const CauHoi06DanhSachCauHoi(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      ..._questions.map(_questionButton),
                      const SizedBox(height: 190),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _questionButton(_QuestionItem question) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CauHoi23ChiTietCauHoiDungSai(),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
          color: question.color,
        ),
        padding: const EdgeInsets.only(top: 8, bottom: 8, left: 12, right: 12),
        margin: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFFD4E8D1),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                  child: const Text(
                    'Đúng sai',
                    style: TextStyle(
                      color: Color(0xFF168763),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                Text(question.id, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, color: Color(0xFF0A3694), size: 20),
              ],
            ),
            const SizedBox(height: 8),
            Text(question.title, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            Text(question.updatedAt, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 3, bottom: 17),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onBack,
            child: const SizedBox(
              width: 35,
              height: 35,
              child: Icon(Icons.arrow_back_ios_new, color: Color(0xFF072C56), size: 24),
            ),
          ),
          const SizedBox(width: 18),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF072C56),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0x80000000)),
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 15),
        margin: const EdgeInsets.only(bottom: 10),
        child: const Row(
          children: [
            Icon(Icons.search, color: Color(0xFF6B7280), size: 25),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Tìm kiếm câu hỏi...',
                style: TextStyle(color: Color(0xFF6B7280), fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton(this.label, {this.selected = false, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: selected ? null : Border.all(color: const Color(0xFF174D94)),
          borderRadius: BorderRadius.circular(14),
          color: selected ? const Color(0xFF144497) : Colors.white,
        ),
        padding: EdgeInsets.symmetric(vertical: selected ? 6 : 7, horizontal: selected ? 12 : 13),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF072C56),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _QuestionItem {
  const _QuestionItem({
    required this.id,
    required this.title,
    required this.updatedAt,
    required this.color,
  });

  final String id;
  final String title;
  final String updatedAt;
  final Color color;
}
