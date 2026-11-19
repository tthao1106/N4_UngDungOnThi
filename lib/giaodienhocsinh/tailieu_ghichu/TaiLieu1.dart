
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'TaiLieuData.dart';
import 'GhiChu.dart';

class TaiLieu1 extends StatefulWidget {
  final String initialSubject;
  final TaiLieuItem? openDocument;

  const TaiLieu1({
    super.key,
    this.initialSubject = 'Tất cả',
    this.openDocument,
  });

  @override
  TaiLieu1State createState() => TaiLieu1State();
}

class TaiLieu1State extends State<TaiLieu1> {
  late String selectedSubject;
  String search = '';

  final subjects = const [
    'Tất cả',
    'Toán học',
    'Vật lý',
    'Hóa học',
    'Ngữ văn',
    'Tin học',
    'Ngoại ngữ',
  ];

  @override
  void initState() {
    super.initState();
    selectedSubject = widget.initialSubject;

    if (widget.openDocument != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showDocument(widget.openDocument!);
      });
    }
  }

  void _showDocument(TaiLieuItem doc) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(backgroundColor: StudentTheme.background(context, light: TLColors.background),
          appBar: AppBar(
            backgroundColor: StudentTheme.surface(context),
            surfaceTintColor: Colors.transparent,
            title: const Text(
              'Chi tiết tài liệu',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: TLColors.card(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: TLColors.lightPink,
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Icon(
                          doc.icon,
                          color: TLColors.darkPink,
                          size: 34,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        doc.title,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          color: TLColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${doc.subject} • ${doc.type}',
                        style: const TextStyle(
                          color: TLColors.muted,
                        ),
                      ),
                      const Divider(height: 35),
                      SelectableText(
                        doc.content,
                        style: const TextStyle(
                          height: 1.8,
                          fontSize: 15,
                          color: TLColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GhiChu(
                          initialTitle: doc.title,
                          initialSubject: doc.subject,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit_note_rounded),
                  label: const Text('Tạo ghi chú từ tài liệu'),
                  style: FilledButton.styleFrom(
                    backgroundColor: TLColors.pink,
                    padding: const EdgeInsets.all(15),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = TaiLieuStore.documents.where((doc) {
      final matchSubject = selectedSubject == 'Tất cả' ||
          doc.subject == selectedSubject;
      final q = search.trim().toLowerCase();
      final matchSearch =
          doc.title.toLowerCase().contains(q) ||
          doc.subject.toLowerCase().contains(q);
      return matchSubject && matchSearch;
    }).toList();

    return Scaffold(backgroundColor: StudentTheme.background(context, light: TLColors.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Kho tài liệu',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Ghi chú',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const GhiChu(),
              ),
            ),
            icon: const Icon(
              Icons.edit_note_rounded,
              color: TLColors.darkPink,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
              child: TextField(
                onChanged: (value) {
                  setState(() => search = value);
                },
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm tài liệu...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: TLColors.darkPink,
                  ),
                  filled: true,
                  fillColor: StudentTheme.surface(context),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 55,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 6,
                ),
                itemCount: subjects.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final subject = subjects[index];
                  final selected = selectedSubject == subject;

                  return ChoiceChip(
                    label: Text(subject),
                    selected: selected,
                    selectedColor: TLColors.lightPink,
                    backgroundColor: StudentTheme.surface(context),
                    side: BorderSide(
                      color: selected
                          ? TLColors.pink
                          : const Color(0xFFF0E1E6),
                    ),
                    labelStyle: TextStyle(
                      color: selected
                          ? TLColors.darkPink
                          : TLColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                    onSelected: (_) {
                      setState(() => selectedSubject = subject);
                    },
                  );
                },
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 25),
                children: [
                  Text(
                    '${filtered.length} tài liệu',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      color: TLColors.ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (filtered.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Center(
                        child: Text(
                          'Không tìm thấy tài liệu phù hợp.',
                          style: TextStyle(color: TLColors.muted),
                        ),
                      ),
                    ),
                  for (final doc in filtered)
                    InkWell(
                      onTap: () => _showDocument(doc),
                      borderRadius: BorderRadius.circular(19),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 13),
                        padding: const EdgeInsets.all(17),
                        decoration: TLColors.card(),
                        child: Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: TLColors.lightPink,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Icon(
                                doc.icon,
                                color: TLColors.darkPink,
                                size: 27,
                              ),
                            ),
                            const SizedBox(width: 13),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    doc.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                      color: TLColors.ink,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    '${doc.subject} • ${doc.type}',
                                    style: const TextStyle(
                                      color: TLColors.muted,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: TLColors.pink,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
