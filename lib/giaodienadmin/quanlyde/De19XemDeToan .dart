
import 'package:flutter/material.dart';
import 'package:ungdungonthi/models/admin/admin_exam.dart';
import 'package:ungdungonthi/models/admin/exam_detail.dart';
import 'package:ungdungonthi/services/admin_exam_service.dart';

class De19XemDeToan extends StatefulWidget {
  final AdminExam exam;

  const De19XemDeToan({
    super.key,
    required this.exam,
  });

  @override
  State<De19XemDeToan> createState() => _De19XemDeToanState();
}

class _De19XemDeToanState extends State<De19XemDeToan> {
  static const _navy = Color(0xFF072C56);
  static const _grey = Color(0xFF6B7280);
  static const _border = Color(0xFFCBD5E1);
  static const _bg = Color(0xFFF6F4F0);

  final AdminExamService _examService = AdminExamService();

  ExamDetail? _examDetail;
  bool _isLoading = true;
  String? _errorMessage;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _loadExam();
  }

  Future<void> _loadExam() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _examService.getExamById(widget.exam.examId);

      if (!mounted) return;

      setState(() {
        _examDetail = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          color: _bg,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _buildBody(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 25,
        left: 20,
        right: 20,
        bottom: 15,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 35,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 22,
                color: _navy,
              ),
            ),
          ),
          const Expanded(
            child: Text(
              'Xem đề',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _navy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(
            width: 35,
            child: Icon(
              Icons.more_vert,
              size: 24,
              color: _navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: _navy),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 45,
              ),
              const SizedBox(height: 12),
              const Text(
                'Không thể tải chi tiết đề thi',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _grey,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _loadExam,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _navy,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    if (_examDetail == null) {
      return const Center(
        child: Text('Không có dữ liệu đề thi'),
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 5, 20, 0),
            child: Column(
              children: [
                _buildTabBar(),
                const SizedBox(height: 10),
                _buildExamCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: const Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                _tab('Đề thi', 0),
                _tab('Đáp án', 1),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _examDetail!.examName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _navy,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tab(String label, int index) {
    final selected = _selectedTab == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.white : null,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? _navy : _grey,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExamCard() {
    final questions = [..._examDetail!.questions]
      ..sort((a, b) => a.questionOrder.compareTo(b.questionOrder));

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.symmetric(
        vertical: 17,
        horizontal: 17,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _examInfo(),
          const SizedBox(height: 8),
          const Divider(
            height: 1,
            thickness: 1,
            color: _border,
          ),
          const SizedBox(height: 12),

          if (questions.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Đề thi chưa có câu hỏi.',
                  style: TextStyle(color: _grey),
                ),
              ),
            )
          else
            ..._buildQuestionList(questions),
        ],
      ),
    );
  }

  Widget _examInfo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              _InfoText(
                _examDetail!.examName,
                bold: true,
                center: true,
              ),
              const SizedBox(height: 4),
              _InfoText(
                _getSubjectName(_examDetail!.subjectId),
                bold: true,
                center: true,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InfoText(
                'Bài thi: ${_getSubjectName(_examDetail!.subjectId)}',
                bold: true,
              ),
              const SizedBox(height: 4),
              _InfoText(
                'Thời gian: ${_examDetail!.duration} phút',
              ),
              const SizedBox(height: 4),
              _InfoText(
                'Số câu hỏi: ${_examDetail!.totalQuestion}',
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildQuestionList(
    List<ExamQuestionDetail> questions,
  ) {
    final widgets = <Widget>[];
    int? currentPart;

    for (final question in questions) {
      if (question.partNumber != null &&
          question.partNumber != currentPart) {
        currentPart = question.partNumber;

        widgets.add(
          _buildPartTitle(currentPart!),
        );
      }

      widgets.add(
        _buildQuestion(question),
      );
    }

    return widgets;
  }

  Widget _buildPartTitle(int partNumber) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 12,
        bottom: 10,
      ),
      child: Text(
        'PHẦN $partNumber',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildQuestion(ExamQuestionDetail question) {
    final isAnswerTab = _selectedTab == 1;

    final correctAnswers = question.answers
        .where((answer) => answer.isCorrect == 1)
        .toList();

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Câu ${question.questionOrder}. ${question.questionContent}',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),

          if (question.answers.isNotEmpty) ...[
            const SizedBox(height: 7),
            ...question.answers.map(
              (answer) => _buildAnswer(answer, isAnswerTab),
            ),
          ],

          if (isAnswerTab &&
              (question.explanation?.trim().isNotEmpty ?? false)) ...[
            const SizedBox(height: 5),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Giải thích: ${question.explanation}',
                style: const TextStyle(
                  fontSize: 11,
                  color: _navy,
                  height: 1.5,
                ),
              ),
            ),
          ],

          if (isAnswerTab && correctAnswers.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 5),
              child: Text(
                'Chưa có đáp án đúng được cập nhật.',
                style: TextStyle(
                  color: _grey,
                  fontSize: 10,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnswer(AnswerDetail answer, bool showCorrect) {
    final isCorrect = answer.isCorrect == 1;

    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showCorrect && isCorrect)
            const Padding(
              padding: EdgeInsets.only(right: 5),
              child: Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 14,
              ),
            ),
          if (!showCorrect || !isCorrect)
            const SizedBox(width: 19),
          Expanded(
            child: Text(
              '${answer.answerLetter}. ${answer.answerContent}',
              style: TextStyle(
                fontSize: 11,
                height: 1.4,
                color: showCorrect && isCorrect
                    ? Colors.green.shade800
                    : Colors.black,
                fontWeight: showCorrect && isCorrect
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getSubjectName(String? subjectId) {
    switch (subjectId) {
      case 'SUB_MATH':
        return 'Toán';
      case 'SUB_LITERATURE':
        return 'Ngữ văn';
      case 'SUB_ENGLISH':
        return 'Tiếng Anh';
      case 'SUB_PHYSICS':
        return 'Vật lí';
      case 'SUB_CHEMISTRY':
        return 'Hóa học';
      case 'SUB_BIOLOGY':
        return 'Sinh học';
      case 'SUB_HISTORY':
        return 'Lịch sử';
      case 'SUB_GEOGRAPHY':
        return 'Địa lí';
      default:
        return 'Chưa xác định';
    }
  }
}

class _InfoText extends StatelessWidget {
  const _InfoText(
    this.text, {
    this.bold = false,
    this.center = false,
  });

  final String text;
  final bool bold;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: TextStyle(
        color: Colors.black,
        fontSize: 11,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}
