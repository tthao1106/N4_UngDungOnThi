
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/widgets/StudentBottomNav.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/GhiChu.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/TaiLieu1.dart';

class TaiLieu extends StatefulWidget {
  const TaiLieu({super.key});

  @override
  State<TaiLieu> createState() => TaiLieuState();
}

class TaiLieuState extends State<TaiLieu> {
  static const Color pink = Color(0xFFEF5DA8);
  static const Color dark = Color(0xFF17233C);
  static const Color grey = Color(0xFF777777);

  String searchText = '';
  String selectedSubject = 'Tất cả';

  final TextEditingController searchController =
      TextEditingController();

  final List<Map<String, dynamic>> documents = [
    {
      'title': 'Tổng hợp kiến thức Toán 12',
      'subject': 'Toán',
      'description': 'Công thức và kiến thức trọng tâm',
      'icon': Icons.calculate_outlined,
      'color': Color(0xFF4F7DD9),
    },
    {
      'title': 'Chuyên đề Hàm số',
      'subject': 'Toán',
      'description': 'Lý thuyết và bài tập vận dụng',
      'icon': Icons.functions,
      'color': Color(0xFF4F7DD9),
    },
    {
      'title': 'Ngữ pháp tiếng Anh THPT',
      'subject': 'Tiếng Anh',
      'description': 'Các cấu trúc ngữ pháp thường gặp',
      'icon': Icons.translate,
      'color': Color(0xFF8A66CC),
    },
    {
      'title': 'Từ vựng tiếng Anh theo chủ đề',
      'subject': 'Tiếng Anh',
      'description': 'Từ vựng và ví dụ minh họa',
      'icon': Icons.menu_book_outlined,
      'color': Color(0xFF8A66CC),
    },
    {
      'title': 'Tổng hợp công thức Vật lý',
      'subject': 'Vật lý',
      'description': 'Công thức Vật lý lớp 12',
      'icon': Icons.science_outlined,
      'color': Color(0xFFDE9454),
    },
    {
      'title': 'Lý thuyết Hóa học 12',
      'subject': 'Hóa học',
      'description': 'Kiến thức ôn tập và bài tập',
      'icon': Icons.biotech_outlined,
      'color': Color(0xFF43A69A),
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  List<Map<String, dynamic>> get filteredDocuments {
    return documents.where((document) {
      final title =
          (document['title'] as String).toLowerCase();
      final subject =
          (document['subject'] as String).toLowerCase();

      final keyword = searchText.toLowerCase().trim();

      final matchesSearch =
          title.contains(keyword) ||
          subject.contains(keyword);

      final matchesSubject =
          selectedSubject == 'Tất cả' ||
          document['subject'] == selectedSubject;

      return matchesSearch && matchesSubject;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: const Color(0xFFFFFAFC)),

      // THANH ĐIỀU HƯỚNG CỐ ĐỊNH
      bottomNavigationBar: const StudentBottomNav(
        selected: StudentSection.documents,
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    const SizedBox(height: 20),
                    _quickActions(),
                    const SizedBox(height: 25),
                    _sectionTitle('Danh mục tài liệu'),
                    const SizedBox(height: 14),
                    _subjectFilters(),
                    const SizedBox(height: 25),
                    _sectionTitle('Tài liệu học tập'),
                    const SizedBox(height: 14),
                    _documentList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER VÀ THANH TÌM KIẾM
  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 25),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Color(0xFFF3EBEB),
          ],
        ),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Tài liệu',
                style: TextStyle(
                  color: dark,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Tìm kiếm tài liệu...',
              hintStyle: const TextStyle(
                color: grey,
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: grey,
              ),
              suffixIcon: searchText.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        searchController.clear();
                        setState(() {
                          searchText = '';
                        });
                      },
                    )
                  : null,
              filled: true,
              fillColor: StudentTheme.surface(context),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFFD6D6D6),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFFD6D6D6),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: pink,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HAI CHỨC NĂNG NHANH
  Widget _quickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _actionCard(
              'Tài liệu của tôi',
              'Xem tài liệu',
              Icons.folder_copy_outlined,
              const Color(0xFFE7EEFF),
              const Color(0xFF4F7DD9),
              () => _openPage(const TaiLieu1()),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _actionCard(
              'Ghi chú',
              'Ghi chú học tập',
              Icons.edit_note_outlined,
              const Color(0xFFFFE6F0),
              pink,
              () => _openPage(const GhiChu()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionCard(
    String title,
    String subtitle,
    IconData icon,
    Color background,
    Color iconColor,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFF0EAF0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 47,
              height: 47,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 26,
              ),
            ),
            const SizedBox(height: 13),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Text(
        title,
        style: const TextStyle(
          color: dark,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // BỘ LỌC MÔN HỌC
  Widget _subjectFilters() {
    const subjects = [
      'Tất cả',
      'Toán',
      'Tiếng Anh',
      'Vật lý',
      'Hóa học',
    ];

    return SizedBox(
      height: 43,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: subjects.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final subject = subjects[index];
          final selected = selectedSubject == subject;

          return InkWell(
            onTap: () {
              setState(() {
                selectedSubject = subject;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFFFE5F0)
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selected
                      ? pink
                      : const Color(0xFFE7E7E7),
                ),
              ),
              child: Text(
                subject,
                style: TextStyle(
                  color: selected ? pink : grey,
                  fontSize: 13,
                  fontWeight: selected
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // DANH SÁCH TÀI LIỆU
  Widget _documentList() {
    final list = filteredDocuments;

    if (list.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(35),
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.search_off_outlined,
                size: 48,
                color: grey,
              ),
              SizedBox(height: 12),
              Text(
                'Không tìm thấy tài liệu phù hợp',
                style: TextStyle(
                  color: grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: list.map((document) {
          return _documentCard(document);
        }).toList(),
      ),
    );
  }

  Widget _documentCard(Map<String, dynamic> document) {
    final color = document['color'] as Color;
    final icon = document['icon'] as IconData;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFECECEC),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _openPage(const TaiLieu1()),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 30,
                  color: color,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      document['title'] as String,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      document['description'] as String,
                      style: const TextStyle(
                        color: grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      document['subject'] as String,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
