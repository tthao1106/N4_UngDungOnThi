import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/AdminQuestionDetailPage.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi10ChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi17NguVanChonLoaiCauHoi.dart';

class CauHoi06DanhSachCauHoi extends StatefulWidget {
  const CauHoi06DanhSachCauHoi({super.key});

  @override
  State<CauHoi06DanhSachCauHoi> createState() => _CauHoi06DanhSachCauHoiState();
}

class _CauHoi06DanhSachCauHoiState extends State<CauHoi06DanhSachCauHoi> {
  late Future<List<AdminQuestion>> _questions;
  final _searchController = TextEditingController();
  String _query = '';
  String _difficulty = 'Tất cả';
  String _questionType = 'Tất cả';
  AdminTopic? get _topic => AdminContentDraft.topic;
  String get _subjectName =>
      AdminContentDraft.subject?.name ?? _topic?.subjectName ?? '';
  bool get _isLiterature =>
      _subjectName.toLowerCase().contains('ngữ văn') ||
      _subjectName.toLowerCase() == 'văn';

  List<String> get _questionTypes => _isLiterature
      ? const ['Đọc hiểu', 'Viết', 'Chưa phân loại']
      : const ['Nhiều lựa chọn', 'Đúng sai', 'Trả lời ngắn', 'Chưa phân loại'];

  static const _difficulties = [
    'Nhận biết',
    'Thông hiểu',
    'Vận dụng',
    'Vận dụng cao',
  ];

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload({String? preferredQuestionId}) {
    _questions = AdminContentRepository.questions(
      topicId: _topic?.id,
      subjectId: _topic == null ? AdminContentDraft.subject?.id : null,
    );
    if (preferredQuestionId != null) {
      _questions = _questions.then((questions) {
        final index = questions.indexWhere(
          (question) => question.id == preferredQuestionId,
        );
        if (index > 0) {
          questions.insert(0, questions.removeAt(index));
        }
        return questions;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addQuestion() async {
    AdminContentDraft.question = null;
    final questionId = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => _isLiterature
            ? const CauHoi17NguVanChonLoaiCauHoi()
            : const CauHoi10ChonLoaiCauHoi(),
      ),
    );
    if (questionId != null && mounted) {
      _searchController.clear();
      setState(() {
        _query = '';
        _difficulty = 'Tất cả';
        _questionType = 'Tất cả';
        _reload(preferredQuestionId: questionId);
      });
    }
  }

  Future<void> _showFilters() async {
    var difficulty = _difficulty;
    var type = _questionType;
    final result = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Lọc câu hỏi',
                  style: TextStyle(
                    color: adminNavy,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Dạng câu hỏi',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final option in ['Tất cả', ..._questionTypes])
                      ChoiceChip(
                        label: Text(option),
                        selected: type == option,
                        onSelected: (_) => setSheetState(() => type = option),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Độ khó',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final option in ['Tất cả', ..._difficulties])
                      ChoiceChip(
                        label: Text(option),
                        selected: difficulty == option,
                        onSelected: (_) =>
                            setSheetState(() => difficulty = option),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Hủy'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.pop(context, {
                          'difficulty': difficulty,
                          'type': type,
                        }),
                        style: FilledButton.styleFrom(
                          backgroundColor: adminBlue,
                        ),
                        child: const Text('Áp dụng'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (result != null && mounted) {
      setState(() {
        _difficulty = result['difficulty']!;
        _questionType = result['type']!;
      });
    }
  }

  Future<void> _openQuestion(AdminQuestion question) async {
    AdminContentDraft.question = question;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => const AdminQuestionDetailPage()),
    );
    if (mounted) setState(_reload);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: adminBackground,
    floatingActionButton: FloatingActionButton(
      backgroundColor: adminBlue,
      onPressed: _addQuestion,
      child: const Icon(Icons.add, color: Colors.white, size: 32),
    ),
    bottomNavigationBar: const SafeArea(
      top: false,
      child: AdminClassicBottomNavigation(
        currentIndex: 1,
        allowActiveTap: true,
      ),
    ),
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 36, 15, 12),
            child: Column(
              children: [
                adminPageHeader(context, 'Danh sách câu hỏi'),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10, left: 12),
                    child: Text(
                      [AdminContentDraft.subject?.name, _topic?.name]
                          .whereType<String>()
                          .where((s) => s.isNotEmpty)
                          .join(' > '),
                      style: const TextStyle(
                        color: Color(0xFF144497),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Tìm kiếm câu hỏi...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: _showFilters,
                    icon: const Icon(Icons.filter_list),
                    label: Text('Lọc câu hỏi • $_questionType • $_difficulty'),
                    style: OutlinedButton.styleFrom(foregroundColor: adminBlue),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<AdminQuestion>>(
              future: _questions,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return adminLoading();
                }
                if (snapshot.hasError) {
                  return adminLoadError(
                    'Không tải được câu hỏi: ${snapshot.error}',
                    () => setState(_reload),
                  );
                }
                final all = snapshot.data ?? const <AdminQuestion>[];
                final query = _query.trim().toLowerCase();
                final visible = all.where((question) {
                  final matchesQuery = question.content.toLowerCase().contains(
                    query,
                  );
                  final matchesDifficulty =
                      _difficulty == 'Tất cả' ||
                      question.difficulty == _difficulty;
                  final matchesType =
                      _questionType == 'Tất cả' ||
                      question.questionType == _questionType;
                  return matchesQuery && matchesDifficulty && matchesType;
                }).toList();
                if (all.isEmpty) {
                  return adminEmpty('Chưa có câu hỏi nào trong phạm vi này.');
                }
                if (visible.isEmpty) {
                  return adminEmpty('Không tìm thấy câu hỏi phù hợp.');
                }
                return RefreshIndicator(
                  onRefresh: () async => setState(_reload),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 88),
                    children: [
                      for (final question in visible)
                        Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(color: Colors.black),
                          ),
                          child: ListTile(
                            title: AdminMathText(
                              question.content,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: adminNavy,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${question.questionType} • '
                              '${question.difficulty.isEmpty ? 'Chưa phân loại' : question.difficulty}'
                              ' • ${question.answers.length} đáp án',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => _openQuestion(question),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
