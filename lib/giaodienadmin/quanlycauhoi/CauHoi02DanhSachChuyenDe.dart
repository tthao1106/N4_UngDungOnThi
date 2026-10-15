import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi25SuaChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi26XacNhanXoaChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi03ThemChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi05ChonDoKho.dart';

class CauHoi02DanhSachChuyenDe extends StatefulWidget {
  const CauHoi02DanhSachChuyenDe({super.key});

  @override
  CauHoi02DanhSachChuyenDeState createState() => CauHoi02DanhSachChuyenDeState();
}

class CauHoi02DanhSachChuyenDeState extends State<CauHoi02DanhSachChuyenDe> {
  String textField1 = '';

  final List<_QuestionTopic> _topics = const [
    _QuestionTopic('Hàm số và đồ thị', '620 câu hỏi'),
    _QuestionTopic('Mũ và Logarit', '450 câu hỏi'),
    _QuestionTopic('Nguyên hàm • Tích phân', '520 câu hỏi'),
    _QuestionTopic('Số phức', '350 câu hỏi'),
    _QuestionTopic('Hình học không gian', '480 câu hỏi'),
    _QuestionTopic('Tọa độ Oxyz', '430 câu hỏi'),
    _QuestionTopic('Xác suất • Thống kê', '400 câu hỏi'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0D99FF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CauHoi03ThemChuyenDe(),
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
                      Padding(
                        padding: EdgeInsets.only(left: 12, bottom: 17),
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
                              'Chuyên đề • Toán',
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
                        padding: EdgeInsets.only(left: 12, bottom: 12),
                        child: Text(
                          '3.200 câu hỏi • 7 chuyên đề',
                          style: TextStyle(
                            color: Color(0xFF144497),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0x80000000)),
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white,
                        ),
                        margin: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(left: 15, right: 8),
                              child: Icon(Icons.search, color: Color(0xFF072C56), size: 25),
                            ),
                            Expanded(
                              child: TextField(
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                                onChanged: (value) {
                                  setState(() => textField1 = value);
                                },
                                decoration: const InputDecoration(
                                  hintText: 'Tìm kiếm chuyên đề...',
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(vertical: 11),
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ..._topics.map(_topicButton),
                      const SizedBox(height: 48),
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

  Widget _topicButton(_QuestionTopic topic) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CauHoi05ChonDoKho()),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF174D94)),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        padding: const EdgeInsets.only(top: 12, bottom: 12, left: 16, right: 16),
        margin: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        topic.name,
                        style: const TextStyle(
                          color: Color(0xFF072C56),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        topic.subtitle,
                        style: const TextStyle(
                          color: Color(0xFF144497),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Tùy chọn chuyên đề',
                  onSelected: (action) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => action == 'edit'
                            ? const CauHoi25SuaChuyenDe()
                            : const CauHoi26XacNhanXoaChuyenDe(),
                      ),
                    );
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'edit', child: Text('Chỉnh sửa')),
                    PopupMenuItem(value: 'delete', child: Text('Xóa')),
                  ],
                  icon: const Icon(
                    Icons.more_vert,
                    color: Color(0xFF0A3694),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF0A3694),
                  size: 28,
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                _DifficultySegment(Color(0xFF168763), 79),
                _DifficultySegment(Color(0xFF144497), 92),
                _DifficultySegment(Color(0xFFE8912D), 65),
                _DifficultySegment(Color(0xFFC0392B), 34),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionTopic {
  const _QuestionTopic(this.name, this.subtitle);

  final String name;
  final String subtitle;
}

class _DifficultySegment extends StatelessWidget {
  const _DifficultySegment(this.color, this.width);

  final Color color;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 6,
      margin: const EdgeInsets.only(right: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        color: color,
      ),
    );
  }
}
