import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi19NguVanThemCauHoiDocHieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi20NguVanThemCauHoiViet.dart';

class CauHoi17NguVanChonLoaiCauHoi extends StatelessWidget {
  const CauHoi17NguVanChonLoaiCauHoi({super.key});

  Future<void> _open(BuildContext context, Widget page) async {
    final questionId = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
    if (questionId != null && context.mounted) {
      Navigator.pop(context, questionId);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF6F4F0),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(Icons.arrow_back),
                color: const Color(0xFF072C56),
              ),
              const Expanded(
                child: Text(
                  'Thêm câu hỏi Ngữ văn',
                  style: TextStyle(
                    color: Color(0xFF072C56),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
            child: Text(
              [
                    AdminContentDraft.subject?.name,
                    AdminContentDraft.topic?.name,
                    AdminContentDraft.difficulty,
                  ]
                  .whereType<String>()
                  .where((value) => value.isNotEmpty)
                  .join(' › '),
              style: const TextStyle(
                color: Color(0xFF144497),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 8, bottom: 12),
            child: Text(
              'Chọn loại câu hỏi muốn thêm',
              style: TextStyle(
                color: Color(0xFF072C56),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _typeCard(
            title: 'Đọc hiểu',
            description:
                'Nhập ngữ liệu, tác giả/tác phẩm và các câu hỏi nhỏ theo mức độ.',
            abbreviation: 'ĐH',
            color: const Color(0xFFF6E4F6),
            onTap: () =>
                _open(context, const CauHoi19NguVanThemCauHoiDocHieu()),
          ),
          const SizedBox(height: 12),
          _typeCard(
            title: 'Viết',
            description:
                'Tạo đề nghị luận xã hội hoặc nghị luận văn học kèm barem chấm.',
            abbreviation: 'V',
            color: const Color(0xFFD6F0F0),
            onTap: () => _open(context, const CauHoi20NguVanThemCauHoiViet()),
          ),
        ],
      ),
    ),
  );

  Widget _typeCard({
    required String title,
    required String description,
    required String abbreviation,
    required Color color,
    required VoidCallback onTap,
  }) => Card(
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Text(
                abbreviation,
                style: const TextStyle(
                  color: Color(0xFF072C56),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF072C56),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Color(0xFF144497),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF0A3694)),
          ],
        ),
      ),
    ),
  );
}
