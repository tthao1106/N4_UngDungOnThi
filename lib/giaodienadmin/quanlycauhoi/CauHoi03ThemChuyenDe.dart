import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';

class CauHoi03ThemChuyenDe extends StatefulWidget {
  const CauHoi03ThemChuyenDe({super.key});

  @override
  State<CauHoi03ThemChuyenDe> createState() => _CauHoi03ThemChuyenDeState();
}

class _CauHoi03ThemChuyenDeState extends State<CauHoi03ThemChuyenDe> {
  late Future<List<AdminSubject>> _subjects;
  final _name = TextEditingController();
  final _description = TextEditingController();
  String? _subjectId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _subjectId = AdminContentDraft.subject?.id;
    _subjects = AdminContentRepository.subjects();
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save(List<AdminSubject> subjects) async {
    final name = _name.text.trim();
    if (name.isEmpty) {
      _message('Vui lòng nhập tên chuyên đề.');
      return;
    }

    AdminSubject? subject;
    for (final item in subjects) {
      if (item.id == _subjectId) {
        subject = item;
        break;
      }
    }
    if (subject == null) {
      _message('Vui lòng chọn môn học.');
      return;
    }

    setState(() => _saving = true);
    try {
      await AdminContentRepository.createTopic({
        'topicName': name,
        'subjectId': subject.id,
        'description': _description.text.trim(),
        'status': 1,
      });
      if (!mounted) return;
      AdminContentDraft.subject = subject;
      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAdminError(context, error);
    }
  }

  void _message(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: adminBackground,
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 36, 15, 12),
            child: adminPageHeader(context, 'Thêm chuyên đề'),
          ),
          Expanded(
            child: FutureBuilder<List<AdminSubject>>(
              future: _subjects,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return adminLoading();
                }
                if (snapshot.hasError) {
                  return adminLoadError(
                    'Không tải được danh sách môn học: ${snapshot.error}',
                    () => setState(
                      () => _subjects = AdminContentRepository.subjects(),
                    ),
                  );
                }
                final subjects = snapshot.data ?? const <AdminSubject>[];
                if (subjects.isEmpty) {
                  return adminEmpty('Chưa có môn học để thêm chuyên đề.');
                }
                AdminSubject? selected;
                for (final subject in subjects) {
                  if (subject.id == _subjectId) {
                    selected = subject;
                    break;
                  }
                }

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (selected != null)
                      InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Môn học',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        child: Text(selected.name),
                      )
                    else
                      DropdownButtonFormField<String>(
                        initialValue:
                            subjects.any((subject) => subject.id == _subjectId)
                            ? _subjectId
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Môn học',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        hint: const Text('Chọn môn học'),
                        items: subjects
                            .map(
                              (subject) => DropdownMenuItem(
                                value: subject.id,
                                child: Text(subject.name),
                              ),
                            )
                            .toList(),
                        onChanged: _saving
                            ? null
                            : (value) => setState(() => _subjectId = value),
                      ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _name,
                      enabled: !_saving,
                      decoration: const InputDecoration(
                        labelText: 'Tên chuyên đề',
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _description,
                      enabled: !_saving,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Mô tả (không bắt buộc)',
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _saving ? null : () => _save(subjects),
                      style: FilledButton.styleFrom(backgroundColor: adminBlue),
                      child: _saving
                          ? const CircularProgressIndicator()
                          : const Text('Lưu chuyên đề'),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
