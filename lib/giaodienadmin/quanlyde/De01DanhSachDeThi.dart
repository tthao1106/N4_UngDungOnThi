import 'package:flutter/material.dart';

import 'package:ungdungonthi/giaodienadmin/quanlyde/De04TaoDeBuoc1ThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De19XemDeToan%20.dart';

import 'package:ungdungonthi/services/admin_exam_service.dart';
import 'package:ungdungonthi/models/admin/admin_exam.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);

const _filters = ['Tất cả', 'Đề thi', 'Đề ôn', 'Bản nháp'];

class De01DanhSachDeThi extends StatefulWidget {
  const De01DanhSachDeThi({super.key});

  @override
  State<De01DanhSachDeThi> createState() => _De01DanhSachDeThiState();
}

class _De01DanhSachDeThiState extends State<De01DanhSachDeThi> {
  final AdminExamService _examService = AdminExamService();

  final TextEditingController _searchController = TextEditingController();

  List<AdminExam> _adminExams = [];

  bool _isLoading = true;
  String? _errorMessage;

  String _query = '';
  String _selectedFilter = 'Tất cả';

  // Ánh xạ mã môn học thành tên môn học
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
        return subjectId ?? 'Chưa xác định';
    }
  }

  // Ánh xạ loại đề
  String _getExamType(String? examType) {
    switch (examType?.toUpperCase()) {
      case 'DATASET':
      case 'EXAM':
        return 'Đề thi';

      case 'PRACTICE':
      case 'REVIEW':
        return 'Đề ôn';

      default:
        return examType ?? 'Khác';
    }
  }

  // Ánh xạ trạng thái
  String _getExamStatus(int status) {
    if (status == 1) {
      return 'Đã xuất bản';
    }

    return 'Bản nháp';
  }

  // Màu sắc theo môn học
  Color _getSubjectBackground(String? subjectId) {
    switch (subjectId) {
      case 'SUB_MATH':
        return const Color(0xFFF8D7D3);

      case 'SUB_LITERATURE':
        return const Color(0xFFD4E8D1);

      case 'SUB_PHYSICS':
        return const Color(0xFFF1DDF2);

      case 'SUB_ENGLISH':
        return const Color(0xFFFDE8CF);

      default:
        return const Color(0xFFEAF0FA);
    }
  }

  Color _getSubjectForeground(String? subjectId) {
    switch (subjectId) {
      case 'SUB_MATH':
        return const Color(0xFFB42318);

      case 'SUB_LITERATURE':
        return _green;

      case 'SUB_PHYSICS':
        return const Color(0xFF86198F);

      case 'SUB_ENGLISH':
        return const Color(0xFFB45309);

      default:
        return _blue;
    }
  }

  // Định dạng ngày tháng
  String _formatDate(DateTime? date) {
    if (date == null) return 'Chưa có ngày tạo';

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    return '$day/$month/$year';
  }

  // Lọc danh sách đề thi
  List<AdminExam> get _visibleExams {
    final query = _query.trim().toLowerCase();

    return _adminExams.where((exam) {
      final subject = _getSubjectName(exam.subjectId);
      final type = _getExamType(exam.examType);
      final status = _getExamStatus(exam.status);

      final matchesFilter =
          _selectedFilter == 'Tất cả' ||
          type == _selectedFilter ||
          status == _selectedFilter;

      final matchesQuery =
          query.isEmpty ||
          exam.examName.toLowerCase().contains(query) ||
          subject.toLowerCase().contains(query) ||
          exam.examId.toLowerCase().contains(query);

      return matchesFilter && matchesQuery;
    }).toList();
  }

  // Gọi API lấy danh sách đề thi
  Future<void> _loadExams() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final exams = await _examService.getAllExams();

      if (!mounted) return;

      setState(() {
        _adminExams = exams;
        _isLoading = false;
      });

      debugPrint('Số đề thi: ${exams.length}');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });

      debugPrint('Lỗi tải đề thi: $e');
    }
  }

  Future<void> _confirmDelete(AdminExam exam) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Xóa đề thi?'),
        content: Text('Bạn có chắc muốn xóa "${exam.examName}" không?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await _examService.deleteExam(exam.examId);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đã xóa đề thi thành công')));

      await _loadExams();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Lỗi xóa đề thi: $e')));
    }
  }

  @override
  void initState() {
    super.initState();
    _loadExams();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final exams = _visibleExams;

    return Scaffold(
      backgroundColor: _background,

      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _navy,
        elevation: 0,
        titleSpacing: 0,

        leading: IconButton(
          key: const ValueKey('admin-exam-back'),
          tooltip: 'Quay lại',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),

        title: const Text(
          'Quản lý đề thi',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        // actions: [
        //   IconButton(
        //     tooltip: 'Bộ lọc nâng cao',
        //     icon: const Icon(Icons.tune),
        //     onPressed: () =>
        //         _openPage(const De02BoLocDeThi()),
        //   ),
        //   const SizedBox(width: 8),
        // ],
      ),

      body: Column(
        children: [
          // Phần tìm kiếm và bộ lọc
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tổng số đề thi: ${_adminExams.length}',
                  style: const TextStyle(
                    color: _blue,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 14),

                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() => _query = value);
                  },
                  textInputAction: TextInputAction.search,

                  decoration: InputDecoration(
                    hintText: 'Tìm theo tên đề hoặc môn học',
                    prefixIcon: const Icon(Icons.search, color: _grey),

                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Xóa tìm kiếm',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),

                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 13),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final selected = _selectedFilter == filter;

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: selected,

                          onSelected: (_) {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },

                          showCheckmark: false,
                          selectedColor: _blue,
                          backgroundColor: Colors.white,

                          side: BorderSide(
                            color: selected ? _blue : const Color(0xFFD5DCE5),
                          ),

                          labelStyle: TextStyle(
                            color: selected ? Colors.white : _navy,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),

                          padding: const EdgeInsets.symmetric(horizontal: 5),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // Phần hiển thị danh sách
          Expanded(child: _buildExamContent(exams)),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openPage(const De04TaoDeBuoc1ThongTin()),
        backgroundColor: _blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tạo đề'),
      ),
    );
  }

  // Xử lý loading, error và danh sách đề
  Widget _buildExamContent(List<AdminExam> exams) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: _blue));
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 45,
                color: Colors.redAccent,
              ),

              const SizedBox(height: 12),

              const Text(
                'Không thể tải danh sách đề thi',
                style: TextStyle(
                  color: _navy,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                _errorMessage!,
                style: const TextStyle(color: _grey, fontSize: 12),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: _loadExams,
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

    if (exams.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _loadExams,
      color: _blue,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 2, 20, 20),

        itemCount: exams.length,

        separatorBuilder: (_, _) => const SizedBox(height: 10),

        itemBuilder: (context, index) {
          return _ExamCard(
            exam: exams[index],
            subject: _getSubjectName(exams[index].subjectId),
            type: _getExamType(exams[index].examType),
            status: _getExamStatus(exams[index].status),
            date: _formatDate(exams[index].createdDate),
            subjectBackground: _getSubjectBackground(exams[index].subjectId),
            subjectForeground: _getSubjectForeground(exams[index].subjectId),
            onDelete: () => _confirmDelete(exams[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => De19XemDeToan(exam: exams[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Giao diện khi không có đề thi
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 42, color: _grey),

            const SizedBox(height: 12),

            Text(
              _adminExams.isEmpty
                  ? 'Chưa có đề thi nào'
                  : 'Không tìm thấy đề thi',

              style: const TextStyle(
                color: _navy,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),

              textAlign: TextAlign.center,
            ),

            if (_query.isNotEmpty) ...[
              const SizedBox(height: 4),

              const Text(
                'Thử tên đề hoặc môn học khác.',
                style: TextStyle(color: _grey),
              ),
            ],

            const SizedBox(height: 12),

            TextButton.icon(
              onPressed: _loadExams,
              icon: const Icon(Icons.refresh),
              label: const Text('Tải lại'),
            ),
          ],
        ),
      ),
    );
  }
}

// Thẻ hiển thị đề thi
class _ExamCard extends StatelessWidget {
  const _ExamCard({
    required this.exam,
    required this.subject,
    required this.type,
    required this.status,
    required this.date,
    required this.subjectBackground,
    required this.subjectForeground,
    required this.onDelete,
    required this.onTap,
  });

  final AdminExam exam;
  final String subject;
  final String type;
  final String status;
  final String date;
  final Color subjectBackground;
  final Color subjectForeground;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDraft = status == 'Bản nháp';

    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE9E7E2)),
      ),

      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 7,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _Tag(
                    label: subject,
                    background: subjectBackground,
                    foreground: subjectForeground,
                  ),

                  _Tag(
                    label: type,
                    background: const Color(0xFFEAF0FA),
                    foreground: _blue,
                  ),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 8,
                        color: isDraft ? _grey : _green,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        status,
                        style: TextStyle(
                          color: isDraft ? _grey : _green,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 11),

              Text(
                exam.examName,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 7),

              Text(
                '${exam.totalQuestion} câu · '
                '${exam.duration} phút',

                style: const TextStyle(color: _navy, fontSize: 12),
              ),

              if (exam.description != null && exam.description!.isNotEmpty) ...[
                const SizedBox(height: 5),

                Text(
                  exam.description!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: _grey, fontSize: 11),
                ),
              ],

              const SizedBox(height: 10),

              Row(
                children: [
                  const Icon(Icons.schedule, size: 14, color: _grey),

                  const SizedBox(width: 5),

                  Text(
                    'Cập nhật $date',
                    style: const TextStyle(color: _grey, fontSize: 11),
                  ),

                  const Spacer(),

                  PopupMenuButton<String>(
                    tooltip: 'Tùy chọn đề thi',
                    onSelected: (value) {
                      if (value == 'delete') {
                        onDelete();
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem<String>(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline, color: Colors.red),
                            SizedBox(width: 10),
                            Text(
                              'Xóa đề thi',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                    child: Icon(
                      Icons.more_horiz,
                      size: 20,
                      color: Colors.blueGrey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Tag môn học và loại đề
class _Tag extends StatelessWidget {
  const _Tag({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),

        child: Text(
          label,
          style: TextStyle(
            color: foreground,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
