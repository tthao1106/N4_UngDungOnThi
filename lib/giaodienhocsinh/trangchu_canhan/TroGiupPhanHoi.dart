
import 'package:flutter/material.dart';

class TroGiupPhanHoi extends StatefulWidget {
  const TroGiupPhanHoi({super.key});

  @override
  TroGiupPhanHoiState createState() =>
      TroGiupPhanHoiState();
}

class TroGiupPhanHoiState
    extends State<TroGiupPhanHoi> {
  final _formKey = GlobalKey<FormState>();
  final _message = TextEditingController();

  String _category = 'Góp ý giao diện';

  final Map<String, String> _faqs = {
    'Làm thế nào để bắt đầu ôn tập?':
        'Vào Trang chủ, chọn Ôn tập và chọn môn học.',
    'Làm sao để xem lịch học?':
        'Mở mục Lịch học để xem và quản lý lịch.',
    'Làm sao để dùng chế độ tập trung?':
        'Chọn Chế độ tập trung, chọn môn và tạo phiên học.',
    'Tôi có thể xem kết quả bài thi ở đâu?':
        'Sau khi hoàn thành bài thi, mở màn hình kết quả.',
    'Làm sao để chỉnh sửa thông tin cá nhân?':
        'Vào Cá nhân, chọn Chỉnh sửa hồ sơ.',
  };

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Phản hồi đã được soạn'),
        content: const Text(
          'Nội dung phản hồi hợp lệ. '
          'Ứng dụng chưa kết nối dịch vụ tiếp nhận, '
          'nên phản hồi chưa được gửi đi.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Đã hiểu'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFD),
      appBar: AppBar(
        title: const Text(
          'Trợ giúp & Phản hồi',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 19,
          ),
        ),
        backgroundColor: const Color(0xFFF8FAFD),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(19),
        children: [
          Container(
            padding: const EdgeInsets.all(23),
            decoration: BoxDecoration(
              color: const Color(0xFFD9F1E8),
              borderRadius: BorderRadius.circular(23),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.support_agent_rounded,
                  size: 43,
                  color: Color(0xFF438E82),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Chúng mình có thể\ngiúp gì cho bạn?',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 27),
          const Text(
            'Câu hỏi thường gặp',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          ..._faqs.entries.map(
            (entry) => Card(
              color: Colors.white,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ExpansionTile(
                title: Text(
                  entry.key,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(
                  16, 0, 16, 18,
                ),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      entry.value,
                      style: const TextStyle(
                        color: Color(0xFF7E8999),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Gửi phản hồi',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(21),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _category,
                    decoration: const InputDecoration(
                      labelText: 'Loại phản hồi',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      'Góp ý giao diện',
                      'Báo lỗi ứng dụng',
                      'Đề xuất tính năng',
                      'Khác',
                    ].map((value) {
                      return DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _category = value);
                      }
                    },
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    controller: _message,
                    maxLines: 5,
                    maxLength: 1000,
                    decoration: const InputDecoration(
                      hintText:
                          'Nhập nội dung phản hồi của bạn...',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if ((value ?? '').trim().length < 10) {
                        return 'Vui lòng nhập ít nhất 10 ký tự';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton.icon(
                      onPressed: _submit,
                      style: FilledButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF438E82),
                      ),
                      icon: const Icon(Icons.send_rounded),
                      label: const Text(
                        'Kiểm tra phản hồi',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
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
}
