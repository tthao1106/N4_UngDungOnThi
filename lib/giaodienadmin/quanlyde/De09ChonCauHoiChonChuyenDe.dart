import 'package:flutter/material.dart';

import 'package:ungdungonthi/giaodienadmin/quanlyde/De10ChonCauHoiDanhSach.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';
import 'package:ungdungonthi/models/admin/topic_model.dart';
import 'package:ungdungonthi/services/admin_topic_service.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);

class De09ChonCauHoiChonChuyenDe extends StatefulWidget {
  final ExamDraft draft;
  final int partNumber;

  const De09ChonCauHoiChonChuyenDe({
    super.key,
    required this.draft,
    required this.partNumber,
  });

  @override
  State<De09ChonCauHoiChonChuyenDe> createState() =>
      De09ChonCauHoiChonChuyenDeState();
}

class De09ChonCauHoiChonChuyenDeState
    extends State<De09ChonCauHoiChonChuyenDe> {
  // Danh sách câu hỏi đã chọn
  final List<ExamDraftQuestion> _selectedQuestions = [];

  // Dữ liệu chuyên đề từ API
  late Future<List<TopicModel>> _topicsFuture;

  // Nội dung tìm kiếm
  String textField1 = '';
  String textField2 = '';

  @override
  void initState() {
    super.initState();

    // Khôi phục các câu hỏi đã chọn trong bản nháp
    _selectedQuestions.addAll(
      widget.draft.questions.where((q) => q.partNumber == widget.partNumber),
    );

    _loadTopics();
  }

  // ==============================
  // TẢI DANH SÁCH CHUYÊN ĐỀ
  // ==============================

  void _loadTopics() {
    final subjectId = widget.draft.subjectId;

    if (subjectId == null || subjectId.isEmpty) {
      _topicsFuture = Future.error(
        Exception('Không xác định được môn học của đề thi'),
      );
      return;
    }

    _topicsFuture = AdminTopicService.getTopics(subjectId: subjectId);
  }

  void _retryLoadTopics() {
    setState(() {
      _loadTopics();
    });
  }

  // ==============================
  // MỞ DANH SÁCH CÂU HỎI
  // ==============================

  int get _requiredCount {
    if (widget.draft.isLiterature) {
      return 1;
    }

    switch (widget.partNumber) {
      case 1:
        return widget.draft.multipleChoiceCount;
      case 2:
        return widget.draft.trueFalseCount;
      case 3:
        return widget.draft.shortAnswerCount;
      default:
        return 0;
    }
  }

  String? get _questionType {
    if (!widget.draft.isLiterature) return null;

    switch (widget.partNumber) {
      case 1:
        return 'LITERATURE_READING';
      case 2:
      case 3:
        return 'LITERATURE_WRITING';
      default:
        return null;
    }
  }

  Future<void> _openQuestionList(TopicModel topic) async {
    final result = await Navigator.push<List<ExamDraftQuestion>>(
      context,
      MaterialPageRoute(
        builder: (_) => De10ChonCauHoiDanhSach(
          partNumber: widget.partNumber,
          requiredCount: _requiredCount,
          subjectId: widget.draft.subjectId,
          topicId: topic.topicId,
          questionType: _questionType,
        ),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      if (widget.draft.isLiterature) {
        // Ngữ văn: mỗi phần chỉ có đúng 1 câu.
        _selectedQuestions
          ..clear()
          ..addAll(result);
      } else {
        // Toán: giữ nguyên cơ chế chọn nhiều câu.
        for (final question in result) {
          final exists = _selectedQuestions.any(
            (q) => q.questionId == question.questionId,
          );

          if (!exists) {
            _selectedQuestions.add(
              ExamDraftQuestion(
                questionId: question.questionId,
                partNumber: widget.partNumber,
                questionOrder: _selectedQuestions.length + 1,
              ),
            );
          }
        }
      }

      for (int i = 0; i < _selectedQuestions.length; i++) {
        _selectedQuestions[i].questionOrder = i + 1;
      }

      widget.draft.questions.removeWhere(
        (q) => q.partNumber == widget.partNumber,
      );

      widget.draft.questions.addAll(_selectedQuestions);
    });
  }

  // ==============================
  // TÊN PHẦN THI
  // ==============================

  String get _partTitle {
    if (widget.draft.isLiterature) {
      switch (widget.partNumber) {
        case 1:
          return 'Phần I – Đọc hiểu';
        case 2:
          return 'Câu 1 – Nghị luận xã hội';
        case 3:
          return 'Câu 2 – Nghị luận văn học';
      }
    }

    switch (widget.partNumber) {
      case 1:
        return 'Phần I – Nhiều lựa chọn';
      case 2:
        return 'Phần II – Đúng sai';
      case 3:
        return 'Phần III – Trả lời ngắn';
      default:
        return 'Phần thi';
    }
  }

  // ==============================
  // GIAO DIỆN MỘT CHUYÊN ĐỀ
  // ==============================

  Widget _buildTopicCard(TopicModel topic) {
    return InkWell(
      onTap: () => _openQuestionList(topic),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF174D94), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        margin: const EdgeInsets.only(bottom: 10),
        width: double.infinity,
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EFFB),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.menu_book_outlined,
                color: _blue,
                size: 22,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                topic.topicName,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Text(
              '${topic.questionCount} câu',
              style: const TextStyle(color: _grey, fontSize: 12),
            ),

            const SizedBox(width: 8),

            const Icon(Icons.chevron_right, color: _blue),
          ],
        ),
      ),
    );
  }

  // ==============================
  // DANH SÁCH CHUYÊN ĐỀ TỪ API
  // ==============================

  Widget _buildTopicList() {
    return FutureBuilder<List<TopicModel>>(
      future: _topicsFuture,
      builder: (context, snapshot) {
        // Đang tải
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(35),
            child: Center(child: CircularProgressIndicator(color: _blue)),
          );
        }

        // Có lỗi
        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(25),
            child: Center(
              child: Column(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 40),

                  const SizedBox(height: 10),

                  const Text(
                    'Không thể tải danh sách chuyên đề',
                    style: TextStyle(color: _navy, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: _grey, fontSize: 12),
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton.icon(
                    onPressed: _retryLoadTopics,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Thử lại'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final topics = snapshot.data ?? [];

        // Lọc theo tên chuyên đề
        final filteredTopics = topics.where((topic) {
          return topic.topicName.toLowerCase().contains(
            textField2.trim().toLowerCase(),
          );
        }).toList();

        // Không có chuyên đề
        if (filteredTopics.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(25),
            child: Center(
              child: Text(
                'Không tìm thấy chuyên đề nào',
                style: TextStyle(color: _grey, fontSize: 14),
              ),
            ),
          );
        }

        return Column(children: filteredTopics.map(_buildTopicCard).toList());
      },
    );
  }

  // ==============================
  // BUILD
  // ==============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Container(
                      width: double.infinity,
                      color: _background,
                      padding: const EdgeInsets.only(top: 30, bottom: 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nút quay lại và tiêu đề
                          Row(
                            children: [
                              InkWell(
                                onTap: () => Navigator.maybePop(context),
                                child: Container(
                                  margin: const EdgeInsets.only(
                                    left: 27,
                                    right: 18,
                                  ),
                                  width: 35,
                                  height: 35,
                                  child: const Icon(
                                    Icons.arrow_back,
                                    color: _navy,
                                    size: 25,
                                  ),
                                ),
                              ),

                              const Expanded(
                                child: Text(
                                  'Chọn từ ngân hàng',
                                  style: TextStyle(
                                    color: _navy,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Thông tin phần thi
                          Padding(
                            padding: const EdgeInsets.only(top: 22, left: 27),
                            child: Text(
                              '$_partTitle · ${widget.draft.subjectName}',
                              style: const TextStyle(
                                color: _blue,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          // Thông báo loại câu hỏi
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 18,
                              left: 20,
                              right: 20,
                            ),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(11),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(0xFFE8EFFB),
                              ),
                              child: TextField(
                                style: const TextStyle(
                                  color: _blue,
                                  fontSize: 12,
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    textField1 = value;
                                  });
                                },
                                decoration: const InputDecoration(
                                  hintText:
                                      'Chỉ hiển thị câu hỏi thuộc phần thi đã chọn.',
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),

                          // Tìm kiếm chuyên đề
                          Container(
                            margin: const EdgeInsets.only(
                              top: 10,
                              left: 20,
                              right: 20,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black, width: 1),
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(left: 15, right: 10),
                                  child: Icon(
                                    Icons.search,
                                    size: 22,
                                    color: _grey,
                                  ),
                                ),

                                Expanded(
                                  child: TextField(
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        textField2 = value;
                                      });
                                    },
                                    decoration: const InputDecoration(
                                      hintText: 'Tìm kiếm chuyên đề...',
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),

                                if (textField2.isNotEmpty)
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        textField2 = '';
                                      });
                                    },
                                    icon: const Icon(Icons.close, size: 18),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // DANH SÁCH CHUYÊN ĐỀ
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
                      child: _buildTopicList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          color: _background,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Đã chọn ${_selectedQuestions.length} câu',
                  style: const TextStyle(
                    color: _navy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  if (_selectedQuestions.length != _requiredCount) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Vui lòng chọn đủ $_requiredCount câu hỏi.',
                        ),
                      ),
                    );
                    return;
                  }

                  Navigator.pop(context, _selectedQuestions);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 13,
                  ),
                ),
                child: const Text('Hoàn tất'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
