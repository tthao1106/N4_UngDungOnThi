
import 'dart:async';
import 'package:flutter/material.dart';
import 'KetQuaBaiLam.dart';

class ExamQuestion {
  final String content;
  final List<String> options;
  final int correctAnswer;

  const ExamQuestion(
    this.content,
    this.options,
    this.correctAnswer,
  );
}

const examQuestions = <ExamQuestion>[
  ExamQuestion(
    'Cho khối chóp S.ABCD có chiều cao bằng 4 và đáy ABCD có diện tích bằng 3. Thể tích của khối chóp đã cho bằng?',
    ['7', '5', '4', '12'],
    2,
  ),
  ExamQuestion(
    'Trong không gian Oxyz, cho hai điểm A(3;-2;3) và B(-1;2;5).\nTìm tọa độ trung điểm I của đoạn thẳng AB.',
    [
      'I (-2;2;1).',
      'I (1;0;4).',
      'I (2;0;8).',
      'I (2;-2;-1).',
    ],
    1,
  ),
  ExamQuestion(
    'Trong không gian Oxyz, mặt phẳng (Oxz) có phương trình là?',
    [
      'x = 0',
      'z = 0',
      'x + y + z = 0',
      'y = 0',
    ],
    3,
  ),
];

class LamBaiThi extends StatefulWidget {
  final int initialIndex;

