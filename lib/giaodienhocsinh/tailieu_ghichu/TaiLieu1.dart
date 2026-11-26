import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'StudentMaterialStore.dart';
import 'GhiChu.dart';
import 'TaiLieuData.dart' show TLColors;

class TaiLieu1 extends StatefulWidget {
  final StudentMaterial? openDocument;

  const TaiLieu1({super.key, this.openDocument});

  @override
  State<TaiLieu1> createState() => TaiLieu1State();
}

class TaiLieu1State extends State<TaiLieu1> {
  String selectedType = 'Tất cả';
  String search = '';
  late Future<void> _documentsLoad;

  @override
  void initState() {
    super.initState();
    _documentsLoad = StudentMaterialStore.loadDocuments();

    if (widget.openDocument != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showDocument(widget.openDocument!);
      });
    }
  }

  Future<void> _reloadDocuments() async {
    setState(() => _documentsLoad = StudentMaterialStore.loadDocuments());
    await _documentsLoad;
  }

  Future<void> _showDocument(StudentMaterial doc) async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: StudentTheme.background(
            context,
            light: TLColors.background,
          ),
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
                          doc.fileType == 'PDF'
                              ? Icons.picture_as_pdf_outlined
                              : doc.fileType == 'Video'
                              ? Icons.play_circle_outline
                              : Icons.description_outlined,
                          color: TLColors.darkPink,
                          size: 34,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        doc.name,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          color: TLColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${doc.fileType} • '
                        '${doc.scopeType.toUpperCase() == 'SCHOOL' ? doc.schoolName : 'Tài liệu hệ thống'}',
                        style: const TextStyle(color: TLColors.muted),
                      ),
                      const Divider(height: 35),
                      Text(
                        doc.description.isEmpty
                            ? 'Chưa có mô tả cho tài liệu này.'
                            : doc.description,
                        style: const TextStyle(height: 1.8, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: doc.filePath.isEmpty ? null : () => _openFile(doc),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: const Text('Mở tài liệu'),
                  style: FilledButton.styleFrom(
                    backgroundColor: TLColors.pink,
                    padding: const EdgeInsets.all(15),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () => _toggleSaved(doc),
                  icon: ValueListenableBuilder<List<StudentMaterial>>(
                    valueListenable: StudentMaterialStore.savedDocuments,
                    builder: (context, saved, _) => Icon(
                      saved.any((item) => item.id == doc.id)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                    ),
                  ),
                  label: const Text('Lưu vào Tài liệu của tôi'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GhiChu(
                          initialTitle: doc.name,
                          initialSubject: doc.fileType,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit_note_rounded),
                  label: const Text('Tạo ghi chú từ tài liệu'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _toggleSaved(StudentMaterial document) async {
    try {
      final saved = await StudentMaterialStore.toggleSaved(document);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved ? 'Đã lưu vào Tài liệu của tôi.' : 'Đã bỏ lưu tài liệu.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không lưu được tài liệu: $error')),
      );
    }
  }

  Future<void> _openFile(StudentMaterial document) async {
    try {
      final opened = await launchUrl(
        ApiService.resolveUri(document.filePath),
        mode: LaunchMode.externalApplication,
      );
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không mở được tệp tài liệu.')),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Không mở được tài liệu: $error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: TLColors.background,
      ),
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
              MaterialPageRoute(builder: (_) => const GhiChu()),
            ),
            icon: const Icon(Icons.edit_note_rounded, color: TLColors.darkPink),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<void>(
          future: _documentsLoad,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Không tải được tài liệu: ${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _reloadDocuments,
                        child: const Text('Thử lại'),
                      ),
                    ],
                  ),
                ),
              );
            }

            return ValueListenableBuilder<List<StudentMaterial>>(
              valueListenable: StudentMaterialStore.documents,
              builder: (context, documents, _) {
                final query = search.trim().toLowerCase();
                final filtered = documents.where((document) {
                  final matchesType =
                      selectedType == 'Tất cả' ||
                      document.fileType == selectedType;
                  final matchesSearch =
                      document.name.toLowerCase().contains(query) ||
                      document.description.toLowerCase().contains(query);
                  return matchesType && matchesSearch;
                }).toList();
                const types = ['Tất cả', 'PDF', 'Video', 'Tài liệu'];

                return RefreshIndicator(
                  onRefresh: _reloadDocuments,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
                    children: [
                      TextField(
                        onChanged: (value) => setState(() => search = value),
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
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 55,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          itemCount: types.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final type = types[index];
                            final selected = selectedType == type;
                            return ChoiceChip(
                              label: Text(type),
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
                              onSelected: (_) =>
                                  setState(() => selectedType = type),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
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
                                    doc.fileType == 'PDF'
                                        ? Icons.picture_as_pdf_outlined
                                        : doc.fileType == 'Video'
                                        ? Icons.play_circle_outline
                                        : Icons.description_outlined,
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
                                        doc.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                          color: TLColors.ink,
                                        ),
                                      ),
                                      const SizedBox(height: 7),
                                      Text(
                                        '${doc.fileType} • '
                                        '${doc.scopeType.toUpperCase() == 'SCHOOL' ? doc.schoolName : 'Tài liệu hệ thống'}',
                                        style: const TextStyle(
                                          color: TLColors.muted,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                ValueListenableBuilder<List<StudentMaterial>>(
                                  valueListenable:
                                      StudentMaterialStore.savedDocuments,
                                  builder: (context, saved, _) {
                                    final isSaved = saved.any(
                                      (item) => item.id == doc.id,
                                    );
                                    return IconButton(
                                      tooltip: isSaved
                                          ? 'Bỏ lưu'
                                          : 'Lưu tài liệu',
                                      onPressed: () => _toggleSaved(doc),
                                      icon: Icon(
                                        isSaved
                                            ? Icons.bookmark
                                            : Icons.bookmark_border,
                                        color: TLColors.darkPink,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
