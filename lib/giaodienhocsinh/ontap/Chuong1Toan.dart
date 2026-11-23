
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'OnTapData.dart';
import 'TrangTracNghiem.dart';

class Chuong1Toan extends StatefulWidget {
  const Chuong1Toan({super.key});

  @override
  Chuong1ToanState createState() => Chuong1ToanState();
}

class Chuong1ToanState extends State<Chuong1Toan> {
  @override
  Widget build(BuildContext context) {
    return const OnTapChapterTopics(chapterIndex: 0);
  }
}

class OnTapChapterTopics extends StatelessWidget {
  final int chapterIndex;

  const OnTapChapterTopics({
    super.key,
    required this.chapterIndex,
  });

  @override
  Widget build(BuildContext context) {
    final chapter = mathChapters[chapterIndex];

    return Scaffold(backgroundColor: StudentTheme.background(context, light: OnTapTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Chương ${chapterIndex + 1}',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: ValueListenableBuilder<Map<String, int>>(
        valueListenable: OnTapStore.results,
        builder: (context, results, _) => ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFC8888),
                    Color(0xFFFFB5C0),
                  ],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.auto_stories_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    chapter.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '${chapter.topics.length} chuyên đề • '
                    '${OnTapStore.completed(chapter.name)} đã luyện',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Danh sách chuyên đề',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: OnTapTheme.ink,
              ),
            ),
            const SizedBox(height: 14),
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

class OnTapTopicCard extends StatelessWidget {
  final String chapter;
  final OnTapTopic topic;

  const OnTapTopicCard({
    super.key,
    required this.chapter,
    required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    final result = OnTapStore.results.value[
        OnTapStore.key(chapter, topic.name)];

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TrangTracNghiem(
            chapter: chapter,
            topic: topic,
          ),
        ),
      ),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 13),
        padding: const EdgeInsets.all(18),
        decoration: OnTapTheme.card(),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: OnTapTheme.pale,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                result == null
                    ? Icons.edit_note_rounded
                    : Icons.check_circle_rounded,
                color: OnTapTheme.pink,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: OnTapTheme.ink,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    result == null
                        ? '${topic.questions.length} câu hỏi • Chưa luyện'
                        : 'Kết quả gần nhất: $result/'
                          '${topic.questions.length} câu đúng',
                    style: const TextStyle(
                      color: OnTapTheme.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: OnTapTheme.pink,
            ),
          ],
        ),
      ),
    );
  }
}
