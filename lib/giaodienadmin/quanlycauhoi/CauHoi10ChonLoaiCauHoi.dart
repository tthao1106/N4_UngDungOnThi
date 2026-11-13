import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi11ThemCauHoiNhieuLuaChon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi12ThemCauHoiDungSai.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi13ThemCauHoiTraLoiNgan.dart';

class CauHoi10ChonLoaiCauHoi extends StatefulWidget {
  const CauHoi10ChonLoaiCauHoi({super.key});

  @override
  State<CauHoi10ChonLoaiCauHoi> createState() => _CauHoi10ChonLoaiCauHoiState();
}

class _CauHoi10ChonLoaiCauHoiState extends State<CauHoi10ChonLoaiCauHoi> {
  @override
  void initState() {
    super.initState();
    AdminContentDraft.question = null;
  }

  Future<void> _open(Widget page) async {
    final questionId = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
    if (questionId != null && mounted) {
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
                  'Chọn loại câu hỏi',
                  style: TextStyle(
                    color: Color(0xFF072C56),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          if (AdminContentDraft.subject != null ||
              AdminContentDraft.topic != null) ...[
            Padding(
              padding: const EdgeInsets.only(left: 12, top: 8, bottom: 18),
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
          ] else
            const SizedBox(height: 18),
          const Padding(
            padding: EdgeInsets.only(left: 8, bottom: 12),
            child: Text(
              'Chọn dạng câu hỏi muốn thêm',
              style: TextStyle(
                color: Color(0xFF072C56),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _typeCard(
            title: 'Nhiều lựa chọn',
            description: 'Nhập các phương án và chọn một đáp án đúng.',
            abbreviation: 'A–D',
            color: const Color(0xFFDBE6FB),
            onTap: () => _open(const CauHoi11ThemCauHoiNhieuLuaChon()),
          ),
          const SizedBox(height: 12),
          _typeCard(
            title: 'Đúng sai',
            description: 'Nhập đề dẫn và bốn ý, chọn Đúng hoặc Sai cho từng ý.',
            abbreviation: 'Đ/S',
            color: const Color(0xFFD4E8D1),
            onTap: () => _open(const CauHoi12ThemCauHoiDungSai()),
          ),
          const SizedBox(height: 12),
          _typeCard(
            title: 'Trả lời ngắn',
            description: 'Nhập câu hỏi và đáp án dạng số tối đa bốn ký tự.',
            abbreviation: '123',
            color: const Color(0xFFFDE8CF),
            onTap: () => _open(const CauHoi13ThemCauHoiTraLoiNgan()),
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
