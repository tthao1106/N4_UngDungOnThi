import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/AdminLiteratureQuestionFormPage.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/AdminQuestionFormPage.dart';

class AdminQuestionDetailPage extends StatefulWidget {
  const AdminQuestionDetailPage({super.key});

  @override
  State<AdminQuestionDetailPage> createState() =>
      _AdminQuestionDetailPageState();
}

class _AdminQuestionDetailPageState extends State<AdminQuestionDetailPage> {
  bool _working = false;
  AdminQuestion? get _question => AdminContentDraft.question;

  Future<void> _edit() async {
    final question = _question;
    if (question == null) return;
    AdminContentDraft.question = question;
    final isReading = question.questionType == 'Đọc hiểu';
    final isWriting = question.questionType == 'Viết';
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => isReading || isWriting
            ? AdminLiteratureQuestionFormPage(
                isReading: isReading,
                isEditing: true,
              )
            : const AdminQuestionFormPage(),
      ),
    );
    if (saved == true) {
      try {
        final questions = await AdminContentRepository.questions(
          topicId: question.topicId.isEmpty ? null : question.topicId,
          subjectId: question.subjectId.isEmpty ? null : question.subjectId,
        );
        final updated = questions.where((item) => item.id == question.id);
        if (updated.isNotEmpty && mounted) {
          AdminContentDraft.question = updated.first;
          setState(() {});
        }
      } catch (error) {
        if (mounted) showAdminError(context, error);
      }
    }
  }

  Future<void> _delete(AdminQuestion question) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa câu hỏi?'),
        content: const Text(
          'Nếu câu hỏi đã được dùng trong đề thi hoặc lượt làm bài, API sẽ từ chối xóa.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    setState(() => _working = true);
    try {
      await AdminContentRepository.deleteQuestion(question.id);
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) showAdminError(context, error);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Widget _sectionTitle(String title, {String? trailing}) => Padding(
    padding: const EdgeInsets.fromLTRB(2, 20, 2, 10),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: adminNavy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
      ],
    ),
  );

  Widget _metadataCard(String label, String value, IconData icon) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: adminBlue),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.black54, fontSize: 11),
          ),
          const SizedBox(height: 3),
          Text(
            value.isEmpty ? '—' : value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: adminNavy,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );

  Widget _answerCard(AdminQuestion question, AdminAnswer answer, int index) {
    final isTrueFalse = question.questionType == 'Đúng sai';
    final statusLabel = isTrueFalse
        ? (answer.isCorrect ? 'Đúng' : 'Sai')
        : answer.isCorrect
        ? 'Đáp án đúng'
        : 'Phương án';
    final badge = isTrueFalse
        ? (answer.isCorrect ? Icons.check : Icons.close)
        : answer.isCorrect
        ? Icons.check
        : Icons.circle_outlined;
    final badgeColor = answer.isCorrect
        ? const Color(0xFF168763)
        : Colors.blueGrey;

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: answer.isCorrect ? const Color(0xFFF0F8F1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: answer.isCorrect
              ? const Color(0xFFB7DDBD)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: answer.isCorrect
                ? const Color(0xFFD4E8D1)
                : const Color(0xFFDBE6FB),
            child: Text(
              answer.letter.isEmpty ? '${index + 1}' : answer.letter,
              style: const TextStyle(
                color: adminNavy,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AdminMathText(
                  answer.content,
                  style: const TextStyle(
                    color: adminNavy,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  statusLabel,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(badge, color: badgeColor, size: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _question;
    if (question == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chi tiết câu hỏi')),
        body: adminEmpty('Không tìm thấy câu hỏi đã chọn.'),
      );
    }
    final isLiterature =
        question.questionType == 'Đọc hiểu' || question.questionType == 'Viết';
    final typeColor = question.questionType == 'Đọc hiểu'
        ? const Color(0xFF86198F)
        : question.questionType == 'Viết'
        ? const Color(0xFF0F766E)
        : adminBlue;

    return Scaffold(
      backgroundColor: adminBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: adminNavy,
        elevation: 0,
        title: const Text(
          'Chi tiết câu hỏi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              children: [
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _labelChip(
                            question.questionType,
                            typeColor.withValues(alpha: 0.12),
                            typeColor,
                          ),
                          if (question.difficulty.isNotEmpty)
                            _labelChip(
                              question.difficulty,
                              const Color(0xFFDBE6FB),
                              adminBlue,
                            ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      AdminMathText(
                        question.content,
                        selectable: true,
                        style: const TextStyle(
                          color: adminNavy,
                          fontSize: 17,
                          height: 1.55,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _metadataCard(
                      'MÔN HỌC',
                      question.subjectName,
                      Icons.menu_book_outlined,
                    ),
                    const SizedBox(width: 10),
                    _metadataCard(
                      'CHUYÊN ĐỀ',
                      question.topicName,
                      Icons.folder_outlined,
                    ),
                  ],
                ),
                if (question.answers.isNotEmpty) ...[
                  _sectionTitle(
                    isLiterature ? 'Các ý trả lời' : 'Các phương án trả lời',
                    trailing: '${question.answers.length} mục',
                  ),
                  for (var index = 0; index < question.answers.length; index++)
                    _answerCard(question, question.answers[index], index),
                ],
                if (question.explanation.isNotEmpty) ...[
                  _sectionTitle(
                    isLiterature ? 'Hướng dẫn chấm' : 'Giải thích đáp án',
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F5FF),
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(color: const Color(0xFFD6E3FA)),
                    ),
                    child: AdminMathText(
                      question.explanation,
                      selectable: true,
                      style: const TextStyle(color: adminNavy, height: 1.5),
                    ),
                  ),
                ],
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _working ? null : _edit,
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Chỉnh sửa'),
                      style: FilledButton.styleFrom(
                        backgroundColor: adminBlue,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _working ? null : () => _delete(question),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Xóa câu hỏi'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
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

  Widget _labelChip(String label, Color background, Color foreground) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: foreground,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
}
