import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

import 'OnTapData.dart';
import 'TrangChuyenDeToan.dart';

class TrangChuyenDeMon extends StatelessWidget {
  final String subject;
  final List<OnTapChapter> chapters;
  final Color color;

  const TrangChuyenDeMon({
    super.key,
    required this.subject,
    required this.chapters,
    required this.color,
  });

  void _openChapter(BuildContext context, OnTapChapter chapter) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OnTapChapterPage(chapter: chapter)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: OnTapTheme.background,
      ),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Ôn tập $subject',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      body: ValueListenableBuilder<Map<String, int>>(
        valueListenable: OnTapStore.results,
        builder: (context, _, _) => ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text(
              'Chọn nội dung ôn tập',
              style: const TextStyle(
                color: OnTapTheme.ink,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'Chọn một chuyên đề để làm câu hỏi và xem kết quả.',
              style: TextStyle(
                color: StudentTheme.mutedTextColor(OnTapTheme.muted),
              ),
            ),
            const SizedBox(height: 20),
            for (var index = 0; index < chapters.length; index++)
              _chapterCard(context, chapters[index], index),
          ],
        ),
      ),
    );
  }

  Widget _chapterCard(BuildContext context, OnTapChapter chapter, int index) {
    final completed = OnTapStore.completed(chapter.name);
    final progress = chapter.topics.isEmpty
        ? 0.0
        : completed / chapter.topics.length;

    return InkWell(
      onTap: () => _openChapter(context, chapter),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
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
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'PHẦN ${index + 1}',
                    style: TextStyle(
                      color: color,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const Spacer(),
                Icon(Icons.arrow_forward_ios_rounded, size: 17, color: color),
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
              '$completed/${chapter.topics.length} chuyên đề đã luyện',
              style: const TextStyle(color: OnTapTheme.muted, fontSize: 12),
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: OnTapTheme.pale,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
