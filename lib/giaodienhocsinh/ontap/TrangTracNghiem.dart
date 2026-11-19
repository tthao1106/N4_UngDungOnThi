
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'OnTapData.dart';
import 'TrangDapAn.dart';

class TrangTracNghiem extends StatefulWidget {
  final String? chapter;
  final OnTapTopic? topic;

  const TrangTracNghiem({
    super.key,
    this.chapter,
    this.topic,
  });

  @override
  TrangTracNghiemState createState() =>
      TrangTracNghiemState();
}

class TrangTracNghiemState extends State<TrangTracNghiem> {
  int index = 0;
  final Map<int, int> answers = {};

  late final OnTapTopic topic;
  late final String chapter;

  @override
  void initState() {
    super.initState();

    chapter = widget.chapter ?? mathChapters.first.name;
    topic = widget.topic ?? mathChapters.first.topics.first;
  }

  Future<void> _finish() async {
    final missing = topic.questions.length - answers.length;

    if (missing > 0) {
      final go = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Nộp bài ngay?'),
          content: Text(
            'Bạn còn $missing câu chưa chọn đáp án.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Làm tiếp'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Nộp bài'),
            ),
          ],
        ),
      );

      if (go != true || !mounted) return;
    }

    final correct = List.generate(
      topic.questions.length,
      (i) => answers[i] == topic.questions[i].correct,
    ).where((v) => v).length;

    OnTapStore.save(chapter, topic.name, correct);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => TrangDapAn(
          chapter: chapter,
          topic: topic,
          answers: Map.of(answers),
        ),
      ),
    );
  }

  Widget _option(int i, String value) {
    final selected = answers[index] == i;

    return InkWell(
      onTap: () {
        setState(() {
          answers[index] = i;
        });
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFFFE7ED)
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? OnTapTheme.pink
                : const Color(0xFFF0E4E9),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? OnTapTheme.pink
                    : OnTapTheme.pale,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                String.fromCharCode(65 + i),
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: selected
                      ? Colors.white
                      : const Color(0xFFBA6176),
                ),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  color: OnTapTheme.ink,
                ),
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected
                  ? OnTapTheme.pink
                  : const Color(0xFFC5BAC0),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = topic.questions[index];

    return Scaffold(backgroundColor: StudentTheme.background(context, light: OnTapTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: Text(
          topic.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  Row(
                    children: [
                      Text(
                        'Câu ${index + 1}/${topic.questions.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: OnTapTheme.ink,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Đã làm ${answers.length}/'
                        '${topic.questions.length}',
                        style: const TextStyle(
                          color: OnTapTheme.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (index + 1) / topic.questions.length,
                      minHeight: 9,
                      backgroundColor: OnTapTheme.pale,
                      color: OnTapTheme.pink,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: OnTapTheme.card(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: OnTapTheme.pale,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'TRẮC NGHIỆM',
                            style: TextStyle(
                              color: Color(0xFFBD5A76),
                              fontWeight: FontWeight.w800,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          question.text,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1.5,
                            fontWeight: FontWeight.w800,
                            color: OnTapTheme.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  for (var i = 0;
                      i < question.options.length;
                      i++)
                    _option(i, question.options[i]),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: index == 0
                          ? null
                          : () => setState(() => index--),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        foregroundColor: OnTapTheme.pink,
                        side: const BorderSide(
                          color: OnTapTheme.pink,
                        ),
                      ),
                      child: const Text('Câu trước'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed:
                          index == topic.questions.length - 1
                              ? _finish
                              : () => setState(() => index++),
                      style: FilledButton.styleFrom(
                        backgroundColor: OnTapTheme.pink,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                      ),
                      child: Text(
                        index == topic.questions.length - 1
                            ? 'Nộp bài'
                            : 'Câu tiếp',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
