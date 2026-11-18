import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';

class AdminQuestionFormPage extends StatefulWidget {
  const AdminQuestionFormPage({super.key, this.initialQuestionType});

  final String? initialQuestionType;

  @override
  State<AdminQuestionFormPage> createState() => _AdminQuestionFormPageState();
}

class _AdminQuestionFormPageState extends State<AdminQuestionFormPage> {
  static const _difficulties = [
    'Nhận biết',
    'Thông hiểu',
    'Vận dụng',
    'Vận dụng cao',
  ];
  static const _questionTypes = [
    'Nhiều lựa chọn',
    'Đúng sai',
    'Trả lời ngắn',
  ];
  static const _unclassifiedQuestionType = 'Chưa phân loại';

  final _form = GlobalKey<FormState>();
  final _content = TextEditingController();
  final _explanation = TextEditingController();
  final _shortAnswer = TextEditingController();
  final List<TextEditingController> _answers = [];
  final List<TextEditingController> _statements = [];
  final List<bool?> _statementTruth = [];
  late Future<List<AdminTopic>> _topics;
  String? _topicId;
  String? _difficulty;
  late String _questionType;
  int? _correctIndex;
  bool _saving = false;
  AdminQuestion? get _question => AdminContentDraft.question;

  @override
  void initState() {
    super.initState();
    final question = _question;
    _content.text = question?.content ?? '';
    _explanation.text = question?.explanation ?? '';
    final existingType = question?.questionType;
    _questionType =
        widget.initialQuestionType ??
        (existingType == _unclassifiedQuestionType
            ? existingType!
            : _questionTypes.contains(existingType)
            ? existingType!
            : question?.answers.length == 1
            ? _questionTypes[2]
            : _questionTypes[0]);
    _topicId = question?.topicId.isNotEmpty == true
        ? question!.topicId
        : AdminContentDraft.topic?.id;
    _difficulty = question?.difficulty.isNotEmpty == true
        ? question!.difficulty
        : AdminContentDraft.difficulty;
    if (question != null && _questionType == _questionTypes[1]) {
      for (final answer in question.answers) {
        _statements.add(TextEditingController(text: answer.content));
        _statementTruth.add(answer.isCorrect);
      }
    } else if (question != null && _questionType == _questionTypes[2]) {
      if (question.answers.isNotEmpty) {
        _shortAnswer.text = question.answers.first.content;
      }
    } else if (question != null) {
      for (final answer in question.answers) {
        _answers.add(TextEditingController(text: answer.content));
        if (answer.isCorrect) _correctIndex = _answers.length - 1;
      }
    }
    if (widget.initialQuestionType == _questionTypes[0] &&
        question == null) {
      _answers.addAll(List.generate(4, (_) => TextEditingController()));
      _correctIndex = 0;
    } else if (_questionType == _questionTypes[1] && question == null) {
      for (var index = 0; index < 4; index++) {
        _statements.add(TextEditingController());
        _statementTruth.add(null);
      }
    }
    if (_answers.isNotEmpty && _correctIndex == null) _correctIndex = 0;
    _topics = AdminContentRepository.topics(
      subjectId: AdminContentDraft.subject?.id,
    );
  }

  @override
  void dispose() {
    _content.dispose();
    _explanation.dispose();
    _shortAnswer.dispose();
    for (final answer in _answers) {
      answer.dispose();
    }
    for (final statement in _statements) {
      statement.dispose();
    }
    super.dispose();
  }

  void _addAnswer() {
    if (_answers.length >= 4) return;
    setState(() {
      _answers.add(TextEditingController());
      _correctIndex ??= 0;
    });
  }

  void _removeAnswer(int index) {
    setState(() {
      _answers.removeAt(index).dispose();
      if (_answers.isEmpty) {
        _correctIndex = null;
      } else if (_correctIndex == index) {
        _correctIndex = 0;
      } else if (_correctIndex != null && _correctIndex! > index) {
        _correctIndex = _correctIndex! - 1;
      }
    });
  }

