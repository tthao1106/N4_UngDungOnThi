import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc12CapNhatThanhCong extends StatelessWidget {
  const TruongHoc12CapNhatThanhCong({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle,
                  size: 96,
                  color: Color(0xFF168763),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Cập nhật trường thành công',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: schoolPrimaryColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(SchoolDraft.name),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => Navigator.popUntil(
                    context,
                    (route) => route.settings.name == '/admin/school-detail',
                  ),
                  child: const Text('Về chi tiết trường'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
