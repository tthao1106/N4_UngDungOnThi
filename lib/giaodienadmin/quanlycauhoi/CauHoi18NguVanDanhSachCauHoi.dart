import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi17NguVanChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi21NguVanChiTietDocHieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi22NguVanChiTietBaiViet.dart';

class CauHoi18NguVanDanhSachCauHoi extends StatefulWidget {
  const CauHoi18NguVanDanhSachCauHoi({super.key});

  @override
  CauHoi18NguVanDanhSachCauHoiState createState() =>
      CauHoi18NguVanDanhSachCauHoiState();
}

class CauHoi18NguVanDanhSachCauHoiState
    extends State<CauHoi18NguVanDanhSachCauHoi> {
  String textField1 = '';

  final List<_LiteratureQuestion> _questions = const [
    _LiteratureQuestion(
      type: 'Đọc hiểu',
      id: '#V-0044',
      title:
          'Đọc ngữ liệu trích từ bài thơ "Đất nước" (Nguyễn Khoa Điềm) và thực hiện các yêu cầu bên dưới.',
      subtitle: 'Ngữ liệu · 4 câu hỏi nhỏ · 4,0 điểm',
      updatedAt: 'Cập nhật 03/10/2026',
      color: Color(0xFFF6E4F6),
      badgeColor: Color(0xFFF6E4F6),
      badgeTextColor: Color(0xFF86198F),
    ),
    _LiteratureQuestion(
      type: 'Viết',
      id: '#V-0041',
      title:
          'Viết đoạn văn khoảng 200 chữ nêu suy nghĩ về ý nghĩa của sự tử tế trong cuộc sống.',
      subtitle: 'Nghị luận xã hội · 2,0 điểm',
      updatedAt: 'Cập nhật 30/09/2026',
      color: Color(0xFFD6F0F0),
      badgeColor: Color(0xFFD6F0F0),
      badgeTextColor: Color(0xFF0F766E),
    ),
    _LiteratureQuestion(
      type: 'Viết',
      id: '#V-0037',
      title:
          'Phân tích hình tượng nhân vật Mị trong đoạn trích "Vợ chồng A Phủ" (Tô Hoài).',
      subtitle: 'Nghị luận văn học · 4,0 điểm',
      updatedAt: 'Cập nhật 26/09/2026',
      color: Color(0xFFDFF0DC),
      badgeColor: Color(0xFFD6F0F0),
      badgeTextColor: Color(0xFF0F766E),
    ),
    _LiteratureQuestion(
      type: 'Đọc hiểu',
      id: '#V-0033',
      title:
          'Đọc đoạn trích "Người lái đò Sông Đà" (Nguyễn Tuân) và thực hiện các yêu cầu.',
      subtitle: 'Ngữ liệu · 4 câu hỏi nhỏ · 4,0 điểm',
      updatedAt: 'Cập nhật 21/09/2026',
      color: Color(0xFFFDF7D6),
      badgeColor: Color(0xFFF6E4F6),
      badgeTextColor: Color(0xFF86198F),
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
              builder: (context) => const CauHoi17NguVanChonLoaiCauHoi(),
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
                  padding: const EdgeInsets.only(top: 36, left: 20, right: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(title: 'Danh sách câu hỏi', onBack: _back),
                      const Padding(
                        padding: EdgeInsets.only(left: 7, bottom: 12),
                        child: Text(
                          'Ngữ văn > Thơ hiện đại > Vận dụng',
                          style: TextStyle(
                            color: Color(0xFF144497),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _SearchField(
                        onChanged: (value) =>
                            setState(() => textField1 = value),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: const [
                            _FilterChipButton('Tất cả', selected: true),
                            SizedBox(width: 8),
                            _FilterChipButton('Đọc hiểu'),
                            SizedBox(width: 8),
                            _FilterChipButton('Viết'),
                          ],
                        ),
                      ),
                      ..._questions.map(_questionButton),
                      const SizedBox(height: 78),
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

  Widget _questionButton(_LiteratureQuestion question) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => switch (question.type) {
              'Đọc hiểu' => const CauHoi21NguVanChiTietDocHieu(),
              'Viết' => const CauHoi22NguVanChiTietBaiViet(),
              _ => throw StateError(
                'Unsupported literature question type: ${question.type}',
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
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
        margin: const EdgeInsets.only(bottom: 12),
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
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 10,
                  ),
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
                Text(
                  question.id,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF0A3694),
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(question.title, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 14,
              runSpacing: 4,
              children: [
                Text(
                  question.subtitle,
                  style: const TextStyle(
                    color: Color(0xFF072C56),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  question.updatedAt,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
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
      padding: const EdgeInsets.only(left: 7, bottom: 17),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onBack,
            child: const SizedBox(
              width: 35,
              height: 35,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF072C56),
                size: 24,
              ),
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
      margin: const EdgeInsets.only(bottom: 12),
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
  const _FilterChipButton(this.label, {this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          border: selected ? null : Border.all(color: const Color(0xFF174D94)),
          borderRadius: BorderRadius.circular(14),
          color: selected ? const Color(0xFF144497) : Colors.white,
        ),
        padding: EdgeInsets.symmetric(
          vertical: selected ? 6 : 7,
          horizontal: selected ? 13 : 14,
        ),
        child: Text(
          label,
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

class _LiteratureQuestion {
  const _LiteratureQuestion({
    required this.type,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.updatedAt,
    required this.color,
    required this.badgeColor,
    required this.badgeTextColor,
  });

  final String type;
  final String id;
  final String title;
  final String subtitle;
  final String updatedAt;
  final Color color;
  final Color badgeColor;
  final Color badgeTextColor;
}
