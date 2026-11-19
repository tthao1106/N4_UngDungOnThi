
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'OnTapData.dart';
import 'TrangTracNghiem.dart';

class TrangDapAn extends StatefulWidget {
  final String? chapter;
  final OnTapTopic? topic;
  final Map<int, int>? answers;

  const TrangDapAn({
    super.key,
    this.chapter,
    this.topic,
    this.answers,
  });

  @override
  TrangDapAnState createState() => TrangDapAnState();
}

class TrangDapAnState extends State<TrangDapAn> {
  Widget _review(
    int index,
    OnTapQuestion q,
    int? selected,
  ) {
    final ok = selected == q.correct;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: OnTapTheme.card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Câu ${index + 1}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: OnTapTheme.ink,
                  ),
                ),
              ),
              Icon(
                ok ? Icons.check_circle : Icons.cancel,
                color: ok ? Colors.green : Colors.redAccent,
              ),
              const SizedBox(width: 5),
              Text(
                ok ? 'Đúng' : 'Sai',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: ok ? Colors.green : Colors.redAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            q.text,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: OnTapTheme.ink,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Bạn chọn: ${selected == null ? 'Chưa trả lời' : '${String.fromCharCode(65 + selected)}. ${q.options[selected]}'}',
            style: TextStyle(
              color: ok
                  ? Colors.green.shade700
                  : Colors.redAccent,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Đáp án đúng: '
            '${String.fromCharCode(65 + q.correct)}. '
            '${q.options[q.correct]}',
            style: const TextStyle(
              color: Color(0xFF25875B),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            'Giải thích: ${q.explanation}',
            style: const TextStyle(
              color: OnTapTheme.muted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chapter =
        widget.chapter ?? mathChapters.first.name;

    final topic =
        widget.topic ?? mathChapters.first.topics.first;

    final answers = widget.answers ?? <int, int>{};

    final correct = List.generate(
      topic.questions.length,
      (i) => answers[i] == topic.questions[i].correct,
    ).where((x) => x).length;

    return Scaffold(backgroundColor: StudentTheme.background(context, light: OnTapTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Kết quả & đáp án',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFC8888),
                    Color(0xFFFFB4BF),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.emoji_events_rounded,
                    size: 46,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Bạn đã hoàn thành!',
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    '$correct/${topic.questions.length} câu đúng',
                    style: const TextStyle(
                      fontSize: 29,
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '${(correct * 100 / topic.questions.length).round()}% chính xác',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Xem lại từng câu',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w900,
                color: OnTapTheme.ink,
              ),
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < topic.questions.length; i++)
              _review(
                i,
                topic.questions[i],
                answers[i],
              ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => TrangTracNghiem(
                    chapter: chapter,
                    topic: topic,
                  ),
                ),
              ),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Luyện lại chuyên đề'),
              style: FilledButton.styleFrom(
                backgroundColor: OnTapTheme.pink,
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                ),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.maybePop(context),
              child: const Text('Quay lại danh sách'),
            ),
          ],
        ),
      ),
    );
  }
}
