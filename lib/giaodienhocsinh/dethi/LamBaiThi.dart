import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'KetQuaBaiLam.dart';

class LamBaiThi extends StatefulWidget {
  final String examId;
  final String attemptId;
  final Map<String, dynamic> examDetail;

  const LamBaiThi({
    super.key,
    required this.examId,
    required this.attemptId,
    required this.examDetail,
  });

  @override
  State<LamBaiThi> createState() => _LamBaiThiState();
}

class _LamBaiThiState extends State<LamBaiThi> {
  static const pink = Color(0xFFEF5DA8);
  static const dark = Color(0xFF17233C);
  static const grey = Color(0xFF777777);

  late final List<Map<String, dynamic>> questions;
  late final List<String?> selectedAnswerIds;
  late final List<Map<String, bool>> trueFalseAnswers;
  late final List<TextEditingController> shortAnswerControllers;
  late final List<bool> marked;
  late final List<Timer?> saveTimers;
  final List<Future<void>> _answerSaveRequests = [];

  int currentIndex = 0;
  int remainingSeconds = 90 * 60;

  Timer? timer;
  bool submitted = false;
  bool submitting = false;

  int get totalDuration {
    final value =
        widget.examDetail['duration'] ?? widget.examDetail['Duration'] ?? 90;
    final minutes = int.tryParse(value.toString()) ?? 90;
    return minutes * 60;
  }

  @override
  void initState() {
    super.initState();

    final rawQuestions =
        widget.examDetail['questions'] ?? widget.examDetail['Questions'];

    if (rawQuestions is! List || rawQuestions.isEmpty) {
      questions = [];
    } else {
      questions = rawQuestions
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }

    selectedAnswerIds = List<String?>.filled(questions.length, null);

    trueFalseAnswers = List.generate(questions.length, (_) => <String, bool>{});

    shortAnswerControllers = List.generate(
      questions.length,
      (_) => TextEditingController(),
    );

    marked = List<bool>.filled(questions.length, false);
    saveTimers = List<Timer?>.filled(questions.length, null);

    final initialDuration = totalDuration;
    remainingSeconds = initialDuration > 0 ? initialDuration : 90 * 60;

    _startTimer();
  }

