import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/StudentMaterialStore.dart';

class TaiLieuDaLuu extends StatefulWidget {
  final bool embedded;

  const TaiLieuDaLuu({super.key, this.embedded = false});

  @override
  State<TaiLieuDaLuu> createState() => TaiLieuDaLuuState();
}

class TaiLieuDaLuuState extends State<TaiLieuDaLuu> {
  String _selectedType = 'Tất cả';
  String _search = '';
  late Future<void> _savedLoad;

  @override
  void initState() {
    super.initState();
    _savedLoad = StudentMaterialStore.loadSavedDocuments();
  }

  Future<void> _reloadSaved() async {
    setState(() => _savedLoad = StudentMaterialStore.loadSavedDocuments());
    await _savedLoad;
  }

  Future<void> _remove(StudentMaterial document) async {
    try {
      await StudentMaterialStore.toggleSaved(document);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đã bỏ lưu tài liệu.')));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không bỏ lưu được tài liệu: $error')),
      );
    }
  }

  Future<void> _openFile(StudentMaterial document) async {
    if (document.filePath.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tài liệu chưa có tệp đính kèm.')),
      );
      return;
    }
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

  void _view(StudentMaterial document) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                document.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${document.fileType} • '
                '${document.scopeType.toUpperCase() == 'SCHOOL' ? document.schoolName : 'Tài liệu hệ thống'}',
                style: const TextStyle(
                  color: Color(0xFF438E82),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                document.description.isEmpty
                    ? 'Chưa có mô tả cho tài liệu này.'
                    : document.description,
                style: const TextStyle(height: 1.6, fontSize: 15),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: document.filePath.isEmpty
                      ? null
                      : () => _openFile(document),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Mở tài liệu'),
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
    const types = ['Tất cả', 'PDF', 'Video', 'Tài liệu'];

    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: const Color(0xFFF8FAFD),
      ),
      appBar: widget.embedded
          ? null
          : AppBar(
              title: const Text(
                'Tài liệu đã lưu',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              backgroundColor: const Color(0xFFF8FAFD),
              surfaceTintColor: Colors.transparent,
            ),
      body: FutureBuilder<void>(
        future: _savedLoad,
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
                      'Không tải được tài liệu đã lưu: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _reloadSaved,
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            );
          }

          return ValueListenableBuilder<List<StudentMaterial>>(
            valueListenable: StudentMaterialStore.savedDocuments,
            builder: (context, savedDocuments, _) {
              final query = _search.trim().toLowerCase();
              final visible = savedDocuments.where((document) {
                final matchesType =
                    _selectedType == 'Tất cả' ||
                    document.fileType == _selectedType;
                final matchesSearch =
                    document.name.toLowerCase().contains(query) ||
                    document.description.toLowerCase().contains(query);
                return matchesType && matchesSearch;
              }).toList();

              return RefreshIndicator(
                onRefresh: _reloadSaved,
                child: ListView(
                  padding: const EdgeInsets.all(18),
                  children: [
                    TextField(
                      onChanged: (value) => setState(() => _search = value),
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
                        children: types.map((type) {
                          final selected = _selectedType == type;
                          return Padding(
                            padding: const EdgeInsets.only(right: 9),
                            child: ChoiceChip(
                              label: Text(type),
                              selected: selected,
                              selectedColor: const Color(0xFFD9F1E8),
                              onSelected: (_) =>
                                  setState(() => _selectedType = type),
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
                        child: Center(child: Text('Chưa có tài liệu đã lưu.')),
                      ),
                    ...visible.map((document) {
                      final tint = document.fileType == 'PDF'
                          ? const Color(0xFFFFE7E7)
                          : document.fileType == 'Video'
                          ? const Color(0xFFE7DEFA)
                          : const Color(0xFFDCECFB);
                      final icon = document.fileType == 'PDF'
                          ? Icons.picture_as_pdf_rounded
                          : document.fileType == 'Video'
                          ? Icons.play_circle_outline
                          : Icons.description_outlined;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: StudentTheme.surface(context),
                          borderRadius: BorderRadius.circular(19),
                          border: Border.all(color: const Color(0xFFEDF0F5)),
                        ),
                        child: ListTile(
                          onTap: () => _view(document),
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
                            child: Icon(icon, color: const Color(0xFF30394B)),
                          ),
                          title: Text(
                            document.name,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          subtitle: Text(
                            '${document.fileType} • '
                            '${document.scopeType.toUpperCase() == 'SCHOOL' ? document.schoolName : 'Tài liệu hệ thống'}',
                            style: const TextStyle(
                              color: Color(0xFF7E8999),
                              fontSize: 12,
                            ),
                          ),
                          trailing: IconButton(
                            tooltip: 'Bỏ lưu',
                            onPressed: () => _remove(document),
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
            },
          );
        },
      ),
    );
  }
}
