import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/giaodienhocsinh/widgets/StudentBottomNav.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';

class KetQuaBaiLam extends StatefulWidget {
  final int tongSoCau;
  final int soCauDung;
  final int thoiGianLamBai;
  final String tenDeThi;

  // Kết quả chấm thực tế do API trả về.
  final Map<String, dynamic>? ketQuaApi;
  final Map<String, dynamic>? examDetail;

  // Giữ tương thích nếu màn hình cũ còn truyền các tham số này.
  final List<int>? dapAnDaChon;
  final List<int>? dapAnDung;
  final List<int>? mucDoCauHoi;

  const KetQuaBaiLam({
    super.key,
    this.tongSoCau = 0,
    this.soCauDung = 0,
    this.thoiGianLamBai = 0,
    this.tenDeThi = 'Đề thi',
    this.ketQuaApi,
    this.examDetail,
    this.dapAnDaChon,
    this.dapAnDung,
    this.mucDoCauHoi,
  });

  @override
  State<KetQuaBaiLam> createState() => _KetQuaBaiLamState();
}

class _KetQuaBaiLamState extends State<KetQuaBaiLam> {
  static const pink = Color(0xFFED75A3);
  static const dark = Color(0xFF202638);
  static const grey = Color(0xFF7B8190);
  static const green = Color(0xFF39CBA2);
  static const red = Color(0xFFF18B9D);

  bool hienDapAn = false;

  Map<String, dynamic> get result => widget.ketQuaApi ?? {};

  int _intValue(String key, [int fallback = 0]) {
    return int.tryParse((result[key] ?? fallback).toString()) ?? fallback;
  }

  double _doubleValue(String key, [double fallback = 0]) {
    return double.tryParse((result[key] ?? fallback).toString()) ?? fallback;
  }

  int get tong => _intValue('totalItems', widget.tongSoCau);

  int get dung => _intValue('correctItems', widget.soCauDung);

  int get sai => _intValue('wrongItems');

  int get chuaTraLoi => _intValue('unansweredItems');

  int get manualGradingQuestionCount => _intValue('manualGradingQuestionCount');

  int get pendingManualGradingCount => _intValue('pendingManualGradingCount');

  bool get scorePending =>
      manualGradingQuestionCount > 0 &&
      result.containsKey('score') &&
      result['score'] == null;

  double get diem => _doubleValue('score', tong == 0 ? 0 : dung * 10 / tong);

  String get _resultStatusText {
    if (pendingManualGradingCount > 0) {
      final scoreNote = tong > 0
          ? 'Điểm hiện tại chưa tính phần tự luận.'
          : 'Phần tự luận chưa được chấm tự động.';
      return '${widget.tenDeThi}\n$scoreNote';
    }

    if (manualGradingQuestionCount > 0) {
      return '${widget.tenDeThi}\nBạn chưa nhập bài tự luận; phần này chưa có điểm.';
    }

    return '${widget.tenDeThi}\nKết quả được chấm bởi hệ thống';
  }