  void _changeQuestionType(String? value) {
    if (value == null || value == _questionType) return;
    setState(() {
      final previousType = _questionType;
      _questionType = value;
      if (value == _questionTypes[1] && _statements.isEmpty) {
        if (previousType == _unclassifiedQuestionType && _question != null) {
          for (final answer in _question!.answers) {
            _statements.add(TextEditingController(text: answer.content));
            _statementTruth.add(answer.isCorrect);
          }
        } else {
          for (var index = 0; index < 4; index++) {
            _statements.add(TextEditingController());
            _statementTruth.add(null);
          }
        }
      } else if (value == _questionTypes[2] &&
          _shortAnswer.text.isEmpty &&
          _answers.isNotEmpty) {
        _shortAnswer.text = _answers.first.text;
      } else if (value == _questionTypes[0] && _answers.isEmpty) {
        _answers.addAll([TextEditingController(), TextEditingController()]);
        _correctIndex ??= 0;
      }
    });
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_questionType == _unclassifiedQuestionType) {
      _showMessage('Hãy chọn đúng loại câu hỏi trước khi lưu.');
      return;
    }
    List<Map<String, Object>> answers;
    if (_questionType == _questionTypes[0]) {
      final nonEmptyAnswers = _answers
          .where((answer) => answer.text.trim().isNotEmpty)
          .toList();
      if (nonEmptyAnswers.length < 2) {
        _showMessage('Câu hỏi nhiều lựa chọn cần ít nhất hai đáp án.');
        return;
      }
      if (_correctIndex == null ||
          _answers[_correctIndex!].text.trim().isEmpty) {
        _showMessage('Hãy chọn một đáp án đúng có nội dung.');
        return;
      }
      answers = [
        for (var index = 0; index < _answers.length; index++)
          if (_answers[index].text.trim().isNotEmpty)
            {
              'answerContent': _answers[index].text.trim(),
              'isCorrect': index == _correctIndex,
            },
      ];
    } else if (_questionType == _questionTypes[1]) {
      if (_statements.any((statement) => statement.text.trim().isEmpty) ||
          _statementTruth.any((isTrue) => isTrue == null)) {
        _showMessage('Hãy nhập đủ bốn ý và chọn Đúng hoặc Sai cho từng ý.');
        return;
      }
      answers = [
        for (var index = 0; index < _statements.length; index++)
          {
            'answerContent': _statements[index].text.trim(),
            'isCorrect': _statementTruth[index]!,
          },
      ];
    } else {
      final shortAnswer = _shortAnswer.text.trim();
      if (shortAnswer.isEmpty ||
          shortAnswer.length > 4 ||
          !RegExp(r'^-?\d+(,\d+)?$').hasMatch(shortAnswer)) {
        _showMessage('Đáp án phải là số, tối đa bốn ký tự (ví dụ: -1,5).');
        return;
      }
      answers = [
        {'answerContent': shortAnswer, 'isCorrect': true},
      ];
    }
    setState(() => _saving = true);
    final payload = {
      'questionContent': _content.text.trim(),
      'questionType': switch (_questionType) {
        'Đúng sai' => 'TRUE_FALSE',
        'Trả lời ngắn' => 'SHORT_ANSWER',
        _ => 'MULTIPLE_CHOICE',
      },
      'difficulty': _difficulty,
      'scopeType': 'SYSTEM',
      'explanation': _explanation.text.trim(),
      'topicId': _topicId,
      'imageSource': _question?.imageSource,
      'answers': answers,
    };
    try {
      Object result = true;
      if (_question == null) {
        final questionId = await AdminContentRepository.createQuestion(payload);
        result = questionId;
      } else {
        await AdminContentRepository.updateQuestion(_question!.id, payload);
      }
      if (mounted) Navigator.pop(context, result);
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAdminError(context, error);
      return;
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  String get _contextText => [
    AdminContentDraft.subject?.name,
    AdminContentDraft.topic?.name,
    _difficulty,
  ].where((part) => part != null && part.isNotEmpty).join(' › ');

  InputDecoration _inputDecoration(String label, {String? hint}) =>
      InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back),
                  color: adminNavy,
                ),
                Expanded(
                  child: Text(
                    _question == null
                        ? 'Thêm câu hỏi ${_questionType.toLowerCase()}'
                        : 'Sửa câu hỏi',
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
          Expanded(
            child: Container(
              color: adminBackground,
              child: Form(
                key: _form,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _questionType == _questionTypes[0]
                              ? const Color(0xFFDBE6FB)
                              : _questionType == _questionTypes[1]
                              ? const Color(0xFFD4E8D1)
                              : const Color(0xFFFDE8CF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 11,
                        ),
                        child: Text(
                          _questionType,
                          style: const TextStyle(
                            color: adminNavy,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (_contextText.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        _contextText,
                        style: const TextStyle(
                          color: Color(0xFF144497),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                    if (widget.initialQuestionType == null) ...[
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: _questionType,
                        decoration: _inputDecoration('Dạng câu hỏi'),
                        items: [
                          ..._questionTypes,
                          if (_questionType == _unclassifiedQuestionType)
                            _unclassifiedQuestionType,
                        ]
                            .map(
                              (type) => DropdownMenuItem(
                                value: type,
                                child: Text(type),
                              ),
                            )
                            .toList(),
                        onChanged: _saving ? null : _changeQuestionType,
                      ),
                    ],
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _content,
                      maxLines: 4,
                      decoration: _inputDecoration(
                        _questionType == _questionTypes[1]
                            ? 'Đề dẫn'
                            : 'Nội dung câu hỏi',
                        hint: _questionType == _questionTypes[1]
                            ? 'Nhập đề dẫn chung cho bốn ý'
                            : 'Nhập nội dung câu hỏi',
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Vui lòng nhập nội dung câu hỏi.'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    FutureBuilder<List<AdminTopic>>(
                      future: _topics,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState != ConnectionState.done) {
                          return const LinearProgressIndicator();
                        }
                        if (snapshot.hasError) {
                          return TextButton.icon(
                            onPressed: () => setState(
                              () => _topics = AdminContentRepository.topics(
                                subjectId: AdminContentDraft.subject?.id,
                              ),
                            ),
                            icon: const Icon(Icons.refresh),
                            label: Text(
                              'Không tải được chuyên đề: ${snapshot.error}',
                            ),
                          );
                        }
                        final topics = snapshot.data ?? const <AdminTopic>[];
                        final selected =
                            topics.any((topic) => topic.id == _topicId)
                            ? _topicId
                            : null;
                        return DropdownButtonFormField<String>(
                          value: selected,
                          decoration: _inputDecoration('Chuyên đề'),
                          items: [
                            const DropdownMenuItem<String>(
                              value: null,
                              child: Text('Không gắn chuyên đề'),
                            ),
                            ...topics.map(
                              (topic) => DropdownMenuItem(
                                value: topic.id,
                                child: Text(topic.name),
                              ),
                            ),
                          ],
                          onChanged: _saving
                              ? null
                              : (value) => _topicId = value,
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _difficulty,
                      decoration: _inputDecoration('Độ khó'),
                      items: [
                        const DropdownMenuItem<String>(
                          value: null,
                          child: Text('Chưa phân loại'),
                        ),
                        ...{
                          ..._difficulties,
                          if (_difficulty != null) _difficulty!,
                        }.map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ),
                        ),
                      ],
                      onChanged: _saving
                          ? null
                          : (value) => setState(() => _difficulty = value),
                    ),
                    const SizedBox(height: 18),
                    if (_questionType == _questionTypes[0]) ...[
                      _sectionTitle(
                        'Phương án',
                        'Chọn vòng tròn để đánh dấu đáp án đúng',
                      ),
                      for (var index = 0; index < _answers.length; index++)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: index == _correctIndex
                                  ? const Color(0xFF168763)
                                  : const Color(0xFF174D94),
                            ),
                            borderRadius: BorderRadius.circular(10),
                            color: index == _correctIndex
                                ? const Color(0xFFD4E8D1)
                                : Colors.white,
                          ),
                          child: Row(
                            children: [
                              Radio<int>(
                                value: index,
                                groupValue: _correctIndex,
                                onChanged: _saving
                                    ? null
                                    : (value) =>
                                          setState(() => _correctIndex = value),
                              ),
                              Text(
                                '${String.fromCharCode(65 + index)}.',
                                style: const TextStyle(
                                  color: adminNavy,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Expanded(
                                child: TextField(
                                  controller: _answers[index],
                                  decoration: InputDecoration(
                                    hintText:
                                        'Nhập phương án ${String.fromCharCode(65 + index)}',
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                  ),
                                ),
                              ),
                              if (_answers.length > 2)
                                IconButton(
                                  onPressed: _saving
                                      ? null
                                      : () => _removeAnswer(index),
                                  icon: const Icon(Icons.close),
                                ),
                            ],
                          ),
                        ),
                      if (_answers.length < 4)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: _saving ? null : _addAnswer,
                            icon: const Icon(Icons.add),
                            label: const Text('Thêm phương án'),
                          ),
                        ),
                    ] else if (_questionType == _questionTypes[1]) ...[
                      _sectionTitle(
                        'Các ý a), b), c), d)',
                        'Chọn Đúng hoặc Sai cho từng ý',
                      ),
                      for (var index = 0; index < _statements.length; index++)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFF174D94)),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                controller: _statements[index],
                                maxLines: 2,
                                decoration: _inputDecoration(
                                  'Ý ${String.fromCharCode(97 + index)}',
                                ),
                              ),
                              const SizedBox(height: 6),
                              SegmentedButton<bool>(
                                emptySelectionAllowed: true,
                                segments: const [
                                  ButtonSegment(
                                    value: true,
                                    label: Text('Đúng'),
                                  ),
                                  ButtonSegment(
                                    value: false,
                                    label: Text('Sai'),
                                  ),
                                ],
                                selected: _statementTruth[index] == null
                                    ? const <bool>{}
                                    : {_statementTruth[index]!},
                                onSelectionChanged: _saving
                                    ? null
                                    : (selection) => setState(
                                        () => _statementTruth[index] =
                                            selection.first,
                                      ),
                              ),
                            ],
                          ),
                        ),
                    ] else if (_questionType == _questionTypes[2]) ...[
                      _sectionTitle(
                        'Đáp án đúng',
                        'Tối đa bốn ký tự: chữ số, dấu - và dấu phẩy. Ví dụ: -1,5',
                      ),
                      TextField(
                        controller: _shortAnswer,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9,-]')),
                          LengthLimitingTextInputFormatter(4),
                        ],
                        maxLength: 4,
                        decoration: _inputDecoration('Đáp án dạng số'),
                      ),
                    ] else ...[
                      const Card(
                        child: Padding(
                          padding: EdgeInsets.all(14),
                          child: Text(
                            'Chọn Đúng sai hoặc Nhiều lựa chọn để xác nhận loại câu hỏi này.',
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    _sectionTitle('Lời giải chi tiết', 'Không bắt buộc'),
                    TextField(
                      controller: _explanation,
                      maxLines: 3,
                      decoration: _inputDecoration(
                        'Nhập lời giải / hướng dẫn giải',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            color: adminBackground,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _saving
                        ? null
                        : () => Navigator.maybePop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF3A1818),
                      backgroundColor: const Color(0xFFEFD7D7),
                      side: const BorderSide(color: Colors.black),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    child: const Text('Hủy'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0B7024),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    child: _saving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(_question == null ? 'Lưu' : 'Lưu thay đổi'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _sectionTitle(String title, String subtitle) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11),
        ),
      ],
    ),
  );
}
