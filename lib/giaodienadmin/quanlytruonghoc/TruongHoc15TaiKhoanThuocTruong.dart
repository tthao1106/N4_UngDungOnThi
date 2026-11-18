import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc16LocTaiKhoanGVTBMHS .dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc17TimKiemTaiKhoan.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc15TaiKhoanThuocTruong extends StatefulWidget {
  const TruongHoc15TaiKhoanThuocTruong({this.initialRole, super.key});

  final String? initialRole;

  @override
  State<TruongHoc15TaiKhoanThuocTruong> createState() =>
      _TruongHoc15TaiKhoanThuocTruongState();
}

class _TruongHoc15TaiKhoanThuocTruongState
    extends State<TruongHoc15TaiKhoanThuocTruong> {
  List<SchoolAccount> _accounts = [];
  bool _loading = true;
  String? _error;
  String _roleFilter = 'all';
  String _query = '';

  @override
  void initState() {
    super.initState();
    _roleFilter = widget.initialRole ?? 'all';
    _loadAccounts();
  }

  Future<void> _loadAccounts() async {
    final school = SchoolDraft.selectedSchool;
    if (school == null) {
      setState(() {
        _error = 'Không tìm thấy trường học được chọn.';
        _loading = false;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final accounts = await SchoolRepository.loadAccounts(school.id);
      if (!mounted) return;
      setState(() {
        _accounts = accounts;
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

  bool _matches(SchoolAccount account) {
    final role = account.roleName.toUpperCase();
    if (_roleFilter == 'teacher' && role != 'TEACHER') return false;
    if (_roleFilter == 'subject' && role != 'HEAD_OF_SUBJECT') return false;
    if (_roleFilter == 'student' && role != 'STUDENT') return false;
    final query = _query.trim().toLowerCase();
    return query.isEmpty ||
        account.fullName.toLowerCase().contains(query) ||
        account.email.toLowerCase().contains(query) ||
        account.roleLabel.toLowerCase().contains(query) ||
        account.subjectName.toLowerCase().contains(query);
  }

  String get _roleLabel {
    switch (_roleFilter) {
      case 'teacher':
        return 'Giáo viên';
      case 'subject':
        return 'Trưởng bộ môn';
      case 'student':
        return 'Học sinh';
      default:
        return 'Tất cả';
    }
  }

  @override
  Widget build(BuildContext context) {
    final schoolName = SchoolDraft.selectedSchool?.name ?? 'Trường học';
    final results = _accounts.where(_matches).toList();

    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Column(
          children: [
            SchoolPageHeader(title: 'Tài khoản • $schoolName'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final role = await Navigator.push<String>(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const TruongHoc16LocTaiKhoanGVTBMHS(),
                          ),
                        );
                        if (role != null && mounted) {
                          setState(() => _roleFilter = role);
                        }
                      },
                      icon: const Icon(Icons.filter_list),
                      label: Text(_roleLabel),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final query = await Navigator.push<String>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TruongHoc17TimKiemTaiKhoan(),
                          ),
                        );
                        if (query != null && mounted) {
                          setState(() => _query = query);
                        }
                      },
                      icon: const Icon(Icons.search),
                      label: Text(_query.isEmpty ? 'Tìm kiếm' : _query),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadAccounts,
                child: ListView(
                  padding: const EdgeInsets.all(15),
                  children: [
                    if (_loading || _error != null || _accounts.isEmpty)
                      SchoolLoadMessage(
                        loading: _loading,
                        error: _error,
                        empty: 'Trường này chưa có tài khoản.',
                        onRetry: _loadAccounts,
                      )
                    else if (results.isEmpty)
                      const SchoolLoadMessage(
                        loading: false,
                        error: null,
                        empty: 'Không tìm thấy tài khoản phù hợp.',
                      )
                    else
                      for (final account in results)
                        SchoolAccountCard(account: account),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
