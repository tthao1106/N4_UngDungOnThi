import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc10ChinhSua.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc13XacNhanXoa.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc15TaiKhoanThuocTruong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc18XacNhanTamKhoa.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc09ChiTietTruong extends StatefulWidget {
  const TruongHoc09ChiTietTruong({super.key});

  @override
  State<TruongHoc09ChiTietTruong> createState() =>
      _TruongHoc09ChiTietTruongState();
}

class _TruongHoc09ChiTietTruongState extends State<TruongHoc09ChiTietTruong> {
  SchoolRecord? _school = SchoolDraft.selectedSchool;
  String? _error;

  Future<void> _reload() async {
    final selected = _school;
    if (selected == null) {
      setState(() => _error = 'Không tìm thấy trường học được chọn.');
      return;
    }
    try {
      final schools = await SchoolRepository.loadSchools();
      if (!mounted) return;
      final matches = schools.where((school) => school.id == selected.id);
      setState(() {
        _school = matches.isEmpty ? selected : matches.first;
        SchoolDraft.selectedSchool = _school;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    }
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final school = _school;
    if (school == null) {
      return Scaffold(
        backgroundColor: schoolPageBackground,
        body: SafeArea(
          child: Column(
            children: [
              const SchoolPageHeader(title: 'Chi tiết trường học'),
              SchoolLoadMessage(
                loading: false,
                error: _error ?? 'Không tìm thấy trường học được chọn.',
                empty: '',
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 32),
          children: [
            const SchoolPageHeader(title: 'Chi tiết trường học'),
            Container(
              padding: const EdgeInsets.all(18),
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF174D94)),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFFE8EEFB),
                    child: Icon(Icons.school, color: schoolPrimaryColor),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          school.name,
                          style: const TextStyle(
                            color: schoolPrimaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text('Mã trường: ${school.id}'),
                        const SizedBox(height: 8),
                        _StatusBadge(school: school),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (_error != null)
              SchoolLoadMessage(
                loading: false,
                error: _error,
                empty: '',
                onRetry: _reload,
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _CountCard(
                      count: school.teacherCount,
                      label: 'Giáo viên',
                      onTap: () {
                        SchoolDraft.selectedSchool = school;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const TruongHoc15TaiKhoanThuocTruong(
                                  initialRole: 'teacher',
                                ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _CountCard(
                      count: school.studentCount,
                      label: 'Học sinh',
                      onTap: () {
                        SchoolDraft.selectedSchool = school;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const TruongHoc15TaiKhoanThuocTruong(
                                  initialRole: 'student',
                                ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF174D94)),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Thông tin trường',
                    style: TextStyle(
                      color: schoolPrimaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _InfoField(label: 'Mã trường', value: school.id),
                  _InfoField(
                    label: 'Địa chỉ',
                    value: school.address.isEmpty
                        ? 'Chưa có dữ liệu'
                        : school.address,
                  ),
                  _InfoField(
                    label: 'Email liên hệ',
                    value: school.email.isEmpty
                        ? 'Chưa có dữ liệu'
                        : school.email,
                  ),
                  _InfoField(
                    label: 'Số điện thoại',
                    value: school.phoneNumber.isEmpty
                        ? 'Chưa có dữ liệu'
                        : school.phoneNumber,
                    last: true,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        SchoolDraft.beginEdit(school);
                        _open(const TruongHoc10ChinhSua());
                      },
                      child: const Text('Chỉnh sửa'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB10E0E),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => _open(const TruongHoc18XacNhanTamKhoa()),
                      child: Text(school.isActive ? 'Khóa trường' : 'Mở khóa'),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFB10E0E),
                  side: const BorderSide(color: Color(0xFFB10E0E)),
                ),
                onPressed: () => _open(const TruongHoc13XacNhanXoa()),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Xóa trường'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.school});
  final SchoolRecord school;

  @override
  Widget build(BuildContext context) {
    final active = school.isActive;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFD4E8D1) : const Color(0xFFF8D7D3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        school.statusLabel,
        style: TextStyle(
          color: active ? const Color(0xFF168763) : const Color(0xFFC0392B),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.count,
    required this.label,
    required this.onTap,
  });

  final int count;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF174D94)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$count',
              style: const TextStyle(
                color: schoolPrimaryColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF144497),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoField extends StatelessWidget {
  const _InfoField({
    required this.label,
    required this.value,
    this.last = false,
  });

  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 3),
          Text(value),
        ],
      ),
    );
  }
}
