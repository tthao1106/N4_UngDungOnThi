
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/widgets/StudentBottomNav.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi1.dart';

class DeThi extends StatefulWidget {
  const DeThi({super.key});

  @override
  State<DeThi> createState() => _DeThiState();
}

class _DeThiState extends State<DeThi> {
  static const Color pink = Color(0xFFEF5DA8);
  static const Color dark = Color(0xFF17233C);
  static const Color grey = Color(0xFF777777);

  String selectedSubject = 'Tất cả';

  final List<Map<String, dynamic>> exams = [
    {
      'title': 'Đề ôn tập chương 1: Hàm số',
      'subject': 'Toán',
      'questions': 40,
      'minutes': 45,
      'level': 'Dễ',
      'color': Color(0xFF57BA78),
      'available': true,
    },
    {
      'title': 'Đề thi thử THPTQG 2024 - Đề 1',
      'subject': 'Toán',
      'questions': 50,
      'minutes': 90,
      'level': 'Trung bình',
      'color': Color(0xFFFFAA47),
      'available': true,
    },
    {
      'title': 'Đề ôn tập tiếng Anh tổng hợp',
      'subject': 'Tiếng Anh',
      'questions': 40,
      'minutes': 60,
      'level': 'Trung bình',
      'color': Color(0xFFFFAA47),
      'available': false,
    },
    {
      'title': 'Đề ôn tập Vật lý',
      'subject': 'Vật lý',
      'questions': 40,
      'minutes': 50,
      'level': 'Khó',
      'color': Color(0xFFEF7777),
      'available': false,
    },
  ];

  void openExam(Map<String, dynamic> exam) {
    if (exam['available'] == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const LamBaiThi1(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đề thi này đang được cập nhật'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredExams = selectedSubject == 'Tất cả'
        ? exams
        : exams
            .where((exam) => exam['subject'] == selectedSubject)
            .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBFD),

      bottomNavigationBar: const StudentBottomNav(
        selected: StudentSection.exams,
      ),

      body: SafeArea(
        child: Column(
          children: [
            _header(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _banner(),

                    const SizedBox(height: 24),

                    const Text(
                      'Danh sách đề thi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: dark,
                      ),
                    ),

                    const SizedBox(height: 14),

                    _subjectFilters(),

                    const SizedBox(height: 18),

                    ...filteredExams.map(
                      (exam) => _examCard(exam),
                    ),

                    if (filteredExams.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(30),
                        child: Center(
                          child: Text(
                            'Chưa có đề thi cho môn học này',
                            style: TextStyle(color: grey),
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
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFF1E9EF),
          ),
        ),
      ),
      child: const Text(
        'Đề thi',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: dark,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _banner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFDCEB),
            Color(0xFFF5E8FF),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Luyện đề mỗi ngày',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: dark,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Ôn tập kiến thức, rèn luyện kỹ năng '
                  'và chuẩn bị tốt cho kỳ thi.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: dark,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(
            Icons.menu_book_rounded,
            size: 65,
            color: pink,
          ),
        ],
      ),
    );
  }

  Widget _subjectFilters() {
    const subjects = [
      'Tất cả',
      'Toán',
      'Tiếng Anh',
      'Vật lý',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: subjects.map((subject) {
          final selected = selectedSubject == subject;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(subject),
              selected: selected,
              selectedColor: const Color(0xFFFFDCEB),
              backgroundColor: Colors.white,
              side: BorderSide(
                color: selected
                    ? pink
                    : const Color(0xFFE7E7E7),
              ),
              labelStyle: TextStyle(
                color: selected ? pink : grey,
                fontWeight: selected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
              onSelected: (_) {
                setState(() {
                  selectedSubject = subject;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _examCard(Map<String, dynamic> exam) {
    final Color levelColor = exam['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE8E8E8),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2EEFF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.description_outlined,
                  size: 30,
                  color: Color(0xFF4274D8),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam['title'] as String,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${exam['subject']} • '
                      '${exam['questions']} câu • '
                      '${exam['minutes']} phút',
                      style: const TextStyle(
                        color: grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: levelColor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  exam['level'] as String,
                  style: TextStyle(
                    color: levelColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),

              ElevatedButton(
                onPressed: () => openExam(exam),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF5DA8),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
                child: const Text(
                  'Làm đề',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
