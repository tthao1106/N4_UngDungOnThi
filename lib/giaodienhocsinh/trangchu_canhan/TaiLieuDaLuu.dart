
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class SavedDocument {
  final String title;
  final String subject;
  final String type;
  final String description;

  SavedDocument({
    required this.title,
    required this.subject,
    required this.type,
    required this.description,
  });
}

class TaiLieuDaLuu extends StatefulWidget {
  const TaiLieuDaLuu({super.key});

  @override
  TaiLieuDaLuuState createState() =>
      TaiLieuDaLuuState();
}

class TaiLieuDaLuuState extends State<TaiLieuDaLuu> {
  String _selectedType = 'Tất cả';
  String _search = '';

  final List<SavedDocument> _documents = [
    SavedDocument(
      title: 'Công thức đạo hàm',
      subject: 'Toán',
      type: 'PDF',
      description:
          'Tổng hợp các công thức đạo hàm thường gặp.',
    ),
    SavedDocument(
      title: 'Tổng hợp từ vựng Unit 1',
      subject: 'Tiếng Anh',
      type: 'Ghi chú',
      description:
          'Các từ vựng và ví dụ luyện tập.',
    ),
    SavedDocument(
      title: 'Dàn ý nghị luận xã hội',
      subject: 'Ngữ văn',
      type: 'PDF',
      description:
          'Hướng dẫn lập dàn ý bài nghị luận xã hội.',
    ),
    SavedDocument(
      title: 'Bài tập khảo sát hàm số',
      subject: 'Toán',
      type: 'Bài tập',
      description:
          'Bộ bài tập luyện kỹ năng khảo sát hàm số.',
    ),
  ];

  void _view(SavedDocument document) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                document.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${document.subject} • ${document.type}',
                style: const TextStyle(
                  color: Color(0xFF438E82),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                document.description,
                style: const TextStyle(
                  height: 1.6,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Đây là nội dung mô tả mẫu. '
                'File PDF hoặc ghi chú gốc chưa được liên kết.',
                style: TextStyle(
                  color: Color(0xFF7E8999),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _documents.where((doc) {
      final matchesType = _selectedType == 'Tất cả' ||
          doc.type == _selectedType;

      final keyword = _search.toLowerCase();

      final matchesSearch =
          doc.title.toLowerCase().contains(keyword) ||
          doc.subject.toLowerCase().contains(keyword);

      return matchesType && matchesSearch;
    }).toList();

    return Scaffold(backgroundColor: StudentTheme.background(context, light: const Color(0xFFF8FAFD)),
      appBar: AppBar(
        title: const Text(
          'Tài liệu đã lưu',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: const Color(0xFFF8FAFD),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          TextField(
            onChanged: (value) {
              setState(() => _search = value.trim());
            },
            decoration: InputDecoration(
              hintText: 'Tìm tài liệu...',
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: Color(0xFF438E82),
              ),
              filled: true,
              fillColor: StudentTheme.surface(context),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(17),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                'Tất cả',
                'PDF',
                'Ghi chú',
                'Bài tập',
              ].map((type) {
                final selected = _selectedType == type;

                return Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: ChoiceChip(
                    label: Text(type),
                    selected: selected,
                    selectedColor: const Color(0xFFD9F1E8),
                    onSelected: (_) {
                      setState(() => _selectedType = type);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 23),
          Text(
            '${visible.length} tài liệu',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 13),
          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.all(45),
              child: Center(
                child: Text(
                  'Không tìm thấy tài liệu phù hợp',
                ),
              ),
            ),
          ...visible.map((doc) {
            final tint = doc.type == 'PDF'
                ? const Color(0xFFFFE7E7)
                : doc.type == 'Ghi chú'
                    ? const Color(0xFFE7DEFA)
                    : const Color(0xFFDCECFB);

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(19),
                border: Border.all(
                  color: const Color(0xFFEDF0F5),
                ),
              ),
              child: ListTile(
                onTap: () => _view(doc),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 10,
                ),
                leading: Container(
                  width: 49,
                  height: 49,
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    doc.type == 'PDF'
                        ? Icons.picture_as_pdf_rounded
                        : doc.type == 'Ghi chú'
                            ? Icons.note_alt_rounded
                            : Icons.assignment_rounded,
                    color: const Color(0xFF30394B),
                  ),
                ),
                title: Text(
                  doc.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(
                  '${doc.subject} • ${doc.type}',
                  style: const TextStyle(
                    color: Color(0xFF7E8999),
                    fontSize: 12,
                  ),
                ),
                trailing: IconButton(
                  tooltip: 'Bỏ lưu',
                  onPressed: () {
                    setState(() => _documents.remove(doc));
                  },
                  icon: const Icon(
                    Icons.bookmark_remove_outlined,
                    color: Color(0xFFC47777),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
