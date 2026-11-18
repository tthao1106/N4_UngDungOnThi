import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc14XoaThanhCong extends StatelessWidget {
  const TruongHoc14XoaThanhCong({this.schoolDeleted = false, super.key});

  final bool schoolDeleted;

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
                  onPressed: () {
                    final navigator = Navigator.of(context);
                    navigator.popUntil(
                      (route) => route.settings.name == '/admin/school-detail',
                    );
                    if (schoolDeleted) navigator.pop(true);
                  },
                  child: Text(
                    schoolDeleted
                        ? 'Về danh sách trường'
                        : 'Về chi tiết trường',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
