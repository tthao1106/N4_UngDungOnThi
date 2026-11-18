import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc19TamKhoaThanhCong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc18XacNhanTamKhoa extends StatefulWidget {
  const TruongHoc18XacNhanTamKhoa({super.key});

  @override
  State<TruongHoc18XacNhanTamKhoa> createState() =>
      _TruongHoc18XacNhanTamKhoaState();
}

class _TruongHoc18XacNhanTamKhoaState extends State<TruongHoc18XacNhanTamKhoa> {
  bool _saving = false;

  Future<void> _changeStatus() async {
    final school = SchoolDraft.selectedSchool;
    if (school == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không tìm thấy trường cần cập nhật.')),
      );
      return;
    }

    final activate = !school.isActive;
    setState(() => _saving = true);
    try {
      if (activate) {
        await SchoolRepository.updateSchool(school.id, {
          'schoolName': school.name,
          'address': school.address,
          'email': school.email,
          'phoneNumber': school.phoneNumber,
          'status': 1,
        });
      } else {
        await SchoolRepository.deactivateSchool(school);
      }
      if (!mounted) return;
      SchoolDraft.lastStatusMessage = activate
          ? 'Đã mở khóa trường ${school.name}.'
          : 'Đã khóa trường ${school.name}.';
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TruongHoc19TamKhoaThanhCong()),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không thể cập nhật trạng thái: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final school = SchoolDraft.selectedSchool;
    final activate = school != null && !school.isActive;
    final action = activate ? 'mở khóa' : 'khóa';
    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  activate ? Icons.lock_open : Icons.lock_outline,
                  size: 96,
                  color: const Color(0xFF0A2E7B),
                ),
                const SizedBox(height: 20),
                Text(
                  'Bạn có chắc chắn muốn $action trường ${school?.name ?? ''}?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF0A2E7B),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _saving ? null : _changeStatus,
                  child: _saving
                      ? const CircularProgressIndicator()
                      : Text(activate ? 'Mở khóa trường' : 'Khóa trường'),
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