  List<Map<String, dynamic>> get details {
    final raw = result['details'];

    if (raw is! List) return [];

    return raw
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  String _value(Map<String, dynamic> item, String key) {
    return (item[key] ?? '').toString();
  }

  bool _boolValue(Map<String, dynamic> item, String key) {
    final value = item[key];
    return value == true || value == 1 || value == 'true';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: const Color(0xFFFFFBFD),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
                child: Column(
                  children: [
                    _cup(),
                    const SizedBox(height: 12),
                    const Text(
                      'Hoàn thành bài thi!',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _resultStatusText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.5,
                        color: grey,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _baOThongKe(),
                    const SizedBox(height: 22),
                    _nutXemDapAn(),
                    const SizedBox(height: 9),
                    _nutLamLai(),
                    const SizedBox(height: 28),
                    _thongKeChiTiet(),
                    if (hienDapAn) ...[
                      const SizedBox(height: 24),
                      _danhSachDapAn(),
                      const SizedBox(height: 12),
                      _nutAnDapAn(),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const StudentBottomNav(
        selected: StudentSection.exams,
      ),
    );
  }

  Widget _header() {
    return Container(
      height: 55,
      color: const Color(0xFFFFFBFD),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.chevron_left, color: dark, size: 28),
          ),
          const Expanded(
            child: Text(
              'Kết quả bài làm',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _cup() {
    return SizedBox(
      height: 92,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            color: Color(0xFFFFBC3D),
            size: 75,
          ),
          Positioned(
            left: 95,
            top: 15,
            child: Icon(
              Icons.auto_awesome,
              color: pink.withOpacity(0.9),
              size: 19,
            ),
          ),
          const Positioned(
            right: 95,
            top: 4,
            child: Icon(Icons.auto_awesome, color: Color(0xFF83C5F7), size: 20),
          ),
          const Positioned(
            right: 104,
            bottom: 9,
            child: Icon(Icons.star, color: Color(0xFFFFCC5B), size: 14),
          ),
        ],
      ),
    );
  }

  Widget _baOThongKe() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _oThongKe(
                'Điểm số',
                scorePending ? '—' : diem.toStringAsFixed(2),
                scorePending ? '' : '/10',
                green,
              ),
            ),
            const SizedBox(width: 9),
            Expanded(child: _oThongKe('Số câu đúng', '$dung', '/$tong', pink)),
            const SizedBox(width: 9),
            Expanded(
              child: _oThongKe(
                'Thời gian làm',
                '${widget.thoiGianLamBai}',
                ' phút',
                dark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _oThongKe('Câu sai', '$sai', ' câu', red)),
            const SizedBox(width: 9),
            Expanded(
              child: _oThongKe('Chưa trả lời', '$chuaTraLoi', ' câu', grey),
            ),
            const SizedBox(width: 9),
            Expanded(child: _oThongKe('Tổng số', '$tong', ' câu', dark)),
          ],
        ),
      ],
    );
  }

  Widget _oThongKe(String title, String value, String suffix, Color color) {
    return Container(
      height: 77,
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFF2E6EC)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10, color: grey),
          ),
          const SizedBox(height: 7),
          FittedBox(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  TextSpan(
                    text: suffix,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _nutXemDapAn() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            hienDapAn = !hienDapAn;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: pink,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),
        child: Text(
          hienDapAn ? 'Ẩn đáp án' : 'Xem đáp án và giải thích',
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _nutLamLai() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: OutlinedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: pink,
          side: const BorderSide(color: pink, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),
        child: const Text(
          'Quay lại danh sách đề',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _nutAnDapAn() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: OutlinedButton.icon(
        onPressed: () => setState(() => hienDapAn = false),
        icon: const Icon(Icons.visibility_off_outlined),
        label: const Text('Ẩn đáp án'),
        style: OutlinedButton.styleFrom(
          foregroundColor: pink,
          side: const BorderSide(color: pink, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),
      ),
    );
  }

  Widget _thongKeChiTiet() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Thống kê kết quả',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
        ),
        const SizedBox(height: 14),
        _progressRow('Câu đúng', dung, tong, green),
        const SizedBox(height: 12),
        _progressRow('Câu sai', sai, tong, red),
        const SizedBox(height: 12),
        _progressRow('Chưa trả lời', chuaTraLoi, tong, grey),
      ],
    );
  }

  Widget _progressRow(String label, int value, int total, Color color) {
    final progress = total <= 0 ? 0.0 : (value / total).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 12, color: grey),
              ),
            ),
            Text(
              '$value/$total',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: const Color(0xFFF1E8ED),
            color: color,
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _answersForQuestion(
    Map<String, dynamic> resultItem,
  ) {
    final rawQuestions =
        widget.examDetail?['questions'] ?? widget.examDetail?['Questions'];
    if (rawQuestions is! List) return [];

    final questionId = _value(resultItem, 'questionId');
    for (final rawQuestion in rawQuestions.whereType<Map>()) {
      final question = Map<String, dynamic>.from(rawQuestion);
      final id = (question['questionId'] ?? question['QuestionId'] ?? '')
          .toString();
      if (id != questionId) continue;

      final rawAnswers = question['answers'] ?? question['Answers'];
      if (rawAnswers is! List) return [];
      return rawAnswers
          .whereType<Map>()
          .map((answer) => Map<String, dynamic>.from(answer))
          .toList();
    }

    return [];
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

  Widget _multipleChoiceDetails(Map<String, dynamic> item) {
    final answers = _answersForQuestion(item);
    if (answers.isEmpty) {
      return const Text(
        'Không có danh sách phương án của câu hỏi.',
        style: TextStyle(fontSize: 12, color: Colors.black),
      );
    }

    final selectedId = _value(item, 'studentAnswerId');
    final correctId = _value(item, 'correctAnswerId');

    return Column(
      children: answers.asMap().entries.map((entry) {
        final index = entry.key;
        final answer = entry.value;
        final answerId = _answerId(answer);
        final selected = answerId == selectedId && selectedId.isNotEmpty;
        final correct = answerId == correctId && correctId.isNotEmpty;
        final background = correct
            ? const Color(0xFFE3F5E9)
            : selected
            ? const Color(0xFFFCE4E4)
            : Colors.white;
        final borderColor = correct
            ? green
            : selected
            ? red
            : const Color(0xFFE2E7F0);

        return Container(
          key: ValueKey('result-answer-$answerId'),
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 26,
                child: Text(
                  '${_answerLetter(answer, index)}.',
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  _answerContent(answer),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ),
              if (selected || correct) ...[
                const SizedBox(width: 8),
                Icon(
                  selected && !correct ? Icons.cancel : Icons.check_circle,
                  color: selected && !correct ? red : green,
                  size: 20,
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _danhSachDapAn() {
    if (details.isEmpty) {
      return const Text(
        'Máy chủ chưa trả về chi tiết đáp án.',
        style: TextStyle(color: grey),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Chi tiết đáp án và giải thích',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),
        const SizedBox(height: 12),
        ...details.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          final isCorrect = _boolValue(item, 'isCorrect');
          final isAnswered = _boolValue(item, 'isAnswered');
          final requiresManualGrading = _boolValue(
            item,
            'requiresManualGrading',
          );
          final statusColor = requiresManualGrading
              ? const Color(0xFFB7791F)
              : isCorrect
              ? green
              : red;

          final content = _value(item, 'questionContent');
          final type = _value(item, 'questionType');
          final explanation = _value(item, 'explanation');

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFF2E6EC)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      requiresManualGrading
                          ? Icons.hourglass_empty
                          : isCorrect
                          ? Icons.check_circle
                          : Icons.cancel,
                      color: statusColor,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'Câu ${item['questionOrder'] ?? index + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: dark,
                        ),
                      ),
                    ),
                    Text(
                      requiresManualGrading
                          ? isAnswered
                                ? 'Chờ chấm'
                                : 'Chưa làm'
                          : isCorrect
                          ? 'Đúng'
                          : isAnswered
                          ? 'Sai'
                          : 'Chưa làm',
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                if (content.isNotEmpty) ...[
                  const SizedBox(height: 9),
                  Text(
                    content,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  'Dạng câu hỏi: $type',
                  style: const TextStyle(fontSize: 11, color: grey),
                ),
                if (type == 'MULTIPLE_CHOICE') ...[
                  const SizedBox(height: 8),
                  _multipleChoiceDetails(item),
                ],
                if (type == 'SHORT_ANSWER') ...[
                  const SizedBox(height: 8),
                  Text(
                    'Bạn trả lời: ${_value(item, 'studentAnswer').isEmpty ? 'Chưa trả lời' : _value(item, 'studentAnswer')}',
                    style: const TextStyle(fontSize: 12, color: grey),
                  ),
                  Text(
                    'Đáp án đúng: ${_value(item, 'correctAnswer')}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (requiresManualGrading) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Bài làm: ${_value(item, 'studentAnswer').isEmpty ? 'Chưa trả lời' : _value(item, 'studentAnswer')}',
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: grey,
                    ),
                  ),
                ],
                if (type == 'TRUE_FALSE') ...[
                  const SizedBox(height: 8),
                  _trueFalseDetails(item),
                ],
                if (explanation.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F8FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Giải thích: $explanation',
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: dark,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _trueFalseDetails(Map<String, dynamic> item) {
    final raw = item['propositions'];

    if (raw is! List) {
      return const Text(
        'Máy chủ không trả về chi tiết từng ý Đúng/Sai.',
        style: TextStyle(fontSize: 12, color: grey),
      );
    }

    final answers = _answersForQuestion(item);

    return Column(
      children: raw.whereType<Map>().map((rawItem) {
        final proposition = Map<String, dynamic>.from(rawItem);
        final letter = _value(proposition, 'answerLetter');
        Map<String, dynamic>? matchingAnswer;
        for (var index = 0; index < answers.length; index++) {
          if (_answerLetter(answers[index], index) == letter.toUpperCase()) {
            matchingAnswer = answers[index];
            break;
          }
        }
        final content = _value(proposition, 'answerContent').isNotEmpty
            ? _value(proposition, 'answerContent')
            : matchingAnswer == null
            ? ''
            : _answerContent(matchingAnswer);
        final studentAnswer = proposition['studentAnswer'];
        final correct = _boolValue(proposition, 'isCorrect');
        final isAnswered = _boolValue(proposition, 'isAnswered');
        final background = !isAnswered
            ? const Color(0xFFF1F2F4)
            : correct
            ? const Color(0xFFE3F5E9)
            : const Color(0xFFFCE4E4);

        return Container(
          key: ValueKey('result-proposition-$letter'),
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: background,
            border: Border.all(
              color: !isAnswered
                  ? const Color(0xFFD8DDE5)
                  : correct
                  ? green
                  : red,
            ),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$letter. $content',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _trueFalseResultChoice(
                            label: 'Đúng',
                            selected: studentAnswer == true,
                            isCorrect: correct,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _trueFalseResultChoice(
                            label: 'Sai',
                            selected: studentAnswer == false,
                            isCorrect: correct,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _trueFalseResultChoice({
    required String label,
    required bool selected,
    required bool isCorrect,
  }) {
    final color = selected
        ? isCorrect
              ? green
              : red
        : grey;
    final background = selected
        ? isCorrect
              ? const Color(0xFFE3F5E9)
              : const Color(0xFFFCE4E4)
        : Colors.transparent;

    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            selected
                ? Icons.check_box_rounded
                : Icons.check_box_outline_blank_rounded,
            color: selected ? color : const Color(0xFFB7BBC4),
            size: 18,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: selected ? color : grey,
              fontSize: 12,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
