
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'OnTapData.dart';
import 'Chuong1Toan.dart';
import 'Chuong2Toan.dart';

class TrangChuyenDeToan extends StatefulWidget {
  const TrangChuyenDeToan({super.key});

  @override
  TrangChuyenDeToanState createState() =>
      TrangChuyenDeToanState();
}

class TrangChuyenDeToanState extends State<TrangChuyenDeToan> {
  void _open(int index) {
    Widget screen;

    if (index == 0) {
      screen = const Chuong1Toan();
    } else if (index == 1) {
      screen = const Chuong2Toan();
    } else {
      screen = OnTapChapterPage(chapterIndex: index);
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: StudentTheme.background(context, light: OnTapTheme.background),
        appBar: AppBar(
          backgroundColor: StudentTheme.surface(context),
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
          title: const Text(
            'Chuyên đề Toán',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        body: ValueListenableBuilder<Map<String, int>>(
          valueListenable: OnTapStore.results,
          builder: (context, results, _) => ListView(
            padding: const EdgeInsets.all(18),
            children: [
              const Text(
                'Chọn chương để ôn tập',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  color: OnTapTheme.ink,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Ôn từng chuyên đề, luyện bài và xem kết quả ngay.',
                style: TextStyle(color: OnTapTheme.muted),
              ),
              const SizedBox(height: 22),
              for (var i = 0; i < mathChapters.length; i++)
                _chapterCard(i),
            ],
          ),
        ),
      );

  Widget _chapterCard(int index) {
    final chapter = mathChapters[index];
    final count = OnTapStore.completed(chapter.name);
    final progress = chapter.topics.isEmpty
        ? 0.0
        : count / chapter.topics.length;

    return InkWell(
      onTap: () => _open(index),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(18),
        decoration: OnTapTheme.card(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: OnTapTheme.pale,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'CHƯƠNG ${index + 1}',
                    style: const TextStyle(
                      color: Color(0xFFC75B75),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 17,
                  color: OnTapTheme.pink,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              chapter.name,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: OnTapTheme.ink,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '$count/${chapter.topics.length} chuyên đề đã luyện',
              style: const TextStyle(
                color: OnTapTheme.muted,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: OnTapTheme.pale,
                color: OnTapTheme.pink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnTapChapterPage extends StatelessWidget {
  final int chapterIndex;

  const OnTapChapterPage({
    super.key,
    required this.chapterIndex,
  });

  @override
  Widget build(BuildContext context) {
    final chapter = mathChapters[chapterIndex];

    return Scaffold(backgroundColor: StudentTheme.background(context, light: OnTapTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        title: Text(
          'Chương ${chapterIndex + 1}',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ValueListenableBuilder<Map<String, int>>(
        valueListenable: OnTapStore.results,
        builder: (context, results, _) => ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text(
              chapter.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: OnTapTheme.ink,
              ),
            ),
            const SizedBox(height: 16),
            for (final topic in chapter.topics)
              OnTapTopicCard(
                chapter: chapter.name,
                topic: topic,
              ),
          ],
        ),
      ),
    );
  }
}
