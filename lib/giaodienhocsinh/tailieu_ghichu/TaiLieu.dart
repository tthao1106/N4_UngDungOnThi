import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/widgets/StudentBottomNav.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/GhiChu.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/TaiLieu1.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/StudentMaterialStore.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TaiLieuDaLuu.dart';

class TaiLieu extends StatefulWidget {
  const TaiLieu({super.key});

  @override
  State<TaiLieu> createState() => TaiLieuState();
}

class TaiLieuState extends State<TaiLieu> {
  static const Color pink = Color(0xFFEF5DA8);
  static const Color dark = Color(0xFF17233C);
  static const Color grey = Color(0xFF777777);

  String searchText = '';
  String selectedType = 'Tất cả';
  int _selectedPersonalSection = 0;
  late Future<void> _documentsLoad;

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _documentsLoad = StudentMaterialStore.loadDocuments();
  }

  Future<void> _reloadDocuments() async {
    setState(() => _documentsLoad = StudentMaterialStore.loadDocuments());
    await _documentsLoad;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  List<StudentMaterial> get filteredDocuments {
    return StudentMaterialStore.documents.value.where((document) {
      final keyword = searchText.toLowerCase().trim();
      final matchesSearch =
          document.name.toLowerCase().contains(keyword) ||
          document.description.toLowerCase().contains(keyword);
      final matchesType =
          selectedType == 'Tất cả' || document.fileType == selectedType;
      return matchesSearch && matchesType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: StudentTheme.background(
          context,
          light: const Color(0xFFFFFAFC),
        ),
        appBar: AppBar(
          backgroundColor: StudentTheme.surface(context),
          surfaceTintColor: Colors.transparent,
          title: const Text(
            'Thư viện học tập',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Tài liệu'),
              Tab(text: 'Cá nhân'),
            ],
          ),
        ),
        bottomNavigationBar: const StudentBottomNav(
          selected: StudentSection.documents,
        ),
        body: TabBarView(children: [_documentsTab(), _personalTab()]),
      ),
    );
  }

  Widget _documentsTab() {
    return FutureBuilder<void>(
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
                  const Text('Không tải được danh sách tài liệu.'),
                  const SizedBox(height: 8),
                  Text('${snapshot.error}', textAlign: TextAlign.center),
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
        return RefreshIndicator(
          onRefresh: _reloadDocuments,
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              _header(),
              const SizedBox(height: 20),
              _sectionTitle('Danh mục tài liệu'),
              const SizedBox(height: 14),
              _subjectFilters(),
              const SizedBox(height: 25),
              _sectionTitle('Tài liệu học tập'),
              const SizedBox(height: 14),
              _documentList(),
            ],
          ),
        );
      },
    );
  }

  Widget _personalTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              _personalSectionButton(
                index: 0,
                label: 'Đã lưu',
                icon: Icons.bookmark_outline,
              ),
              const SizedBox(width: 12),
              _personalSectionButton(
                index: 1,
                label: 'Ghi chú',
                icon: Icons.sticky_note_2_outlined,
              ),
            ],
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _selectedPersonalSection,
            children: const [
              TaiLieuDaLuu(embedded: true),
              GhiChu(embedded: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _personalSectionButton({
    required int index,
    required String label,
    required IconData icon,
  }) {
    final selected = _selectedPersonalSection == index;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? const Color(0xFFFFF1F6) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: selected ? pink : const Color(0xFFE5E7EB),
              width: selected ? 1.5 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _selectedPersonalSection = index),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 19, color: selected ? pink : grey),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: TextStyle(
                      color: selected ? pink : dark,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // HEADER VÀ THANH TÌM KIẾM
  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 25),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Color(0xFFF3EBEB)],
        ),
      ),
      child: Column(
        children: [
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Tìm kiếm tài liệu...',
              hintStyle: const TextStyle(color: grey, fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: grey),
              suffixIcon: searchText.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        searchController.clear();
                        setState(() {
                          searchText = '';
                        });
                      },
                    )
                  : null,
              filled: true,
              fillColor: StudentTheme.surface(context),
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFD6D6D6)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFD6D6D6)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: pink, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Text(
        title,
        style: const TextStyle(
          color: dark,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // BỘ LỌC MÔN HỌC
  Widget _subjectFilters() {
    const types = ['Tất cả', 'PDF', 'Video', 'Tài liệu'];

    return SizedBox(
      height: 43,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: types.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final type = types[index];
          final selected = selectedType == type;

          return InkWell(
            onTap: () {
              setState(() {
                selectedType = type;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFFFE5F0) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selected ? pink : const Color(0xFFE7E7E7),
                ),
              ),
              child: Text(
                type,
                style: TextStyle(
                  color: selected ? pink : grey,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // DANH SÁCH TÀI LIỆU
  Widget _documentList() {
    return ValueListenableBuilder<List<StudentMaterial>>(
      valueListenable: StudentMaterialStore.documents,
      builder: (context, _, _) {
        final list = filteredDocuments;
        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(35),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.search_off_outlined, size: 48, color: grey),
                  SizedBox(height: 12),
                  Text(
                    'Không tìm thấy tài liệu phù hợp',
                    style: TextStyle(color: grey, fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(children: list.map(_documentCard).toList()),
        );
      },
    );
  }

  Widget _documentCard(StudentMaterial document) {
    final color = const Color(0xFF4F7DD9);
    final icon = switch (document.fileType) {
      'PDF' => Icons.picture_as_pdf_outlined,
      'Video' => Icons.play_circle_outline,
      _ => Icons.description_outlined,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFECECEC)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _openPage(TaiLieu1(openDocument: document)),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 30, color: color),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document.name,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      document.description.isEmpty
                          ? document.fileType
                          : document.description,
                      style: const TextStyle(color: grey, fontSize: 12),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      document.scopeType.toUpperCase() == 'SCHOOL'
                          ? (document.schoolName.isEmpty
                                ? 'Tài liệu trường học'
                                : document.schoolName)
                          : 'Tài liệu hệ thống',
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              ValueListenableBuilder<List<StudentMaterial>>(
                valueListenable: StudentMaterialStore.savedDocuments,
                builder: (context, savedDocuments, _) {
                  final isSaved = savedDocuments.any(
                    (item) => item.id == document.id,
                  );
                  return IconButton(
                    tooltip: isSaved ? 'Bỏ lưu' : 'Lưu tài liệu',
                    onPressed: () async {
                      try {
                        final saved = await StudentMaterialStore.toggleSaved(
                          document,
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              saved
                                  ? 'Đã lưu vào Tài liệu của tôi.'
                                  : 'Đã bỏ lưu tài liệu.',
                            ),
                          ),
                        );
                      } catch (error) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Không lưu được tài liệu: $error'),
                          ),
                        );
                      }
                    },
                    icon: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color: isSaved ? pink : grey,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
