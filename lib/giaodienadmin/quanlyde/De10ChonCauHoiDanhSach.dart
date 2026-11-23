
import 'package:flutter/material.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';
import 'package:ungdungonthi/models/admin/question_model.dart';
import 'package:ungdungonthi/services/admin_question_service.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);

// Ảnh dùng chung: bổ sung đường dẫn asset sau
Widget _img(double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset(
          'assets/images/placeholder.png',
          fit: BoxFit.fill,
          errorBuilder: (_, __, ___) => Icon(
            Icons.image_outlined,
            size: size,
            color: _grey,
          ),
        ),
      ),
    );

class De10ChonCauHoiDanhSach extends StatefulWidget {
  final int partNumber;
  final int requiredCount;
  final String? subjectId; 
  final String? topicId;
  final String? questionType;


  const De10ChonCauHoiDanhSach({
    super.key,
    required this.partNumber,
    required this.requiredCount,
    this.subjectId,
    this.topicId,
    this.questionType
  });

  @override
  De10ChonCauHoiDanhSachState createState() =>
      De10ChonCauHoiDanhSachState();
}

class De10ChonCauHoiDanhSachState
    extends State<De10ChonCauHoiDanhSach> {
  // Danh sách câu hỏi lấy từ API
  List<QuestionModel> _questions = [];
  List<QuestionModel> _filteredQuestions = [];

  // Trạng thái tải dữ liệu
  bool _isLoading = true;
  String? _errorMessage;

  // Câu hỏi được chọn
  final Set<String> _selectedQuestionIds = {};

  // Bộ lọc
  String _selectedLevel = 'Tất cả';
  String _searchText = '';

  final List<String> _levels = [
    'Tất cả',
    'Nhận biết',
    'Thông hiểu',
    'Vận dụng',
    'Vận dụng cao',
  ];

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  // Tên phần câu hỏi
  String get _partName {
  if (widget.questionType != null) {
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
      return 'Câu hỏi';
  }
}

  // Lấy danh sách câu hỏi từ API
 Future<void> _loadQuestions() async {
  setState(() {
    _isLoading = true;
    _errorMessage = null;
  });

  try {
    final result = await AdminQuestionService.getQuestions(
      subjectId: widget.subjectId,
      topicId: widget.topicId,

      // Đề Văn lọc bằng QuestionType.
      // Đề Toán lọc bằng PartNumber.
      partNumber: widget.questionType == null
          ? widget.partNumber
          : null,

      questionType: widget.questionType,
    );

    if (!mounted) return;

    setState(() {
      _questions = result;
      _isLoading = false;
      _applyFilters();
    });
  } catch (e) {
    if (!mounted) return;

    setState(() {
      _errorMessage = e.toString();
      _isLoading = false;
    });
  }
}

  // Tìm kiếm và lọc câu hỏi
  void _applyFilters() {
    final keyword = _searchText.trim().toLowerCase();

    _filteredQuestions = _questions.where((question) {
      final matchesLevel = _selectedLevel == 'Tất cả' ||
          question.difficulty == _selectedLevel;

      final matchesSearch = keyword.isEmpty ||
          question.questionContent.toLowerCase().contains(keyword) ||
          question.questionId.toLowerCase().contains(keyword);

      return matchesLevel && matchesSearch;
    }).toList();
  }

  void _filterQuestions() {
    setState(() {
      _applyFilters();
    });
  }

  // Chọn hoặc bỏ chọn câu hỏi
  void _toggleQuestion(QuestionModel question) {
  setState(() {
    if (_selectedQuestionIds.contains(question.questionId)) {
      _selectedQuestionIds.remove(question.questionId);
    } else {
      if (_selectedQuestionIds.length >= widget.requiredCount) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Phần này chỉ được chọn tối đa ${widget.requiredCount} câu!',
            ),
          ),
        );
        return;
      }

      _selectedQuestionIds.add(question.questionId);
    }
  });
}

  // Trả danh sách câu hỏi về màn hình trước
  void _confirmSelection() {
    if (_selectedQuestionIds.length != widget.requiredCount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Bạn cần chọn đủ ${widget.requiredCount} câu hỏi!',
          ),
        ),
      );
      return;
    }

    final selectedQuestions = _questions
        .where((q) => _selectedQuestionIds.contains(q.questionId))
        .toList();

    final result = selectedQuestions.asMap().entries.map((entry) {
      return ExamDraftQuestion(
        questionId: entry.value.questionId,
        partNumber: widget.partNumber,
        questionOrder: entry.key + 1,
      );
    }).toList();

    Navigator.pop(context, result);
  }

  // Widget dùng chung
  Widget _tag(String text, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: fg,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

  // Màu mức độ
  Color _difficultyColor(String? difficulty) {
    switch (difficulty) {
      case 'Nhận biết':
        return const Color(0xFF168763);
      case 'Thông hiểu':
        return const Color(0xFF2563EB);
      case 'Vận dụng':
        return const Color(0xFFB45309);
      case 'Vận dụng cao':
        return const Color(0xFF9333A6);
      default:
        return _grey;
    }
  }

  // Tên loại câu hỏi
  String _questionTypeName(String? type) {
    switch (type) {
      case 'MULTIPLE_CHOICE':
        return 'Nhiều lựa chọn';
      case 'TRUE_FALSE':
        return 'Đúng sai';
      case 'SHORT_ANSWER':
        return 'Trả lời ngắn';
      case 'LITERATURE_READING':
        return 'Đọc hiểu';
      case 'LITERATURE_WRITING':
        return 'Viết';
      default:
        return 'Câu hỏi';
    }
  }

  // Nút lọc mức độ
  Widget _buildLevelChip(
    String label, {
    required bool isFirst,
    required bool isLast,
  }) {
    final selected = _selectedLevel == label;

    final chip = InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        setState(() {
          _selectedLevel = label;
          _applyFilters();
        });
      },
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          vertical: 7,
          horizontal: isFirst ? 14 : 4,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? _blue : const Color(0xFF174D94),
          ),
          borderRadius: BorderRadius.circular(14),
          color: selected ? _blue : Colors.white,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              color: selected ? Colors.white : _navy,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );

    if (isFirst) {
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: chip,
      );
    }

    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(right: isLast ? 0 : 8),
        child: chip,
      ),
    );
  }

  // Thẻ câu hỏi
  Widget _buildQuestionCard(QuestionModel q) {
    final selected = _selectedQuestionIds.contains(q.questionId);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: _blue,  
          width: selected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(10),
        color: selected ? const Color(0xFFE8EFFB) : Colors.white,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => _toggleQuestion(q),
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: Checkbox(
                    value: selected,
                    onChanged: (_) => _toggleQuestion(q),
                    activeColor: _blue,
                    materialTapTargetSize:
                        MaterialTapTargetSize.shrinkWrap,
                    side: const BorderSide(
                      color: Color(0xFF9AA6BD),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                _tag(
                                  _questionTypeName(q.questionType),
                                  const Color(0xFFD4E8D1),
                                  const Color(0xFF168763),
                                ),
                                if (q.difficulty != null)
                                  _tag(
                                    q.difficulty!,
                                    const Color(0xFFFDE8CF),
                                    _difficultyColor(q.difficulty),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            q.questionId,
                            style: const TextStyle(
                              color: _grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        q.questionContent,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                        ),
                      ),
                      if (q.topicName != null &&
                          q.topicName!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Chuyên đề: ${q.topicName}',
                          style: const TextStyle(
                            color: _grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      if (!q.isUsed)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _img(14),
                            const SizedBox(width: 4),
                            const Text(
                              'Xem nhanh',
                              style: TextStyle(
                                color: _blue,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        )
                      else
                        Align(
                          alignment: Alignment.centerLeft,
                          child: _tag(
                            'Đã được sử dụng',
                            const Color(0xFFFDE8CF),
                            const Color(0xFFB45309),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Nội dung danh sách theo trạng thái
  Widget _buildQuestionList() {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.all(35),
        child: Center(
          child: CircularProgressIndicator(color: _blue),
        ),
      );
    }

    if (_errorMessage != null) {
      return Padding(
        padding: const EdgeInsets.all(25),
        child: Center(
          child: Column(
            children: [
              const Icon(
                Icons.error_outline,
                size: 38,
                color: Colors.red,
              ),
              const SizedBox(height: 10),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: _grey),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: _loadQuestions,
                child: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredQuestions.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(30),
        child: Center(
          child: Text(
            'Không tìm thấy câu hỏi phù hợp',
            style: TextStyle(color: _grey),
          ),
        ),
      );
    }

    return Column(
      children: _filteredQuestions.map(_buildQuestionCard).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(
                  top: 36,
                  bottom: 16,
                ),
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 27,
                      right: 20,
                    ),
                    child: Row(
                      children: [
                        InkWell(
                          key: const ValueKey('admin-exam-back'),
                          onTap: () => Navigator.maybePop(context),
                          child: _img(35),
                        ),
                        const SizedBox(width: 18),
                        const Expanded(
                          child: Text(
                            'Chọn câu hỏi',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: _navy,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Thông tin phần
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      27,
                      17,
                      27,
                      0,
                    ),
                    child: Text(
                      '${_partName} · ${_questions.length} câu hỏi',
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      18,
                      20,
                      0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tìm kiếm
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.search,
                                color: _grey,
                                size: 22,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  onChanged: (value) {
                                    _searchText = value;
                                    _filterQuestions();
                                  },
                                  decoration: const InputDecoration(
                                    hintText: 'Tìm kiếm câu hỏi...',
                                    isDense: true,
                                    contentPadding:
                                        EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Bộ lọc mức độ
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              for (var i = 0; i < _levels.length; i++)
                                _buildLevelChip(
                                  _levels[i],
                                  isFirst: i == 0,
                                  isLast: i == _levels.length - 1,
                                ),
                            ],
                          ),
                        ),

                        // Danh sách câu hỏi
                        _buildQuestionList(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Thanh dưới
            Container(
              width: double.infinity,
              color: _background,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    12,
                    20,
                    16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Đã chọn ${_selectedQuestionIds.length} câu',
                              style: const TextStyle(
                                color: _navy,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Còn ${widget.requiredCount - _selectedQuestionIds.length} vị trí',
                              style: const TextStyle(
                                color: _grey,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Material(
                          color: _selectedQuestionIds.length ==
                                  widget.requiredCount
                              ? const Color(0xD10B7024)
                              : const Color(0xFF9CA3AF),
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: _isLoading ||
                                    _selectedQuestionIds.length !=
                                        widget.requiredCount
                                ? null
                                : _confirmSelection,
                            child: Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              child: const FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'Thêm vào đề',
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
