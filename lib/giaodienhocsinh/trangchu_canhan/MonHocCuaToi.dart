
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/giaodienhocsinh/ontap/TrangChonMonOnTap.dart';

class MonHocCuaToi extends StatefulWidget {
  const MonHocCuaToi({super.key});

  @override
  MonHocCuaToiState createState() => MonHocCuaToiState();
}

class MonHocCuaToiState extends State<MonHocCuaToi> {
  bool _showCompleted = false;

  final Map<String, bool> _completed = {
    'Toán': false,
    'Ngữ văn': false,
    'Tiếng Anh': false,
  };

  final Map<String, double> _progress = {
    'Toán': 0.65,
    'Ngữ văn': 0.40,
    'Tiếng Anh': 0.75,
  };

  void _openStudy() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TrangChonMonOnTap(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subjects = _completed.keys
        .where((s) => _completed[s] == _showCompleted)
        .toList();

    return Scaffold(backgroundColor: StudentTheme.background(context, light: const Color(0xFFF8FAFD)),
      appBar: AppBar(
        title: const Text(
          'Môn học của tôi',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: const Color(0xFFF8FAFD),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFDCECFB),
              borderRadius: BorderRadius.circular(23),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.school_rounded,
                  color: Color(0xFF5589B5),
                  size: 43,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Text(
                    'Hành trình học tập\ncủa bạn',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF30394B),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _filter('Đang học', false),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _filter('Đã hoàn thành', true),
              ),
            ],
          ),
          const SizedBox(height: 22),
          if (subjects.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 70),
              child: Center(
                child: Text(
                  'Chưa có môn học trong danh sách này',
                  style: TextStyle(
                    color: Color(0xFF7E8999),
                  ),
                ),
              ),
            ),
          ...subjects.map(_subjectCard),
          const SizedBox(height: 15),
          const Text(
            'Tiến độ trên đây là dữ liệu minh họa. '
            'Để lấy tiến độ thật, cần kết nối với kết quả '
            'ôn tập và bài thi của ứng dụng.',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF7E8999),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _filter(String label, bool completed) {
    final selected = _showCompleted == completed;

    return InkWell(
      onTap: () {
        setState(() => _showCompleted = completed);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF438E82)
              : Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF30394B),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget _subjectCard(String subject) {
    final Color tint;
    final IconData icon;

    switch (subject) {
      case 'Ngữ văn':
        tint = const Color(0xFFE7DEFA);
        icon = Icons.menu_book_rounded;
        break;
      case 'Tiếng Anh':
        tint = const Color(0xFFFFEDD6);
        icon = Icons.translate_rounded;
        break;
      default:
        tint = const Color(0xFFDCECFB);
        icon = Icons.calculate_rounded;
    }

    final progress =
        _completed[subject]! ? 1.0 : _progress[subject]!;

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(
          color: const Color(0xFFEDF0F5),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF30394B),
                  size: 28,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  subject,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: Color(0xFF438E82),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: const Color(0xFFEDF0F5),
            color: const Color(0xFF438E82),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _openStudy,
                  child: const Text('Vào ôn tập'),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    setState(() {
                      _completed[subject] =
                          !_completed[subject]!;
                    });
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF438E82),
                  ),
                  child: Text(
                    _completed[subject]!
                        ? 'Học lại'
                        : 'Hoàn thành',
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
