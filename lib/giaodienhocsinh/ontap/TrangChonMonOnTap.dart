
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'OnTapData.dart';
import 'TrangChuyenDeToan.dart';
import 'TrangChuyenDeMon.dart';

class TrangChonMonOnTap extends StatefulWidget {
  const TrangChonMonOnTap({super.key});

  @override
  TrangChonMonOnTapState createState() =>
      TrangChonMonOnTapState();
}

class TrangChonMonOnTapState extends State<TrangChonMonOnTap> {
  void _openMath() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TrangChuyenDeToan(),
      ),
    );
  }

  void _openSubject(
    String subject,
    List<OnTapChapter> chapters,
    Color color,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TrangChuyenDeMon(
          subject: subject,
          chapters: chapters,
          color: color,
        ),
      ),
    );
  }

  Widget _subject(
    String name,
    String detail,
    IconData icon,
    Color color,
    VoidCallback? onTap,
  ) {
    return InkWell(
      onTap: onTap ??
          () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Môn $name đang được bổ sung nội dung.',
                  ),
                ),
              ),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: OnTapTheme.card(),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: color.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 29),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: OnTapTheme.ink,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    detail,
                    style: const TextStyle(
                      fontSize: 12,
                      color: OnTapTheme.muted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              onTap != null
                  ? Icons.arrow_forward_ios_rounded
                  : Icons.lock_outline_rounded,
              color: onTap != null
                  ? OnTapTheme.pink
                  : OnTapTheme.muted,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: OnTapTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Ôn tập',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFC8888),
                    Color(0xFFFFB1BD),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.auto_stories_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Hôm nay mình học gì?',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Chọn môn học để bắt đầu hành trình ôn tập nhé!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Danh sách môn học',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: OnTapTheme.ink,
              ),
            ),
            const SizedBox(height: 14),
            ValueListenableBuilder<Map<String, int>>(
              valueListenable: OnTapStore.results,
              builder: (context, _, _) => _subject(
                'Toán học',
                '${OnTapStore.completedFor(mathChapters)} chuyên đề đã luyện • '
                    '${mathChapters.length} chương',
                Icons.calculate_rounded,
                OnTapTheme.purple,
                _openMath,
              ),
            ),
            _subject(
              'Ngữ văn',
              'Đọc hiểu và tác phẩm • 2 phần ôn tập',
              Icons.menu_book_rounded,
              const Color(0xFFE97E91),
              () => _openSubject(
                'Ngữ văn',
                literatureChapters,
                const Color(0xFFE97E91),
              ),
            ),
            _subject(
              'Tiếng Anh',
              'Ngữ pháp và từ vựng • 2 phần ôn tập',
              Icons.translate_rounded,
              const Color(0xFF6B9CC8),
              () => _openSubject(
                'Tiếng Anh',
                englishChapters,
                const Color(0xFF6B9CC8),
              ),
            ),
            _subject(
              'Vật lý',
              'Đang cập nhật nội dung',
              Icons.bolt_rounded,
              const Color(0xFFE7A252),
              null,
            ),
            _subject(
              'Hóa học',
              'Đang cập nhật nội dung',
              Icons.science_rounded,
              const Color(0xFF64B59A),
              null,
            ),
            _subject(
              'Sinh học',
              'Đang cập nhật nội dung',
              Icons.eco_rounded,
              const Color(0xFF7DBD85),
              null,
            ),
          ],
        ),
      ),
    );
  }
}
