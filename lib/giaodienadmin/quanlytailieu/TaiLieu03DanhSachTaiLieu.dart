import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu04ThemTaiLieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu05ChiTietTaiLieu.dart';

class TaiLieu03DanhSachTaiLieu extends StatefulWidget {
  const TaiLieu03DanhSachTaiLieu({super.key});

  @override
  State<TaiLieu03DanhSachTaiLieu> createState() =>
      _TaiLieu03DanhSachTaiLieuState();
}

class _TaiLieu03DanhSachTaiLieuState extends State<TaiLieu03DanhSachTaiLieu> {
  late Future<List<AdminMaterial>> _materials;
  String _query = '';
  String _type = 'Tất cả';

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() => _materials = AdminContentRepository.materials();

  Future<void> _openForm() async {
    AdminContentDraft.material = null;
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const TaiLieu04ThemTaiLieu()),
    );
    if (mounted) setState(_reload);
  }

  Future<void> _openDetail(AdminMaterial material) async {
    AdminContentDraft.material = material;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => const TaiLieu05ChiTietTaiLieu()),
    );
    if (mounted) setState(_reload);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: adminBackground,
      floatingActionButton: FloatingActionButton(
        backgroundColor: adminBlue,
        onPressed: _openForm,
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
                  adminPageHeader(context, 'Tài liệu chung', showBack: false),
                  TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      hintText: 'Tìm kiếm tài liệu...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final type in const [
                          'Tất cả',
                          'PDF',
                          'Video',
                          'Tài liệu',
                        ])
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(type),
                              selected: _type == type,
                              onSelected: (_) => setState(() => _type = type),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: FutureBuilder<List<AdminMaterial>>(
                future: _materials,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return adminLoading();
                  }
                  if (snapshot.hasError) {
                    return adminLoadError(
                      'Không tải được danh sách tài liệu: ${snapshot.error}',
                      () => setState(_reload),
                    );
                  }
                  final all = snapshot.data ?? const <AdminMaterial>[];
                  final query = _query.trim().toLowerCase();
                  final visible = all.where((material) {
                    final matchesSearch =
                        query.isEmpty ||
                        material.name.toLowerCase().contains(query) ||
                        material.description.toLowerCase().contains(query);
                    final matchesType = switch (_type) {
                      'PDF' => material.fileType == 'PDF',
                      'Video' => material.fileType == 'Video',
                      'Tài liệu' =>
                        material.fileType != 'PDF' &&
                            material.fileType != 'Video',
                      _ => true,
                    };
                    return matchesSearch && matchesType;
                  }).toList();
                  if (all.isEmpty) return adminEmpty('Chưa có tài liệu nào.');
                  if (visible.isEmpty) {
                    return adminEmpty('Không tìm thấy tài liệu phù hợp.');
                  }
                  return RefreshIndicator(
                    onRefresh: () async => setState(_reload),
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(15, 4, 15, 90),
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final material = visible[index];
                        return Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(color: Colors.black),
                          ),
                          child: ListTile(
                            onTap: () => _openDetail(material),
                            leading: CircleAvatar(
                              backgroundColor: const Color(0xFFD9F0F4),
                              child: Icon(
                                material.fileType == 'PDF'
                                    ? Icons.picture_as_pdf_outlined
                                    : material.fileType == 'Video'
                                    ? Icons.play_circle_outline
                                    : Icons.description_outlined,
                                color: adminNavy,
                              ),
                            ),
                            title: Text(
                              material.name,
                              style: const TextStyle(
                                color: adminNavy,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${material.fileType} • ${formatAdminDate(material.updatedDate)}\n'
                              '${material.scopeType == 'SCHOOL' ? material.schoolName : 'Tài liệu chung'}',
                            ),
                            isThreeLine: true,
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: Color(0xFF0A3694),
                            ),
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
}
