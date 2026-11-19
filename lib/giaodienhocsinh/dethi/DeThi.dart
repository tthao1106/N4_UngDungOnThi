
import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/widgets/StudentBottomNav.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class DeThi extends StatefulWidget {
  const DeThi({super.key});

  @override
  State<DeThi> createState() => _DeThiState();
}

class _DeThiState extends State<DeThi> {
  static const Color pink = Color(0xFFEF5DA8);
  static Color get dark =>
      StudentTheme.textColor(const Color(0xFF17233C));
  static Color get grey =>
      StudentTheme.mutedTextColor(const Color(0xFF777777));

  String selectedSubject = 'Tất cả';

  List<Map<String, dynamic>> exams = [];
  bool isLoading = true;
  String? errorMessage;
  String? openingExamId;

  @override
  void initState() {
    super.initState();
    loadExams();
  }

  Future<void> loadExams() async {
    if (mounted) {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
    }

    try {
      final response = await ApiService.get('/api/exams');

      final List<dynamic> data;
      if (response is List) {
        data = response;
      } else if (response is Map && response['data'] is List) {
        data = response['data'] as List;
      } else if (response is Map && response['exams'] is List) {
        data = response['exams'] as List;
      } else {
        throw Exception('Dữ liệu danh sách đề thi không hợp lệ.');
      }

      final parsed = data
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();

      if (!mounted) return;

      setState(() {
        exams = parsed;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  String _subjectName(Map<String, dynamic> exam) {
    return (exam['subjectName'] ??
            exam['SubjectName'] ??
            'Chưa phân loại')
        .toString();
  }

  String _examName(Map<String, dynamic> exam) {
    return (exam['examName'] ?? exam['ExamName'] ?? 'Đề thi')
        .toString();
  }

  int _number(Map<String, dynamic> exam, String key) {
    return int.tryParse(
          (exam[key] ?? exam[key[0].toUpperCase() + key.substring(1)])
              .toString(),
        ) ??
        0;
  }

  List<String> get subjects {
    final values = exams.map(_subjectName).toSet().toList();
    values.sort();
    return ['Tất cả', ...values];
  }

  Future<void> openExam(Map<String, dynamic> exam) async {
    final examId = (exam['examId'] ?? exam['ExamId'] ?? '').toString();

    if (examId.isEmpty || openingExamId != null) return;

    setState(() {
      openingExamId = examId;
    });

    try {
      // Tạo lượt thi đúng một lần khi học sinh bấm Làm đề.
      final startResponse = await ApiService.post(
        '/api/exams/$examId/start',
        {},
      );

      if (startResponse is! Map) {
        throw Exception('API không trả về thông tin lượt thi.');
      }

      final startData = Map<String, dynamic>.from(startResponse);
      final attemptId =
          (startData['attemptId'] ?? startData['AttemptId'] ?? '')
              .toString();

      if (attemptId.isEmpty) {
        throw Exception('Không nhận được mã lượt thi từ máy chủ.');
      }

      // Tải chi tiết đề sau khi tạo lượt thi thành công.
      final detailResponse =
          await ApiService.get('/api/exams/$examId');

      if (detailResponse is! Map) {
        throw Exception('Dữ liệu chi tiết đề thi không hợp lệ.');
      }

      final detail = Map<String, dynamic>.from(detailResponse);

      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LamBaiThi(
            examId: examId,
            attemptId: attemptId,
            examDetail: detail,
          ),
        ),
      );

      if (mounted) {
        loadExams();
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Không thể mở đề thi: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          openingExamId = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredExams = selectedSubject == 'Tất cả'
        ? exams
        : exams.where((exam) {
            return _subjectName(exam) == selectedSubject;
          }).toList();

    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: const Color(0xFFFFFBFD),
      ),
      bottomNavigationBar: const StudentBottomNav(
        selected: StudentSection.exams,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: RefreshIndicator(
                color: pink,
                onRefresh: loadExams,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  children: [
                    _banner(),
                    const SizedBox(height: 24),
                    Text(
                      'Danh sách đề thi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (!isLoading && exams.isNotEmpty)
                      _subjectFilters(),
                    const SizedBox(height: 18),
                    if (isLoading)
                      Padding(
                        padding: EdgeInsets.all(35),
                        child: Center(
                          child: CircularProgressIndicator(color: pink),
                        ),
                      )
                    else if (errorMessage != null)
                      _errorView()
                    else if (filteredExams.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(30),
                        child: Center(
                          child: Text(
                            'Chưa có đề thi cho môn học này',
                            style: TextStyle(color: grey),
                          ),
                        ),
                      )
                    else
                      ...filteredExams.map(_examCard),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorView() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(Icons.cloud_off, size: 42, color: grey),
          const SizedBox(height: 10),
          Text(
            errorMessage ?? 'Không tải được danh sách đề thi.',
            textAlign: TextAlign.center,
            style: TextStyle(color: grey),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: loadExams,
            style: ElevatedButton.styleFrom(
              backgroundColor: pink,
              foregroundColor: Colors.white,
            ),
            child: const Text('Thử lại'),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: StudentTheme.surface(context),
        border: Border(
          bottom: BorderSide(
            color: StudentTheme.border(
              context,
              light: const Color(0xFFF1E9EF),
            ),
          ),
        ),
      ),
      child: Text(
        'Đề thi',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: dark,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _banner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFDCEB),
            Color(0xFFF5E8FF),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Luyện đề mỗi ngày',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: dark,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Ôn tập kiến thức, rèn luyện kỹ năng '
                  'và chuẩn bị tốt cho kỳ thi.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: dark,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.menu_book_rounded, size: 65, color: pink),
        ],
      ),
    );
  }

  Widget _subjectFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: subjects.map((subject) {
          final selected = selectedSubject == subject;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(subject),
              selected: selected,
              selectedColor: const Color(0xFFFFDCEB),
              backgroundColor: StudentTheme.surface(context),
                      side: BorderSide(
                color: selected ? pink : const Color(0xFFE7E7E7),
              ),
              labelStyle: TextStyle(
                color: selected ? pink : grey,
                fontWeight:
                    selected ? FontWeight.bold : FontWeight.normal,
              ),
              onSelected: (_) {
                setState(() {
                  selectedSubject = subject;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _examCard(Map<String, dynamic> exam) {
    final subject = _subjectName(exam);
    final duration = _number(exam, 'duration');
    final total = _number(exam, 'totalQuestions');
    final examId = (exam['examId'] ?? exam['ExamId'] ?? '').toString();
    final isOpening = openingExamId == examId;

    final level = (exam['examType'] ?? exam['ExamType'] ?? 'Đề thi')
        .toString();

    final Color levelColor = const Color(0xFFFFAA47);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: StudentTheme.surface(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: StudentTheme.border(context, light: const Color(0xFFE8E8E8)),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2EEFF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.description_outlined,
                  size: 30,
                  color: Color(0xFF4274D8),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _examName(exam),
                      style: TextStyle(
                        color: dark,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$subject • $total câu • $duration phút',
                      style: TextStyle(color: grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: levelColor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  level,
                  style: TextStyle(
                    color: levelColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: isOpening ? null : () => openExam(exam),
                style: ElevatedButton.styleFrom(
                  backgroundColor: pink,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: pink.withValues(alpha: 0.5),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
                child: isOpening
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Làm đề',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
