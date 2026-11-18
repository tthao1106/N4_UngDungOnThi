import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc08ThemThanhCong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc07XacNhanThem extends StatefulWidget {
  const TruongHoc07XacNhanThem({super.key});

  @override
  State<TruongHoc07XacNhanThem> createState() => _TruongHoc07XacNhanThemState();
}

class _TruongHoc07XacNhanThemState extends State<TruongHoc07XacNhanThem> {
  bool _saving = false;
  late Future<String> _nextSchoolId;

  @override
  void initState() {
    super.initState();
    _nextSchoolId = SchoolRepository.nextSchoolId();
  }

  void _reloadNextSchoolId() {
    setState(() => _nextSchoolId = SchoolRepository.nextSchoolId());
  }

  Future<void> _createSchool() async {
    setState(() => _saving = true);
    try {
      final school = await SchoolRepository.createSchool(
        SchoolDraft.toPayload(),
      );
      if (!mounted) return;
      SchoolDraft.selectedSchool = school;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TruongHoc08ThemThanhCong()),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Không thể thêm trường: $error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final payload = SchoolDraft.toPayload();
    final address = payload['address'] as String;

    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 40),
          children: [
            const SchoolPageHeader(
              title: 'Xác nhận thông tin trường',
              titleFontSize: 17,
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0x75AEE0F5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Thông tin trường học',
                    style: TextStyle(
                      color: Color(0xFF0D2A8B),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _line('Tên trường', SchoolDraft.name),
                  _schoolIdLine(),
                  _line('Địa chỉ', address),
                  _line('Email', SchoolDraft.email),
                  _line(
                    'Số điện thoại',
                    SchoolDraft.phoneNumber.isEmpty
                        ? 'Chưa nhập'
                        : SchoolDraft.phoneNumber,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _createSchool,
              child: _saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Xác nhận thêm'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text('$label: ${value.isEmpty ? 'Chưa nhập' : value}'),
    );
  }

  Widget _schoolIdLine() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FutureBuilder<String>(
        future: _nextSchoolId,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Row(
              children: [
                const Expanded(
                  child: Text('Mã trường: sẽ tự tạo khi thêm trường'),
                ),
                IconButton(
                  tooltip: 'Tải lại mã trường',
                  onPressed: _reloadNextSchoolId,
                  icon: const Icon(Icons.refresh),
                ),
              ],
            );
          }
          return Text(
            'Mã trường: ${snapshot.hasData ? snapshot.data : 'Đang tạo...'}',
          );
        },
      ),
    );
  }
}
