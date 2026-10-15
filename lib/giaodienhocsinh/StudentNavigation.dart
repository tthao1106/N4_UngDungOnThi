import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/DeThi.dart';
import 'package:ungdungonthi/giaodienhocsinh/lichhoc/LichHoc.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/TaiLieu.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/CaNhan.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TrangChu.dart';

enum StudentSection { home, exams, schedule, documents, profile }

class StudentBackButton extends StatelessWidget {
  const StudentBackButton({
    required this.icon,
    this.iconWidth = 24,
    this.iconHeight = 24,
    super.key,
  });

  final Widget icon;
  final double iconWidth;
  final double iconHeight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).maybePop(),
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 32,
        height: 32,
        child: Center(
          child: SizedBox(width: iconWidth, height: iconHeight, child: icon),
        ),
      ),
    );
  }
}

void navigateToStudentSection(BuildContext context, StudentSection section) {
  final Widget screen = switch (section) {
    StudentSection.home => const TrangChu(),
    StudentSection.exams => const DeThi(),
    StudentSection.schedule => const LichHoc(),
    StudentSection.documents => const TaiLieu(),
    StudentSection.profile => const CaNhan(),
  };

  Navigator.push(context, MaterialPageRoute<void>(builder: (_) => screen));
}
