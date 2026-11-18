import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi02DanhSachChuyenDe.dart';

class CauHoi01DanhSachMonHoc extends StatefulWidget {
  const CauHoi01DanhSachMonHoc({super.key});

  @override
  State<CauHoi01DanhSachMonHoc> createState() => _CauHoi01DanhSachMonHocState();
}

class _CauHoi01DanhSachMonHocState extends State<CauHoi01DanhSachMonHoc> {
  late Future<List<AdminSubject>> _subjects;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() => _subjects = AdminContentRepository.subjects();

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: adminBackground,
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
                adminPageHeader(context, 'Quản lý câu hỏi', showBack: false),
                TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Tìm kiếm môn học...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<AdminSubject>>(
              future: _subjects,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return adminLoading();
                }
                if (snapshot.hasError) {
                  return adminLoadError(
                    'Không tải được danh sách môn học: ${snapshot.error}',
                    () => setState(_reload),
                  );
                }
                final subjects = snapshot.data ?? const <AdminSubject>[];
                final query = _query.trim().toLowerCase();
                final visible = subjects
                    .where(
                      (subject) => subject.name.toLowerCase().contains(query),
                    )
                    .toList();
                if (subjects.isEmpty) return adminEmpty('Chưa có môn học nào.');
                if (visible.isEmpty) {
                  return adminEmpty('Không tìm thấy môn học phù hợp.');
                }
                return RefreshIndicator(
                  onRefresh: () async => setState(_reload),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(15, 4, 15, 24),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final subject = visible[index];
                      final colors = [
                        const Color(0xFFF8EDED),
                        const Color(0xFFDFF0DC),
                        const Color(0xFFFDF7D6),
                        const Color(0xFFF6E4F6),
                        const Color(0xFFEEF1F7),
                      ];
                      return Card(
                        color: colors[index % colors.length],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(color: Colors.black),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Text(
                              subject.name.isEmpty
                                  ? '?'
                                  : subject.name.substring(0, 1),
                              style: const TextStyle(
                                color: adminNavy,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            subject.name,
                            style: const TextStyle(
                              color: adminNavy,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '${subject.questionCount} câu hỏi • ${subject.topicCount} chuyên đề',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            AdminContentDraft.subject = subject;
                            AdminContentDraft.topic = null;
                            AdminContentDraft.difficulty = null;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const CauHoi02DanhSachChuyenDe(),
                              ),
                            ).then((_) {
                              if (mounted) setState(_reload);
                            });
                          },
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
