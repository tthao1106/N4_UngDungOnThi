import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc14XoaThanhCong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc13XacNhanXoa extends StatefulWidget {
  const TruongHoc13XacNhanXoa({super.key});

  @override
  State<TruongHoc13XacNhanXoa> createState() => _TruongHoc13XacNhanXoaState();
}

class _TruongHoc13XacNhanXoaState extends State<TruongHoc13XacNhanXoa> {
  bool _saving = false;

  Future<void> _deleteSchool() async {
    final school = SchoolDraft.selectedSchool;
    if (school == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không tìm thấy trường cần xóa.')),
      );
      return;
    }
    if (school.accountCount > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Không thể xóa trường còn tài khoản. '
            'Hãy chuyển hoặc xóa các tài khoản trước.',
          ),
        ),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      await SchoolRepository.deleteSchool(school.id);
      if (!mounted) return;
      SchoolDraft.lastStatusMessage = 'Đã xóa trường ${school.name}.';
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const TruongHoc14XoaThanhCong(schoolDeleted: true),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Không thể xóa trường: $error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final school = SchoolDraft.selectedSchool;
    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.warning_amber, size: 96, color: Colors.red),
                const SizedBox(height: 20),
                Text(
                  'Bạn có chắc chắn muốn xóa trường ${school?.name ?? ''}?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF0A2E7B),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Không thể hoàn tác. Trường còn tài khoản sẽ không thể xóa.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFB10E0E)),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xA3E10C0C),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _saving ? null : _deleteSchool,
                  child: _saving
                      ? const CircularProgressIndicator()
                      : const Text('Xóa trường'),
                ),
                TextButton(
                  onPressed: _saving ? null : () => Navigator.pop(context),
                  child: const Text('Hủy'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
