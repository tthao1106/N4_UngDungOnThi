import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc08ThemThanhCong extends StatelessWidget {
  const TruongHoc08ThemThanhCong({super.key});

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
                const Icon(
                  Icons.check_circle,
                  size: 96,
                  color: Color(0xFF168763),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Thêm trường thành công',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: schoolPrimaryColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (school != null) ...[
                  const SizedBox(height: 12),
                  Text('${school.name} • Mã trường: ${school.id}'),
                ],
                const SizedBox(height: 28),
                FilledButton(
                  onPressed: () {
                    Navigator.popUntil(
                      context,
                      (route) => route.settings.name == '/admin/school-create',
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Về danh sách trường'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
