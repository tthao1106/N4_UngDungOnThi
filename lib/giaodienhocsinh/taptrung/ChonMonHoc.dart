
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'PhienHoc.dart';
import 'TaoPhienHoc.dart';
import 'TapTrungMon.dart';

class ChonMonHoc extends StatefulWidget {
  const ChonMonHoc({super.key});

  @override
  ChonMonHocState createState() => ChonMonHocState();
}

class ChonMonHocState extends State<ChonMonHoc> {
  void _openSubject(String subject) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TapTrungMon(subject: subject),
      ),
    );
  }

  void _createSession() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TaoPhienHoc(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: FocusTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Chế độ tập trung',
          style: TextStyle(
            color: FocusTheme.text,
            fontWeight: FontWeight.w800,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      body: SafeArea(
        child: ValueListenableBuilder<Map<String, int>>(
          valueListenable: FocusStore.studySeconds,
          builder: (context, totals, _) {
            final totalSeconds = totals.values.fold<int>(
              0,
              (sum, value) => sum + value,
            );

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 35),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFBCE8DA),
                        Color(0xFFDDEBF9),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.self_improvement_rounded,
                            size: 34,
                            color: FocusTheme.green,
                          ),
                          Spacer(),
                          Icon(
                            Icons.auto_awesome_rounded,
                            color: FocusTheme.green,
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Tập trung hôm nay,\n'
                        'tiến bộ mỗi ngày!',
                        style: TextStyle(
                          fontSize: 25,
                          height: 1.25,
                          fontWeight: FontWeight.w900,
                          color: FocusTheme.text,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Bắt đầu một phiên học và dành '
                        'thời gian cho mục tiêu của bạn.',
                        style: TextStyle(
                          color: FocusTheme.text,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.schedule_rounded,
                              color: FocusTheme.green,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Tổng thời gian đã học: '
                                '${FocusStore.format(totalSeconds)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: FocusTheme.text,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Chọn môn học',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: FocusTheme.text,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Chạm vào môn học để bắt đầu tập trung.',
                  style: TextStyle(color: FocusTheme.muted),
                ),
                const SizedBox(height: 18),
                _subjectCard(
                  subject: 'Toán',
                  description: 'Công thức, bài tập và tư duy logic',
                  icon: Icons.calculate_rounded,
                  background: FocusTheme.blue,
                  iconColor: const Color(0xFF477EA8),
                  seconds: totals['Toán'] ?? 0,
                ),
                _subjectCard(
                  subject: 'Ngữ văn',
                  description: 'Đọc hiểu, tác phẩm và nghị luận',
                  icon: Icons.menu_book_rounded,
                  background: FocusTheme.lavender,
                  iconColor: FocusTheme.purple,
                  seconds: totals['Ngữ văn'] ?? 0,
                ),
                _subjectCard(
                  subject: 'Tiếng Anh',
                  description: 'Từ vựng, ngữ pháp và luyện tập',
                  icon: Icons.translate_rounded,
                  background: FocusTheme.peach,
                  iconColor: const Color(0xFFB9774D),
                  seconds: totals['Tiếng Anh'] ?? 0,
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 58,
                  child: FilledButton.icon(
                    onPressed: _createSession,
                    style: FilledButton.styleFrom(
                      backgroundColor: FocusTheme.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(Icons.add_circle_outline_rounded),
                    label: const Text(
                      'Tạo phiên học',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _subjectCard({
    required String subject,
    required String description,
    required IconData icon,
    required Color background,
    required Color iconColor,
    required int seconds,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: FocusTheme.card(),
      child: InkWell(
        onTap: () => _openSubject(subject),
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  icon,
                  size: 30,
                  color: iconColor,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: FocusTheme.text,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: FocusTheme.muted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Đã học: ${FocusStore.format(seconds)}',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: iconColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: FocusTheme.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