  void _startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || submitted || submitting) return;

      if (remainingSeconds <= 1) {
        setState(() {
          remainingSeconds = 0;
        });
        submitExam(autoSubmit: true);
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();

    for (final saveTimer in saveTimers) {
      saveTimer?.cancel();
    }

    for (final controller in shortAnswerControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  Map<String, dynamic> _question(int index) => questions[index];

  String _questionType(Map<String, dynamic> question) {
    return (question['questionType'] ?? question['QuestionType'] ?? '')
        .toString()
        .toUpperCase();
  }

  String _questionId(Map<String, dynamic> question) {
    return (question['questionId'] ?? question['QuestionId'] ?? '').toString();
  }

  String _questionContent(Map<String, dynamic> question) {
    return (question['questionContent'] ?? question['QuestionContent'] ?? '')
        .toString();
  }

  List<Map<String, dynamic>> _answers(Map<String, dynamic> question) {
    final raw = question['answers'] ?? question['Answers'];

    if (raw is! List) return [];

    return raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  String _answerId(Map<String, dynamic> answer) {
    return (answer['answerId'] ?? answer['AnswerId'] ?? '').toString();
  }

  String _answerLetter(Map<String, dynamic> answer, int index) {
    return (answer['answerLetter'] ??
            answer['AnswerLetter'] ??
            String.fromCharCode(65 + index))
        .toString()
        .toUpperCase();
  }

  String _answerContent(Map<String, dynamic> answer) {
    return (answer['answerContent'] ?? answer['AnswerContent'] ?? '')
        .toString();
  }

  String get timeText {
    final h = remainingSeconds ~/ 3600;
    final m = (remainingSeconds % 3600) ~/ 60;
    final s = remainingSeconds % 60;

    String two(int n) => n.toString().padLeft(2, '0');

    return '${two(h)}:${two(m)}:${two(s)}';
  }

  bool _isAnswered(int index) {
    final type = _questionType(_question(index));

    if (type == 'MULTIPLE_CHOICE') {
      return selectedAnswerIds[index] != null;
    }

    if (type == 'TRUE_FALSE') {
      return trueFalseAnswers[index].isNotEmpty;
    }

    if (type == 'SHORT_ANSWER' ||
        type == 'LITERATURE_READING' ||
        type == 'LITERATURE_WRITING') {
      return shortAnswerControllers[index].text.trim().isNotEmpty;
    }

    return false;
  }

  int get answeredCount {
    int count = 0;
    for (int i = 0; i < questions.length; i++) {
      if (_isAnswered(i)) count++;
    }
    return count;
  }

  void changeQuestion(int index) {
    if (index < 0 || index >= questions.length) return;

    FocusScope.of(context).unfocus();

    setState(() {
      currentIndex = index;
    });
  }

  void _scheduleSave(int index) {
    if (submitted || submitting) return;

    saveTimers[index]?.cancel();
    saveTimers[index] = Timer(
      const Duration(milliseconds: 500),
      () => _saveAnswerSafely(index),
    );
  }

  Future<void> _saveAnswerSafely(int index) async {
    final request = saveAnswer(index);
    _answerSaveRequests.add(request);
    try {
      await request;
    } catch (e) {
      if (!mounted || submitted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Chưa lưu được câu ${index + 1}: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    } finally {
      _answerSaveRequests.remove(request);
    }
  }

  Map<String, dynamic>? _answerPayload(int index) {
    if (index < 0 || index >= questions.length || !_isAnswered(index)) {
      return null;
    }

    final question = _question(index);
    final type = _questionType(question);
    final questionId = _questionId(question);

    if (questionId.isEmpty) return null;

    final body = <String, dynamic>{
      'questionId': questionId,
      'isMarked': marked[index],
    };

    if (type == 'MULTIPLE_CHOICE') {
      body['answerId'] = selectedAnswerIds[index];
    } else if (type == 'TRUE_FALSE') {
      body['trueFalseAnswers'] = Map<String, bool>.from(
        trueFalseAnswers[index],
      );
    } else if (type == 'SHORT_ANSWER' ||
        type == 'LITERATURE_READING' ||
        type == 'LITERATURE_WRITING') {
      body['answerText'] = shortAnswerControllers[index].text;
    } else {
      return null;
    }

    return body;
  }

  Future<void> saveAnswer(int index) async {
    if (submitted || submitting) {
      return;
    }

    final answer = _answerPayload(index);
    if (answer == null) return;

    await ApiService.post('/api/exams/${widget.examId}/answers', {
      'attemptId': widget.attemptId,
      ...answer,
    });
  }

  Future<void> _saveAllAnswers() async {
    for (int i = 0; i < questions.length; i++) {
      saveTimers[i]?.cancel();
    }

    final inFlightSaves = List<Future<void>>.of(_answerSaveRequests);
    if (inFlightSaves.isNotEmpty) {
      try {
        await Future.wait(inFlightSaves);
      } catch (_) {
        // Autosave errors are shown to the user; retry all answers below.
      }
    }

    final answers = <Map<String, dynamic>>[];
    for (int i = 0; i < questions.length; i++) {
      final answer = _answerPayload(i);
      if (answer != null) answers.add(answer);
    }

    if (answers.isEmpty) return;

    await ApiService.post('/api/exams/${widget.examId}/answers/batch', {
      'attemptId': widget.attemptId,
      'answers': answers,
    });
  }

  Future<void> submitExam({bool autoSubmit = false}) async {
    if (submitted || submitting || !mounted) return;

    if (!autoSubmit) {
      final remaining = questions.length - answeredCount;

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
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Tiếp tục làm'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: pink,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Nộp bài'),
              ),
            ],
          );
        },
      );

      if (!mounted || confirmed != true) return;
    }

    setState(() {
      submitting = true;
    });

    timer?.cancel();

    try {
      await _saveAllAnswers();

      final response = await ApiService.post(
        '/api/exams/${widget.examId}/submit',
        {'attemptId': widget.attemptId},
      );

      if (response is! Map) {
        throw Exception('Dữ liệu kết quả từ máy chủ không hợp lệ.');
      }

      final result = Map<String, dynamic>.from(response);

      if (!mounted) return;

      submitted = true;

      final usedSeconds = totalDuration - remainingSeconds;
      final examName =
          (widget.examDetail['examName'] ??
                  widget.examDetail['ExamName'] ??
                  'Đề thi')
              .toString();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => KetQuaBaiLam(
            tenDeThi: examName,
            thoiGianLamBai: (usedSeconds / 60).ceil(),
            ketQuaApi: result,
            examDetail: widget.examDetail,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        submitting = false;
      });
      if (remainingSeconds > 0) {
        _startTimer();
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Nộp bài chưa thành công: $e. Bài làm vẫn được giữ lại, hãy thử nộp lại.',
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  Widget _multipleChoice(int index, Map<String, dynamic> question) {
    final answers = _answers(question);

    return Column(
      children: List.generate(answers.length, (answerIndex) {
        final answer = answers[answerIndex];
        final id = _answerId(answer);
        final letter = _answerLetter(answer, answerIndex);
        final selected = selectedAnswerIds[index] == id;

        return Padding(
          padding: const EdgeInsets.only(bottom: 11),
          child: InkWell(
            onTap: () {
              setState(() {
                selectedAnswerIds[index] = id;
              });
              _scheduleSave(index);
            },
            borderRadius: BorderRadius.circular(9),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFFFE5F0) : Colors.white,
                border: Border.all(
                  color: selected ? pink : const Color(0xFFE2E7F0),
                  width: selected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                children: [
                  Icon(
                    selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: selected ? pink : Colors.grey,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '$letter. ${_answerContent(answer)}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF505357),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _trueFalse(int index, Map<String, dynamic> question) {
    final answers = _answers(question);

    return Column(
      children: answers.asMap().entries.map((entry) {
        final answerIndex = entry.key;
        final answer = entry.value;
        final letter = _answerLetter(answer, answerIndex);
        final value = trueFalseAnswers[index][letter];

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$letter. ${_answerContent(answer)}',
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: dark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _trueFalseButton(
                      label: 'Đúng',
                      selected: value == true,
                      onTap: () {
                        setState(() {
                          trueFalseAnswers[index][letter] = true;
                        });
                        _scheduleSave(index);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _trueFalseButton(
                      label: 'Sai',
                      selected: value == false,
                      onTap: () {
                        setState(() {
                          trueFalseAnswers[index][letter] = false;
                        });
                        _scheduleSave(index);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _trueFalseButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: selected ? const Color(0xFFFFE5F0) : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                selected
                    ? Icons.check_box_rounded
                    : Icons.check_box_outline_blank_rounded,
                color: selected ? pink : const Color(0xFFB7BBC4),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: selected ? pink : grey,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shortAnswer(int index) {
    return TextField(
      controller: shortAnswerControllers[index],
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      onChanged: (_) {
        setState(() {});
        _scheduleSave(index);
      },
      onSubmitted: (_) => _saveAnswerSafely(index),
      decoration: InputDecoration(
        hintText: 'Nhập câu trả lời của bạn...',
        filled: true,
        fillColor: StudentTheme.surface(context),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE2E7F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: pink, width: 1.5),
        ),
      ),
    );
  }

  Widget _essayAnswer(int index) {
    return TextField(
      key: ValueKey('essay-answer-$index'),
      controller: shortAnswerControllers[index],
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      textCapitalization: TextCapitalization.sentences,
      minLines: 8,
      maxLines: null,
      onChanged: (_) {
        setState(() {});
        _scheduleSave(index);
      },
      decoration: InputDecoration(
        hintText: 'Viết bài làm của bạn tại đây...',
        alignLabelWithHint: true,
        filled: true,
        fillColor: StudentTheme.surface(context),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE2E7F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: pink, width: 1.5),
        ),
      ),
    );
  }

  Widget _questionBody(int index, Map<String, dynamic> question) {
    final type = _questionType(question);

    if (type == 'MULTIPLE_CHOICE') {
      return _multipleChoice(index, question);
    }

    if (type == 'TRUE_FALSE') {
      return _trueFalse(index, question);
    }

    if (type == 'SHORT_ANSWER') {
      return _shortAnswer(index);
    }

    if (type == 'LITERATURE_READING' || type == 'LITERATURE_WRITING') {
      return _essayAnswer(index);
    }

    return const Text(
      'Dạng câu hỏi này hiện chưa được hỗ trợ.',
      style: TextStyle(color: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        backgroundColor: StudentTheme.background(context, light: Colors.white),
        appBar: AppBar(title: const Text('Làm bài thi')),
        body: const Center(child: Text('Đề thi chưa có câu hỏi.')),
      );
    }

    final question = _question(currentIndex);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !submitted && !submitting) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Bạn hãy nộp bài trước khi thoát khỏi đề thi.'),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: StudentTheme.background(context, light: Colors.white),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(12, 18, 12, 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      StudentTheme.surface(context),
                      StudentTheme.tint(context, const Color(0xFFF3EBEB)),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 48),
                    const Expanded(
                      child: Text(
                        'Làm Đề',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: dark,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 48,
                      child: submitting
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: pink,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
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
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                            onPressed: submitting ? null : () => submitExam(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF608B),
                              foregroundColor: Colors.white,
                            ),
                            child: Text(submitting ? 'Đang nộp...' : 'Nộp bài'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: questions.isEmpty
                            ? 0
                            : answeredCount / questions.length,
                        minHeight: 8,
                        backgroundColor: const Color(0xFFFFE5F0),
                        color: pink,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Câu ${currentIndex + 1}/${questions.length}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: dark,
                            ),
                          ),
                        ),
                        Checkbox(
                          value: marked[currentIndex],
                          activeColor: pink,
                          onChanged: submitting
                              ? null
                              : (value) {
                                  setState(() {
                                    marked[currentIndex] = value ?? false;
                                  });
                                  if (_isAnswered(currentIndex)) {
                                    _scheduleSave(currentIndex);
                                  }
                                },
                        ),
                        const Text('Đánh dấu', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      _questionContent(question),
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 22),
                    _questionBody(currentIndex, question),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: currentIndex == 0 || submitting
                                ? null
                                : () => changeQuestion(currentIndex - 1),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: pink,
                              side: const BorderSide(color: pink),
                            ),
                            child: const Text('← Câu trước'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: submitting
                                ? null
                                : currentIndex == questions.length - 1
                                ? () => submitExam()
                                : () => changeQuestion(currentIndex + 1),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: pink,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              currentIndex == questions.length - 1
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
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(questions.length, (index) {
                        final isCurrent = index == currentIndex;
                        final isAnswered = _isAnswered(index);

                        return InkWell(
                          onTap: () => changeQuestion(index),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 46,
                            height: 46,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isCurrent
                                  ? pink
                                  : isAnswered
                                  ? const Color(0xFFFFE5F0)
                                  : const Color(0xFFF1F3F6),
                              borderRadius: BorderRadius.circular(8),
                              border: marked[index]
                                  ? Border.all(color: Colors.orange, width: 2)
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
                      }),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Đã trả lời: $answeredCount/${questions.length}',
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
      ),
    );
  }
}
