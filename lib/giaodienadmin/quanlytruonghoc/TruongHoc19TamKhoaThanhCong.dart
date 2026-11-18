import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc19TamKhoaThanhCong extends StatelessWidget {
  const TruongHoc19TamKhoaThanhCong({super.key});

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
                Text(
                  SchoolDraft.lastStatusMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: schoolPrimaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
