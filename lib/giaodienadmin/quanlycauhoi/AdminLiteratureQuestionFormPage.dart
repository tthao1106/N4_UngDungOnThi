import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';

class AdminLiteratureQuestionFormPage extends StatefulWidget {
  const AdminLiteratureQuestionFormPage({
    super.key,
    required this.isReading,
    this.isEditing = false,
  });

  final bool isReading;
  final bool isEditing;

  @override
  State<AdminLiteratureQuestionFormPage> createState() =>
      _AdminLiteratureQuestionFormPageState();
}

class _AdminLiteratureQuestionFormPageState
    extends State<AdminLiteratureQuestionFormPage> {
  static const _difficulties = [
    'Nhận biết',
    'Thông hiểu',
    'Vận dụng',
    'Vận dụng cao',
  ];

  final _passage = TextEditingController();
  final _source = TextEditingController();
  final _prompt = TextEditingController();
  final _wordCount = TextEditingController();
  final _score = TextEditingController();
  final _existingContent = TextEditingController();
  final _existingExplanation = TextEditingController();
  final List<TextEditingController> _subquestions = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  final List<TextEditingController> _subquestionScores = [
    TextEditingController(text: '1,0'),
    TextEditingController(text: '1,0'),
    TextEditingController(text: '1,0'),
    TextEditingController(text: '1,0'),
  ];
  final List<String> _subquestionDifficulties = [
    'Nhận biết',
    'Thông hiểu',
    'Vận dụng',
    'Vận dụng',
  ];
  final List<TextEditingController> _rubricItems = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  final List<TextEditingController> _rubricScores = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];

  String _essayType = 'Nghị luận xã hội';
  String? _difficulty;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final question = AdminContentDraft.question;
    if (widget.isEditing && question != null) {
      _existingContent.text = question.content;
      _existingExplanation.text = question.explanation;
    }
    final savedDifficulty = AdminContentDraft.difficulty;
    _difficulty = _difficulties.contains(question?.difficulty)
        ? question!.difficulty
        : _difficulties.contains(savedDifficulty)
        ? savedDifficulty
        : _difficulties.first;
    _wordCount.text = '200';
    _score.text = '2,0';
  }

  @override
  void dispose() {
    _passage.dispose();
    _source.dispose();
    _prompt.dispose();
    _wordCount.dispose();
    _score.dispose();
    _existingContent.dispose();
    _existingExplanation.dispose();
    for (final controller in [
      ..._subquestions,
      ..._subquestionScores,
      ..._rubricItems,
      ..._rubricScores,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  String get _contextText => [
    AdminContentDraft.subject?.name,
    AdminContentDraft.topic?.name,
    _difficulty,
  ].whereType<String>().where((value) => value.isNotEmpty).join(' › ');

  double? _parseScore(String value) =>
      double.tryParse(value.trim().replaceAll(',', '.'));

  void _addRubricItem() {
    setState(() {
      _rubricItems.add(TextEditingController());
      _rubricScores.add(TextEditingController());
    });
  }

  void _removeRubricItem(int index) {
    if (_rubricItems.length <= 1) return;
    setState(() {
      _rubricItems.removeAt(index).dispose();
      _rubricScores.removeAt(index).dispose();
    });
  }

  Future<void> _save() async {
    final topic = AdminContentDraft.topic;
    final question = AdminContentDraft.question;
    if (widget.isEditing && question == null) {
      _message('Không tìm thấy câu hỏi cần chỉnh sửa.');
      return;
    }
    if (!widget.isEditing && topic == null) {
      _message('Vui lòng chọn chuyên đề trước khi thêm câu hỏi.');
      return;
    }
    if (widget.isEditing) {
      final content = _existingContent.text.trim();
      if (content.isEmpty ||
          (widget.isReading && !content.startsWith('Đọc hiểu\n')) ||
          (!widget.isReading && !content.startsWith('Viết\n'))) {
        _message('Nội dung phải giữ đúng loại câu hỏi đã chọn.');
        return;
      }
      setState(() => _saving = true);
      try {
        await AdminContentRepository.updateQuestion(question!.id, {
          'questionContent': content,
          'questionType': widget.isReading
              ? 'LITERATURE_READING'
              : 'LITERATURE_WRITING',
          'difficulty': _difficulty,
          'scopeType': question.scopeType,
          'explanation': _existingExplanation.text.trim(),
          'topicId': question.topicId,
          'imageSource': question.imageSource,
          'answers': <Map<String, Object>>[],
        });
        if (mounted) Navigator.pop(context, true);
      } catch (error) {
        if (!mounted) return;
        setState(() => _saving = false);
        showAdminError(context, error);
      }
      return;
    }
    if (widget.isReading) {
      if (_passage.text.trim().isEmpty ||
          !_subquestions.any((question) => question.text.trim().isNotEmpty)) {
        _message('Hãy nhập ngữ liệu và ít nhất một câu hỏi nhỏ.');
        return;
      }
      for (var index = 0; index < _subquestions.length; index++) {
        if (_subquestions[index].text.trim().isNotEmpty) {
          final score = _parseScore(_subquestionScores[index].text);
          if (score == null || score <= 0) {
            _message('Điểm mỗi câu hỏi nhỏ phải lớn hơn 0.');
            return;
          }
        }
      }
    } else {
      if (_prompt.text.trim().isEmpty) {
        _message('Vui lòng nhập đề bài.');
        return;
      }
      if (!_rubricItems.any((item) => item.text.trim().isNotEmpty)) {
        _message('Vui lòng nhập ít nhất một ý trong hướng dẫn chấm.');
        return;
      }
      final wordCount = int.tryParse(_wordCount.text.trim());
      final maxScore = _parseScore(_score.text);
      if (wordCount == null ||
          wordCount <= 0 ||
          maxScore == null ||
          maxScore <= 0) {
        _message('Dung lượng và điểm tối đa phải là số lớn hơn 0.');
        return;
      }
      for (var index = 0; index < _rubricItems.length; index++) {
        if (_rubricItems[index].text.trim().isNotEmpty &&
            _rubricScores[index].text.trim().isNotEmpty) {
          final score = _parseScore(_rubricScores[index].text);
          if (score == null || score <= 0) {
            _message('Điểm mỗi ý trong barem phải lớn hơn 0.');
            return;
          }
        }
      }
    }

    final content = widget.isReading
        ? [
            'Đọc hiểu',
            'Ngữ liệu:\n${_passage.text.trim()}',
            if (_source.text.trim().isNotEmpty)
              'Tác giả, tác phẩm:\n${_source.text.trim()}',
            'Các câu hỏi nhỏ:',
            for (var index = 0; index < _subquestions.length; index++)
              if (_subquestions[index].text.trim().isNotEmpty)
                '${index + 1}. ${_subquestions[index].text.trim()} '
                    '(${_subquestionDifficulties[index]}, '
                    '${_subquestionScores[index].text.trim()} điểm)',
          ].join('\n\n')
        : [
            'Viết',
            'Dạng bài: $_essayType',
            'Đề bài:\n${_prompt.text.trim()}',
            'Dung lượng: ${_wordCount.text.trim()} chữ',
            'Điểm tối đa: ${_score.text.trim()}',
          ].join('\n\n');

    final explanation = widget.isReading
        ? ''
        : [
            for (var index = 0; index < _rubricItems.length; index++)
              if (_rubricItems[index].text.trim().isNotEmpty)
                '${index + 1}. ${_rubricItems[index].text.trim()}'
                    '${_rubricScores[index].text.trim().isEmpty ? '' : ' — ${_rubricScores[index].text.trim()} điểm'}',
          ].join('\n');

    setState(() => _saving = true);
    try {
      final questionId = await AdminContentRepository.createQuestion({
        'questionContent': content,
        'questionType': widget.isReading
            ? 'LITERATURE_READING'
            : 'LITERATURE_WRITING',
        'difficulty': _difficulty,
        'scopeType': 'SYSTEM',
        'explanation': explanation,
        'topicId': topic!.id,
        'answers': <Map<String, Object>>[],
      });
      if (mounted) Navigator.pop(context, questionId);
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAdminError(context, error);
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  InputDecoration _decoration(String label, {String? hint}) => InputDecoration(
    labelText: label,
    hintText: hint,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    filled: true,
    fillColor: Colors.white,
  );

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: const TextStyle(color: adminNavy, fontWeight: FontWeight.bold),
    ),
  );

  Widget _readingFields() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle('Ngữ liệu'),
      TextField(
        controller: _passage,
        enabled: !_saving,
        minLines: 5,
        maxLines: 9,
        decoration: _decoration('Đoạn trích / văn bản cần đọc hiểu'),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: _source,
        enabled: !_saving,
        decoration: _decoration('Tác giả, tác phẩm (không bắt buộc)'),
      ),
      const SizedBox(height: 16),
      _sectionTitle('Các câu hỏi nhỏ'),
      for (var index = 0; index < _subquestions.length; index++) ...[
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Câu ${index + 1}',
                  style: const TextStyle(
                    color: adminNavy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _subquestions[index],
                  enabled: !_saving,
                  minLines: 2,
                  maxLines: 4,
                  decoration: _decoration('Nội dung câu hỏi'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _subquestionDifficulties[index],
                        decoration: _decoration('Độ khó'),
                        items: _difficulties
                            .map(
                              (value) => DropdownMenuItem(
                                value: value,
                                child: Text(value),
                              ),
                            )
                            .toList(),
                        onChanged: _saving
                            ? null
                            : (value) {
                                if (value != null) {
                                  setState(
                                    () =>
                                        _subquestionDifficulties[index] = value,
                                  );
                                }
                              },
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 96,
                      child: TextField(
                        controller: _subquestionScores[index],
                        enabled: !_saving,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _decoration('Điểm'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    ],
  );

  Widget _essayFields() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle('Dạng bài'),
      SegmentedButton<String>(
        segments: const [
          ButtonSegment(
            value: 'Nghị luận xã hội',
            label: Text('Nghị luận xã hội'),
          ),
          ButtonSegment(
            value: 'Nghị luận văn học',
            label: Text('Nghị luận văn học'),
          ),
        ],
        selected: {_essayType},
        onSelectionChanged: _saving
            ? null
            : (selection) {
                setState(() {
                  _essayType = selection.first;
                  if (_essayType == 'Nghị luận văn học') {
                    _wordCount.text = '600';
                    _score.text = '4,0';
                  } else {
                    _wordCount.text = '200';
                    _score.text = '2,0';
                  }
                });
              },
      ),
      const SizedBox(height: 16),
      _sectionTitle('Đề bài'),
      TextField(
        controller: _prompt,
        enabled: !_saving,
        minLines: 4,
        maxLines: 8,
        decoration: _decoration('Nhập đề bài (yêu cầu viết)'),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _wordCount,
              enabled: !_saving,
              keyboardType: TextInputType.number,
              decoration: _decoration('Dung lượng (số chữ)'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _score,
              enabled: !_saving,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: _decoration('Điểm tối đa'),
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
      _sectionTitle('Hướng dẫn chấm (barem)'),
      for (var index = 0; index < _rubricItems.length; index++) ...[
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _rubricItems[index],
                  enabled: !_saving,
                  decoration: _decoration('Ý chấm ${index + 1}'),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 76,
                child: TextField(
                  controller: _rubricScores[index],
                  enabled: !_saving,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _decoration('Điểm'),
                ),
              ),
              IconButton(
                tooltip: 'Xóa ý chấm',
                onPressed: _saving || _rubricItems.length <= 1
                    ? null
                    : () => _removeRubricItem(index),
                icon: const Icon(Icons.remove_circle_outline),
                color: Colors.red.shade400,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ),
      ],
      Align(
        alignment: Alignment.centerLeft,
        child: OutlinedButton.icon(
          onPressed: _saving ? null : _addRubricItem,
          icon: const Icon(Icons.add),
          label: const Text('Thêm ý chấm'),
          style: OutlinedButton.styleFrom(foregroundColor: adminBlue),
        ),
      ),
    ],
  );

  Widget _editingFields() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle('Nội dung câu hỏi'),
      TextField(
        controller: _existingContent,
        enabled: !_saving,
        minLines: 8,
        maxLines: 16,
        decoration: _decoration('Nội dung đầy đủ'),
      ),
      const SizedBox(height: 12),
      _sectionTitle('Hướng dẫn chấm / giải thích'),
      TextField(
        controller: _existingExplanation,
        enabled: !_saving,
        minLines: 3,
        maxLines: 8,
        decoration: _decoration('Không bắt buộc'),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF6F4F0),
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 24, 15, 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: _saving ? null : () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back),
                  color: adminNavy,
                ),
                Expanded(
                  child: Text(
                    widget.isEditing
                        ? 'Sửa câu hỏi Ngữ văn'
                        : widget.isReading
                        ? 'Thêm câu hỏi đọc hiểu'
                        : 'Thêm câu hỏi viết',
                    style: const TextStyle(
                      color: adminNavy,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_contextText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(27, 0, 20, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _contextText,
                  style: const TextStyle(
                    color: Color(0xFF144497),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              children: [
                _sectionTitle('Độ khó'),
                DropdownButtonFormField<String>(
                  initialValue: _difficulty,
                  decoration: _decoration('Chọn độ khó'),
                  items: _difficulties
                      .map(
                        (value) =>
                            DropdownMenuItem(value: value, child: Text(value)),
                      )
                      .toList(),
                  onChanged: _saving
                      ? null
                      : (value) => setState(() => _difficulty = value),
                ),
                const SizedBox(height: 16),
                if (widget.isEditing)
                  _editingFields()
                else if (widget.isReading)
                  _readingFields()
                else
                  _essayFields(),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: adminBlue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(widget.isEditing ? 'Lưu thay đổi' : 'Lưu câu hỏi'),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