  const LamBaiThi({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<LamBaiThi> createState() => _LamBaiThiState();
}

class _LamBaiThiState extends State<LamBaiThi> {
  late int currentIndex;
  late final List<int?> answers;
  late final List<bool> marked;
  late final Timer timer;

  int remainingSeconds = 90 * 60;
  bool submitted = false;

  @override
  void initState() {
    super.initState();

    currentIndex = widget.initialIndex.clamp(
      0,
      examQuestions.length - 1,
    );

    answers = List<int?>.filled(
      examQuestions.length,
      null,
    );

    marked = List<bool>.filled(
      examQuestions.length,
      false,
    );

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (!mounted || submitted) return;

        if (remainingSeconds <= 1) {
          setState(() {
            remainingSeconds = 0;
          });
          submitExam();
        } else {
          setState(() {
            remainingSeconds--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  String get timeText {
    final h = remainingSeconds ~/ 3600;
    final m = (remainingSeconds % 3600) ~/ 60;
    final s = remainingSeconds % 60;

    String two(int n) => n.toString().padLeft(2, '0');

    return '${two(h)}:${two(m)}:${two(s)}';
  }

  int get answeredCount {
    return answers.where((answer) => answer != null).length;
  }

  int get correctCount {
    int count = 0;

    for (int i = 0; i < examQuestions.length; i++) {
      if (answers[i] == examQuestions[i].correctAnswer) {
        count++;
      }
    }

    return count;
  }

  void changeQuestion(int index) {
    if (index < 0 || index >= examQuestions.length) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      currentIndex = index;
    });
  }

  // Nộp bài và chuyển kết quả thực tế sang màn hình kết quả.
  void submitExam() {
    if (submitted || !mounted) return;

    submitted = true;
    timer.cancel();

    final usedSeconds = 90 * 60 - remainingSeconds;

    // Câu chưa trả lời được chuyển thành -1.
    final selectedAnswers =
        answers.map((answer) => answer ?? -1).toList();

    final correctAnswerIndexes = examQuestions
        .map((question) => question.correctAnswer)
        .toList();

    final totalQuestions = examQuestions.length;
    final correctAnswers = correctCount;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => KetQuaBaiLam(
          tenDeThi: 'Đề thi thử THPTQG 2024 - Đề 1',
          soCauDung: correctAnswers,
          tongSoCau: totalQuestions,
          thoiGianLamBai: (usedSeconds / 60).ceil(),
          dapAnDaChon: selectedAnswers,
          dapAnDung: correctAnswerIndexes,
        ),
      ),
    );
  }

  Future<void> confirmSubmit() async {
    if (submitted) return;

    final remaining = examQuestions.length - answeredCount;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Xác nhận nộp bài'),
          content: Text(
            remaining == 0
                ? 'Bạn đã trả lời tất cả câu hỏi. Bạn muốn nộp bài?'
                : 'Bạn còn $remaining câu chưa trả lời. Bạn vẫn muốn nộp bài?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Tiếp tục làm'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF5DA8),
                foregroundColor: Colors.white,
              ),
              child: const Text('Nộp bài'),
            ),
          ],
        );
      },
    );

    if (!mounted || submitted) return;

    if (confirmed == true) {
      submitExam();
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = examQuestions[currentIndex];
    const pink = Color(0xFFEF5DA8);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(
                12,
                18,
                12,
                20,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white,
                    Color(0xB0F3EBEB),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.maybePop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Expanded(
                    child: Text(
                      'Làm Đề',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF16202E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Thời gian và nút nộp bài.
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE5F0),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.timer_outlined,
                          size: 32,
                          color: pink,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Thời gian còn lại',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF4A4C52),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                timeText,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: confirmSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFFFF608B),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Nộp bài'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Thanh tiến độ trả lời.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: answeredCount / examQuestions.length,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFFFE5F0),
                      color: pink,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Số thứ tự câu và đánh dấu.
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Câu ${currentIndex + 1}/${examQuestions.length}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF16202E),
                          ),
                        ),
                      ),
                      Checkbox(
                        value: marked[currentIndex],
                        activeColor: pink,
                        onChanged: (value) {
                          setState(() {
                            marked[currentIndex] =
                                value ?? false;
                          });
                        },
                      ),
                      const Text(
                        'Đánh dấu',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Nội dung câu hỏi.
                  Text(
                    question.content,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Color(0xFF16202E),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Các đáp án A, B, C, D.
                  ...List.generate(
                    question.options.length,
                    (index) {
                      final selected =
                          answers[currentIndex] == index;

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 11,
                        ),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              answers[currentIndex] = index;
                            });
                          },
                          borderRadius:
                              BorderRadius.circular(9),
                          child: Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFFFE5F0)
                                  : Colors.white,
                              border: Border.all(
                                color: selected
                                    ? pink
                                    : const Color(0xFFE2E7F0),
                                width: selected ? 2 : 1,
                              ),
                              borderRadius:
                                  BorderRadius.circular(9),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  selected
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: selected
                                      ? pink
                                      : Colors.grey,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    '${String.fromCharCode(65 + index)}. ${question.options[index]}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF505357),
                                      fontWeight:
                                          FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 18),

                  // Nút chuyển câu.
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: currentIndex == 0
                              ? null
                              : () {
                                  changeQuestion(
                                    currentIndex - 1,
                                  );
                                },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: pink,
                            side: const BorderSide(
                              color: pink,
                            ),
                          ),
                          child: const Text('← Câu trước'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: currentIndex ==
                                  examQuestions.length - 1
                              ? confirmSubmit
                              : () {
                                  changeQuestion(
                                    currentIndex + 1,
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: pink,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                            currentIndex ==
                                    examQuestions.length - 1
                                ? 'Nộp bài'
                                : 'Câu tiếp theo →',
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Danh sách câu hỏi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Chọn nhanh câu hỏi.
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(
                      examQuestions.length,
                      (index) {
                        final isCurrent =
                            index == currentIndex;
                        final isAnswered =
                            answers[index] != null;

                        return InkWell(
                          onTap: () {
                            changeQuestion(index);
                          },
                          borderRadius:
                              BorderRadius.circular(8),
                          child: Container(
                            width: 46,
                            height: 46,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isCurrent
                                  ? pink
                                  : isAnswered
                                      ? const Color(
                                          0xFFFFE5F0,
                                        )
                                      : const Color(
                                          0xFFF1F3F6,
                                        ),
                              borderRadius:
                                  BorderRadius.circular(8),
                              border: marked[index]
                                  ? Border.all(
                                      color: Colors.orange,
                                      width: 2,
                                    )
                                  : null,
                            ),
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isCurrent
                                    ? Colors.white
                                    : Colors.black87,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Đã trả lời: $answeredCount/${examQuestions.length}',
                    style: const TextStyle(
                      color: Color(0xFF5B6472),
                      fontSize: 13,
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
