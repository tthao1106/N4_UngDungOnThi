import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi03ThemChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi06DanhSachCauHoi.dart';

class CauHoi02DanhSachChuyenDe extends StatefulWidget {
  const CauHoi02DanhSachChuyenDe({super.key});

  @override
  State<CauHoi02DanhSachChuyenDe> createState() =>
      _CauHoi02DanhSachChuyenDeState();
}

class _CauHoi02DanhSachChuyenDeState extends State<CauHoi02DanhSachChuyenDe> {
  late Future<List<AdminTopic>> _topics;
  final _searchController = TextEditingController();
  String _query = '';
  bool _showHiddenTopics = false;
  AdminSubject? get _subject => AdminContentDraft.subject;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _topics = AdminContentRepository.topics(subjectId: _subject?.id);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addTopic() async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const CauHoi03ThemChuyenDe()),
    );
    if (added == true && mounted) {
      _searchController.clear();
      setState(() {
        _query = '';
        _reload();
      });
    }
  }

  Future<void> _editTopic(AdminTopic topic) async {
    final name = TextEditingController(text: topic.name);
    final description = TextEditingController(text: topic.description);
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sửa chuyên đề'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Tên chuyên đề'),
            ),
            TextField(
              controller: description,
              decoration: const InputDecoration(labelText: 'Mô tả'),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, {
              'name': name.text.trim(),
              'description': description.text.trim(),
            }),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    name.dispose();
    description.dispose();
    if (result == null) return;
    if (result['name']!.isEmpty) {
      _message('Vui lòng nhập tên chuyên đề.');
      return;
    }
    final payload = {
      'topicName': result['name'],
      'subjectId': topic.subjectId,
      'description': result['description'],
      'status': topic.status,
    };
    try {
      await AdminContentRepository.updateTopic(topic.id, payload);
      if (mounted) {
        _searchController.clear();
        setState(() {
          _query = '';
          _reload();
        });
        _message('Đã lưu chuyên đề.');
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
    }
  }

  Future<void> _deactivate(AdminTopic topic) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ẩn chuyên đề?'),
        content: Text(
          'Chuyên đề “${topic.name}” sẽ được chuyển sang trạng thái ngừng hoạt động.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ẩn'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _setTopicStatus(topic, 0);
  }

  Future<void> _setTopicStatus(AdminTopic topic, int status) async {
    try {
      await AdminContentRepository.updateTopic(topic.id, {
        'topicName': topic.name,
        'subjectId': topic.subjectId,
        'description': topic.description,
        'status': status,
      });
      if (mounted) {
        setState(() {
          _reload();
        });
        _message(status == 0 ? 'Đã ẩn chuyên đề.' : 'Đã hiện chuyên đề.');
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
    }
  }

  Future<void> _deleteTopic(AdminTopic topic) async {
    if (topic.questionCount > 0) {
      _message(
        'Không thể xóa chuyên đề đang có câu hỏi. '
        'Hãy chuyển câu hỏi sang chuyên đề khác trước.',
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa chuyên đề?'),
        content: Text('Chuyên đề “${topic.name}” sẽ bị xóa vĩnh viễn.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await AdminContentRepository.deleteTopic(topic.id);
      if (mounted) {
        setState(() {
          _reload();
        });
        _message('Đã xóa chuyên đề.');
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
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
    floatingActionButton: FloatingActionButton(
      backgroundColor: adminBlue,
      onPressed: _addTopic,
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
                adminPageHeader(
                  context,
                  'Chuyên đề • ${_subject?.name ?? 'Môn học'}',
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Tìm kiếm chuyên đề...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ChoiceChip(
                      label: const Text('Đang hoạt động'),
                      selected: !_showHiddenTopics,
                      onSelected: (_) =>
                          setState(() => _showHiddenTopics = false),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Đã ẩn'),
                      selected: _showHiddenTopics,
                      onSelected: (_) =>
                          setState(() => _showHiddenTopics = true),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<AdminTopic>>(
              future: _topics,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return adminLoading();
                }
                if (snapshot.hasError) {
                  return adminLoadError(
                    'Không tải được chuyên đề: ${snapshot.error}',
                    () {
                      setState(() {
                        _reload();
                      });
                    },
                  );
                }
                final all = snapshot.data ?? const <AdminTopic>[];
                final query = _query.trim().toLowerCase();
                final visible = all
                    .where(
                      (topic) =>
                          (topic.status == 0) == _showHiddenTopics &&
                          topic.name.toLowerCase().contains(query),
                    )
                    .toList();
                if (all.isEmpty ||
                    !all.any(
                      (topic) => (topic.status == 0) == _showHiddenTopics,
                    )) {
                  return adminEmpty('Môn học này chưa có chuyên đề nào.');
                }
                if (visible.isEmpty) {
                  return adminEmpty('Không tìm thấy chuyên đề phù hợp.');
                }
                return RefreshIndicator(
                  onRefresh: () {
                    setState(() {
                      _reload();
                    });
                    return Future<void>.value();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(15, 4, 15, 88),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final topic = visible[index];
                      return Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: Color(0xFF174D94)),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.only(
                            left: 16,
                            right: 0,
                          ),
                          title: Text(
                            topic.name,
                            style: const TextStyle(
                              color: adminNavy,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '${topic.questionCount} câu hỏi'
                            '${topic.status == 0 ? ' • Đã ẩn' : ''}',
                          ),
                          trailing: PopupMenuButton<String>(
                            tooltip: 'Thao tác chuyên đề',
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.more_vert),
                            onSelected: (action) {
                              switch (action) {
                                case 'edit':
                                  _editTopic(topic);
                                  break;
                                case 'hide':
                                  _deactivate(topic);
                                  break;
                                case 'show':
                                  _setTopicStatus(topic, 1);
                                  break;
                                case 'delete':
                                  _deleteTopic(topic);
                                  break;
                              }
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Text('Chỉnh sửa'),
                              ),
                              if (topic.status != 0)
                                const PopupMenuItem(
                                  value: 'hide',
                                  child: Text('Ẩn chuyên đề'),
                                )
                              else
                                const PopupMenuItem(
                                  value: 'show',
                                  child: Text('Hiện chuyên đề'),
                                ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Xóa chuyên đề'),
                              ),
                            ],
                          ),
                          onTap: () {
                            AdminContentDraft.topic = topic;
                            AdminContentDraft.difficulty = null;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CauHoi06DanhSachCauHoi(),
                              ),
                            ).then((_) {
                              if (mounted) {
                                setState(() {
                                  _reload();
                                });
                              }
                            });
                          },
                        ),
                      );
                    },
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
