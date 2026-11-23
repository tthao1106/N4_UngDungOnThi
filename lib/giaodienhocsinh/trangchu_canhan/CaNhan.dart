
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

import 'CaiDat.dart';
import 'ChinhSuaThongTinCaNhan.dart';
import 'DangXuat.dart';
import 'MonHocCuaToi.dart';
import 'MucTieuHocTap.dart';
import 'TaiLieuDaLuu.dart';
import 'TroGiupPhanHoi.dart';

class CaNhan extends StatefulWidget {
  const CaNhan({super.key});

  @override
  CaNhanState createState() => CaNhanState();
}

class CaNhanState extends State<CaNhan> {
  static Color get ink =>
      StudentTheme.textColor(const Color(0xFF17233C));
  static Color get muted =>
      StudentTheme.mutedTextColor(const Color(0xFF59647A));
  static const Color pink = Color(0xFFEF5DA8);

  static const String imageBase =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/';

  Widget _image(
    String file, {
    double size = 24,
    IconData fallback = Icons.image_outlined,
  }) {
    return Image.network(
      '$imageBase${file}_expires_30_days.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Icon(
        fallback,
        size: size * 0.7,
        color: pink,
      ),
    );
  }

  void _open(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: Colors.white),

      // THANH ĐIỀU HƯỚNG LUÔN Ở DƯỚI CÙNG
      bottomNavigationBar: _bottomNavigation(),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      StudentTheme.surface(context),
                      StudentTheme.tint(
                        context,
                        const Color(0xFFF3EBEB),
                      ),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 22),
                    _header(),
                    const SizedBox(height: 22),
                    _profileCard(),
                    const SizedBox(height: 12),
                    _statistics(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              _menuGroup(
                children: [
                  _menuItem(
                    'Thông tin cá nhân',
                    'tt3rtr3s',
                    Icons.person_outline,
                    () => _open(
                      const ChinhSuaThongTinCaNhan(),
                    ),
                  ),
                  _menuItem(
                    'Môn học của tôi',
                    'xoo4l1bo',
                    Icons.menu_book_outlined,
                    () => _open(const MonHocCuaToi()),
                  ),
                  _menuItem(
                    'Tài liệu đã lưu',
                    'yd6sz5g9',
                    Icons.bookmark_border,
                    () => _open(const TaiLieuDaLuu()),
                  ),
                  _menuItem(
                    'Mục tiêu học tập',
                    'xylhwzpi',
                    Icons.flag_outlined,
                    () => _open(const MucTieuHocTap()),
                    showDivider: false,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              _menuGroup(
                children: [
                  _menuItem(
                    'Cài đặt',
                    'jvsbzkpg',
                    Icons.settings_outlined,
                    () => _open(const CaiDat()),
                  ),
                  _menuItem(
                    'Trợ giúp & Phản hồi',
                    'yqvv3bbb',
                    Icons.help_outline,
                    () => _open(const TroGiupPhanHoi()),
                  ),
                  _menuItem(
                    'Đăng xuất',
                    'f19e186d',
                    Icons.logout_rounded,
                    () => _open(const DangXuat()),
                    showDivider: false,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TIÊU ĐỀ TRANG
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          _image(
            'vcz7jd18',
            size: 24,
            fallback: Icons.arrow_back,
          ),
          Expanded(
            child: Center(
              child: Text(
                'Cá nhân',
                style: TextStyle(
                  color: ink,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),
        ],
      ),
    );
  }

  // THÔNG TIN HỌC SINH VÀ AVATAR GỐC
  Widget _profileCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: StudentTheme.surface(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1017233C),
            blurRadius: 9,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ValueListenableBuilder<Map<String, String>>(
        valueListenable: StudentProfile.data,
        builder: (context, profile, _) {
          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: StudentTheme.tint(
                        context,
                        const Color(0xFFFCE6F0),
                      ),
                      borderRadius: BorderRadius.circular(38),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        '${imageBase}g3lms3yc_expires_30_days.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(
                          Icons.person,
                          size: 44,
                          color: pink,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile['name'] ?? 'Nguyễn Văn A',
                          style: TextStyle(
                            color: ink,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '2001240279',
                          style: TextStyle(
                            color: muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Lớp ${profile['class'] ?? '12A1'}',
                          style: TextStyle(
                            color: muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          profile['school'] ??
                              'Trường THPT ABC',
                          style: TextStyle(
                            color: muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: StudentTheme.tint(
                    context,
                    const Color(0xFFFFF3F8),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _image(
                      '2h8qqfqo',
                      size: 34,
                      fallback: Icons.auto_awesome,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Cố gắng hôm nay để trở thành '
                        'phiên bản tốt hơn ngày mai!',
                        style: TextStyle(
                          fontSize: 12,
                          color: ink,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _open(
                    const ChinhSuaThongTinCaNhan(),
                  ),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Chỉnh sửa thông tin'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: pink,
                    side: const BorderSide(
                      color: Color(0xFFF3C8DC),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // BA Ô THỐNG KÊ
  Widget _statistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          _statItem(
            '12',
            'Mục tiêu',
            'tp3qzynd',
            Icons.flag_rounded,
          ),
          const SizedBox(width: 9),
          _statItem(
            '28',
            'Ngày liên tiếp',
            'i56vre5g',
            Icons.local_fire_department,
          ),
          const SizedBox(width: 9),
          _statItem(
            '5',
            'Huy hiệu',
            'a869phr1',
            Icons.workspace_premium,
          ),
        ],
      ),
    );
  }

  Widget _statItem(
    String value,
    String label,
    String imageFile,
    IconData fallback,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: StudentTheme.surface(context),
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0B17233C),
              blurRadius: 7,
            ),
          ],
        ),
        child: Column(
          children: [
            _image(
              imageFile,
              size: 31,
              fallback: fallback,
            ),
            const SizedBox(height: 7),
            Text(
              value,
              style: TextStyle(
                color: ink,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: TextStyle(
                  color: muted,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // NHÓM CHỨC NĂNG
  Widget _menuGroup({
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: StudentTheme.surface(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFF0F1F5),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0717233C),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _menuItem(
    String title,
    String imageFile,
    IconData fallback,
    VoidCallback onTap, {
    bool showDivider = true,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            child: Row(
              children: [
                _image(
                  imageFile,
                  size: 24,
                  fallback: fallback,
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: ink,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: muted,
                  size: 21,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          const Padding(
            padding: EdgeInsets.only(left: 52),
            child: Divider(
              height: 1,
              color: Color(0xFFF0F1F5),
            ),
          ),
      ],
    );
  }

  // THANH ĐIỀU HƯỚNG 5 MỤC
  Widget _bottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFF0EAF0),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            _navItem(
              'Trang chủ',
              Icons.home_outlined,
              StudentSection.home,
            ),
            _navItem(
              'Đề thi',
              Icons.assignment_outlined,
              StudentSection.exams,
            ),
            _navItem(
              'Lịch học',
              Icons.calendar_month_outlined,
              StudentSection.schedule,
            ),
            _navItem(
              'Tài liệu',
              Icons.folder_outlined,
              StudentSection.documents,
            ),
            _navItem(
              'Cá nhân',
              Icons.person_rounded,
              StudentSection.profile,
              selected: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
    String title,
    IconData icon,
    StudentSection section, {
    bool selected = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (!selected) {
            navigateToStudentSection(
              context,
              section,
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 2,
            vertical: 9,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 32,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFFFFE5F0)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  size: 24,
                  color: selected ? pink : muted,
                ),
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  style: TextStyle(
                    color: selected ? pink : muted,
                    fontSize: 11,
                    fontWeight: selected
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
}
