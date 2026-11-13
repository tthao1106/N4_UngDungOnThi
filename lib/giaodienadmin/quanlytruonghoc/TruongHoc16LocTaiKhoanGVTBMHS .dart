import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc16LocTaiKhoanGVTBMHS extends StatelessWidget {
  const TruongHoc16LocTaiKhoanGVTBMHS({super.key});

  @override
  Widget build(BuildContext context) {
    const options = [
      ('all', 'Tất cả tài khoản'),
      ('teacher', 'Giáo viên'),
      ('subject', 'Trưởng bộ môn'),
      ('student', 'Học sinh'),
    ];

    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Column(
          children: [
            const SchoolPageHeader(title: 'Lọc tài khoản'),
            for (final option in options)
              ListTile(
                title: Text(option.$2),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pop(context, option.$1),
              ),
          ],
        ),
      ),
    );
  }
}
