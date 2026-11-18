import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';

class CaNhan05NhatKyHoatDong extends StatefulWidget {
  const CaNhan05NhatKyHoatDong({super.key});

  @override
  State<CaNhan05NhatKyHoatDong> createState() =>
      _CaNhan05NhatKyHoatDongState();
}

class _CaNhan05NhatKyHoatDongState extends State<CaNhan05NhatKyHoatDong> {
  late Future<List<AdminActivity>> _activity;
  String _filter = 'Tất cả';

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() => _activity = AdminContentRepository.activity();

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: adminBackground,
    appBar: AppBar(
      backgroundColor: adminBackground,
      title: const Text('Nhật ký hoạt động'),
    ),
    body: Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              for (final filter in const [
                'Tất cả',
                'Tài khoản',
                'Nội dung',
                'Hệ thống',
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: _filter == filter,
                    onSelected: (_) => setState(() => _filter = filter),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<AdminActivity>>(
            future: _activity,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return adminLoading();
              }
              if (snapshot.hasError) {
                return adminLoadError(
                  'Không tải được nhật ký hoạt động: ${snapshot.error}',
                  () => setState(_reload),
                );
              }
              final all = snapshot.data ?? const <AdminActivity>[];
              final filtered = all.where(_matches).toList();
              if (all.isEmpty) return adminEmpty('Chưa có hoạt động nào.');
              if (filtered.isEmpty) {
                return adminEmpty('Không có hoạt động trong nhóm này.');
              }
              return RefreshIndicator(
                onRefresh: () async => setState(_reload),
                child: ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    return Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: const Icon(
                          Icons.history,
                          color: Color(0xFF144497),
                        ),
                        title: Text(item.action),
                        subtitle: Text(
                          '${_tableLabel(item.table)} • ${_formatTime(item.time)}',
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
  );

  bool _matches(AdminActivity item) {
    if (_filter == 'Tất cả') return true;
    final table = item.table.toUpperCase();
    if (_filter == 'Tài khoản') return table == 'ACCOUNT';
    if (_filter == 'Nội dung') {
      return table == 'QUESTION' ||
          table == 'TOPIC' ||
          table == 'STUDY_MATERIAL' ||
          table == 'NOTIFICATION';
    }
    return table == 'SCHOOL' || table == 'SYSTEM';
  }

  String _tableLabel(String table) => switch (table.toUpperCase()) {
    'ACCOUNT' => 'Tài khoản',
    'SCHOOL' => 'Trường học',
    'QUESTION' => 'Câu hỏi',
    'TOPIC' => 'Chuyên đề',
    'STUDY_MATERIAL' => 'Tài liệu',
    'NOTIFICATION' => 'Thông báo',
    _ => table.isEmpty ? 'Khác' : table,
  };

  String _formatTime(DateTime? time) {
    if (time == null) return 'Không có thời gian';
    final local = time.toLocal();
    return '${formatAdminDate(local)} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }
}
