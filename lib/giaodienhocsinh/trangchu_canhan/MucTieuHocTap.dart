import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class MucTieuHocTap extends StatefulWidget {
  const MucTieuHocTap({super.key});

  @override
  State<MucTieuHocTap> createState() => MucTieuHocTapState();
}

class MucTieuHocTapState extends State<MucTieuHocTap> {
  static const Color pink = Color(0xFFEF5DA8);
  static const Color ink = Color(0xFF17233C);

  final List<Map<String, dynamic>> _goals = [
    {
      'title': 'Đạt 8.0 điểm môn Toán',
      'description': 'Ôn tập và luyện đề mỗi ngày',
      'completed': false,
    },
    {
      'title': 'Học 20 từ vựng tiếng Anh mỗi ngày',
      'description': 'Duy trì thói quen học tập',
      'completed': false,
    },
  ];

  Future<void> _addGoal() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const _AddGoalDialog(),
    );

    if (!mounted || result == null) return;

    setState(() {
      _goals.insert(0, {
        'title': result['title']!,
        'description': result['description']!,
        'completed': false,
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thêm mục tiêu thành công!'),
        backgroundColor: Color(0xFF438E82),
      ),
    );
  }

  void _deleteGoal(int index) {
    setState(() {
      _goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final completed = _goals.where((goal) => goal['completed'] == true).length;

    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: const Color(0xFFFFF9FC),
      ),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Mục tiêu học tập',
          style: TextStyle(color: ink, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addGoal,
        backgroundColor: pink,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Thêm mục tiêu'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 100),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFDCEB), Color(0xFFF3E9FF)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mục tiêu của tôi 🎯',
                    style: TextStyle(
                      color: ink,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Đã hoàn thành $completed/${_goals.length} mục tiêu',
                    style: const TextStyle(color: ink, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: _goals.isEmpty ? 0 : completed / _goals.length,
                    minHeight: 9,
                    borderRadius: BorderRadius.circular(8),
                    backgroundColor: StudentTheme.surface(context),
                    valueColor: const AlwaysStoppedAnimation<Color>(pink),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Danh sách mục tiêu',
              style: TextStyle(
                color: ink,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            if (_goals.isEmpty)
              const Padding(
                padding: EdgeInsets.all(30),
                child: Center(
                  child: Text(
                    'Chưa có mục tiêu nào.\n'
                    'Nhấn "Thêm mục tiêu" để bắt đầu!',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ...List.generate(_goals.length, (index) {
              final goal = _goals[index];
              final done = goal['completed'] == true;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: const Color(0xFFF5E2EC)),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: done,
                      activeColor: pink,
                      onChanged: (value) {
                        setState(() {
                          goal['completed'] = value ?? false;
                        });
                      },
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            goal['title'] as String,
                            style: TextStyle(
                              color: ink,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              decoration: done
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          if ((goal['description'] as String).isNotEmpty) ...[
                            const SizedBox(height: 5),
                            Text(
                              goal['description'] as String,
                              style: const TextStyle(
                                color: Color(0xFF7B8494),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _deleteGoal(index),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _AddGoalDialog extends StatefulWidget {
  const _AddGoalDialog();

  @override
  State<_AddGoalDialog> createState() => _AddGoalDialogState();
}

class _AddGoalDialogState extends State<_AddGoalDialog> {
  static const Color ink = Color(0xFF17233C);

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'title': _titleController.text.trim(),
      'description': _descriptionController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text(
        'Thêm mục tiêu mới',
        style: TextStyle(color: ink, fontWeight: FontWeight.bold),
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Tên mục tiêu',
                hintText: 'Ví dụ: Đạt 9 điểm môn Toán',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập tên mục tiêu';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Mô tả',
                hintText: 'Nhập kế hoạch thực hiện',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(foregroundColor: const Color(0xFF667085)),
          child: const Text('Hủy'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4587E0),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text('Lưu mục tiêu'),
        ),
      ],
    );
  }
}
