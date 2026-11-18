import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc05ThemTruongThongTinCoBan.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc09ChiTietTruong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc01DanhSach extends StatefulWidget {
  const TruongHoc01DanhSach({super.key});

  @override
  State<TruongHoc01DanhSach> createState() => _TruongHoc01DanhSachState();
}

class _TruongHoc01DanhSachState extends State<TruongHoc01DanhSach> {
  final TextEditingController _searchController = TextEditingController();
  List<SchoolRecord> _schools = [];
  bool _loading = true;
  String? _error;
  String _selectedStatus = 'Tất cả';
  bool _searchExpanded = false;

  @override
  void initState() {
    super.initState();
    _loadSchools();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadSchools() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final schools = await SchoolRepository.loadSchools();
      if (!mounted) return;
      setState(() {
        _schools = schools;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  Future<void> _openDetail(SchoolRecord school) async {
    SchoolDraft.selectedSchool = school;
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/admin/school-detail'),
        builder: (_) => const TruongHoc09ChiTietTruong(),
      ),
    );
    if (mounted) _loadSchools();
  }

  Future<void> _openCreate() async {
    SchoolDraft.beginCreate();
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/admin/school-create'),
        builder: (_) => const TruongHoc05ThemTruongThongTinCoBan(),
      ),
    );
    if (mounted) _loadSchools();
  }

  void _toggleSearch() {
    setState(() {
      _searchExpanded = !_searchExpanded;
      if (!_searchExpanded) _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleSchools = _schools.where((school) {
      if (_selectedStatus != 'Tất cả' &&
          school.statusLabel != _selectedStatus) {
        return false;
      }
      final query = _searchController.text.trim().toLowerCase();
      return query.isEmpty ||
          school.name.toLowerCase().contains(query) ||
          school.address.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Column(
          children: [
            const SchoolPageHeader(title: 'Quản lý trường học'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  if (_searchExpanded)
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: (_) => setState(() {}),
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: 'Tìm kiếm theo tên, địa chỉ...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: IconButton(
                            tooltip: 'Đóng tìm kiếm',
                            onPressed: _toggleSearch,
                            icon: const Icon(Icons.close),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.black54),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: schoolPrimaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    )
                  else ...[
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black54),
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.filter_list),
                            const SizedBox(width: 8),
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _selectedStatus,
                                  isExpanded: true,
                                  items:
                                      const ['Tất cả', 'Hoạt động', 'Đã khóa']
                                          .map(
                                            (status) => DropdownMenuItem(
                                              value: status,
                                              child: Text(status),
                                            ),
                                          )
                                          .toList(),
                                  onChanged: (status) {
                                    if (status != null) {
                                      setState(() => _selectedStatus = status);
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _toggleSearch,
                        icon: const Icon(Icons.search),
                        label: const Text('Tìm kiếm'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadSchools,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(15, 16, 15, 24),
                  children: [
                    if (_loading || _error != null || _schools.isEmpty)
                      SchoolLoadMessage(
                        loading: _loading,
                        error: _error,
                        empty: 'Chưa có trường học.',
                        onRetry: _loadSchools,
                      )
                    else if (visibleSchools.isEmpty)
                      const SchoolLoadMessage(
                        loading: false,
                        error: null,
                        empty: 'Không tìm thấy trường học phù hợp.',
                      )
                    else
                      for (final school in visibleSchools)
                        SchoolCard(
                          school: school,
                          onTap: () => _openDetail(school),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openCreate,
        backgroundColor: const Color(0xFF728EE9),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
