import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi06DanhSachCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi07LocTheoLoaiDungSai.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi10ChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi14ChiTietCauHoiNhieuLuaChon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi23ChiTietCauHoiDungSai.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi24ChiTietCauHoiTraLoiNgan.dart';

class CauHoi08TimKiemCauHoi extends StatefulWidget {
  const CauHoi08TimKiemCauHoi({super.key});

  @override
  CauHoi08TimKiemCauHoiState createState() => CauHoi08TimKiemCauHoiState();
}

class CauHoi08TimKiemCauHoiState extends State<CauHoi08TimKiemCauHoi> {
  String textField1 = '';

  final List<_QuestionItem> _results = const [
    _QuestionItem(
      type: 'Trả lời ngắn',
      id: '#Q-0143',
      title: 'Có bao nhiêu giá trị nguyên của m để hàm số y = x⁴ - 2mx² + 1 có ba điểm cực trị?',
      updatedAt: 'Cập nhật 25/09/2026',
      color: Color(0xFFFDF7D6),
      badgeColor: Color(0xFFFDE8CF),
      badgeTextColor: Color(0xFFB45309),
    ),
    _QuestionItem(
      type: 'Nhiều lựa chọn',
      id: '#Q-0121',
      title: 'Hàm số y = x³ - 3x có bao nhiêu điểm cực trị?',
      updatedAt: 'Cập nhật 17/09/2026',
      color: Color(0xFFDFF0DC),
      badgeColor: Color(0xFFDBE6FB),
      badgeTextColor: Color(0xFF144497),
    ),
    _QuestionItem(
      type: 'Đúng sai',
      id: '#Q-0148',
      title: 'Cho hàm số f(x) = x³ - 3x. Xét tính đúng sai của các mệnh đề sau.',
      updatedAt: 'Cập nhật 28/09/2026',
      color: Color(0xFFF8EDED),
      badgeColor: Color(0xFFD4E8D1),
      badgeTextColor: Color(0xFF168763),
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
                      _SearchField(
                        onChanged: (value) => setState(() => textField1 = value),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: Row(
                          children: [
                            _FilterChipButton(
                              'Tất cả',
                              selected: true,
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
                            _FilterChipButton(
                              'Đúng sai',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const CauHoi07LocTheoLoaiDungSai(),
                                  ),
                                );
                              },
                            ),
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
                      ..._results.map(_questionButton),
                      const SizedBox(height: 240),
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
            builder: (context) => switch (question.type) {
              'Nhiều lựa chọn' =>
                const CauHoi14ChiTietCauHoiNhieuLuaChon(),
              'Đúng sai' => const CauHoi23ChiTietCauHoiDungSai(),
              'Trả lời ngắn' => const CauHoi24ChiTietCauHoiTraLoiNgan(),
              _ => throw StateError(
                  'Unsupported question type: ${question.type}',
                ),
            },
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
                    color: question.badgeColor,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                  child: Text(
                    question.type,
                    style: TextStyle(
                      color: question.badgeTextColor,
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

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0x80000000)),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      margin: const EdgeInsets.only(bottom: 10),
      child: TextField(
        onChanged: onChanged,
        decoration: const InputDecoration(
          icon: Icon(Icons.search, color: Color(0xFF6B7280), size: 25),
          hintText: 'Tìm kiếm câu hỏi...',
          border: InputBorder.none,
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
    required this.type,
    required this.id,
    required this.title,
    required this.updatedAt,
    required this.color,
    required this.badgeColor,
    required this.badgeTextColor,
  });

  final String type;
  final String id;
  final String title;
  final String updatedAt;
  final Color color;
  final Color badgeColor;
  final Color badgeTextColor;
}
