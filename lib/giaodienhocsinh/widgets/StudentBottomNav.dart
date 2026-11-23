import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class StudentBottomNav extends StatelessWidget {
  final StudentSection selected;

  const StudentBottomNav({
    super.key,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFEF5DA8);
    final grey = StudentTheme.mutedTextColor(
      const Color(0xFF777777),
    );

    Widget item(
      String title,
      IconData icon,
      StudentSection section,
    ) {
      final active = selected == section;

      return Expanded(
        child: InkWell(
          onTap: () {
            if (!active) {
              navigateToStudentSection(context, section);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 52,
                  height: 32,
                  decoration: BoxDecoration(
                    color: active
                        ? StudentTheme.tint(
                            context,
                            const Color(0xFFFFE5F0),
                          )
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    icon,
                    color: active ? pink : grey,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 11,
                      color: active ? pink : grey,
                      fontWeight: active
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      color: StudentTheme.surface(context),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            item('Trang chủ', Icons.home_outlined,
                StudentSection.home),
            item('Đề thi', Icons.description_outlined,
                StudentSection.exams),
            item('Lịch học', Icons.calendar_month_outlined,
                StudentSection.schedule),
            item('Tài liệu', Icons.folder_outlined,
                StudentSection.documents),
            item('Cá nhân', Icons.person_outline,
                StudentSection.profile),
          ],
        ),
      ),
    );
  }
}
