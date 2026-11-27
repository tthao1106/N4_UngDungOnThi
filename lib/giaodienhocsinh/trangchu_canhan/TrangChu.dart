import 'package:flutter/material.dart';

import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/DuLieuLoTrinh.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/LoTrinhHocTap.dart';
import 'package:ungdungonthi/giaodienhocsinh/ontap/TrangChonMonOnTap.dart';
import 'package:ungdungonthi/giaodienhocsinh/ontap/TrangTracNghiem.dart';
import 'package:ungdungonthi/giaodienhocsinh/taptrung/ChonMonHoc.dart';
import 'package:ungdungonthi/giaodienhocsinh/thongbao/ThongBao.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/MucTieuHocTap.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/ChinhSuaThongTinCaNhan.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/shared/profile_avatar.dart';

class TrangChu extends StatefulWidget {
  const TrangChu({super.key});

  @override
  State<TrangChu> createState() => _TrangChuState();
}

class _TrangChuState extends State<TrangChu> {
  static Color get ink => StudentTheme.textColor(const Color(0xFF16202E));
  static Color get muted =>
      StudentTheme.mutedTextColor(const Color(0xFF5B6472));
  static const Color pink = Color(0xFFEF5DA8);

  // ẢNH GỐC TỪ CODE CŨ
  static const String avatarUrl =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0fdtwh6o_expires_30_days.png';

  static const String countdownBackground =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/lpiv5706_expires_30_days.png';

  static const String countdownImage =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/17iha7bm_expires_30_days.png';

  static const String goalBackground =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/y6c3d1fd_expires_30_days.png';

  static const String goalImage =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/la31u95q_expires_30_days.png';

  @override
  void initState() {
    super.initState();
    _loadStudentProfile();
  }

  Future<void> _loadStudentProfile() async {
    try {
      await StudentProfile.load();
      await DuLieuLoTrinh.load();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    }
  }

  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  // HIỂN THỊ ẢNH, CÓ ICON DỰ PHÒNG NẾU LINK HẾT HẠN
  Widget _image(
    String url, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    IconData fallback = Icons.image_outlined,
  }) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return SizedBox(
          width: width,
          height: height,
          child: Icon(fallback, size: 30, color: const Color(0xFFB48BA0)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: Colors.white),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        StudentTheme.surface(context),
                        StudentTheme.tint(context, const Color(0xFFF8F0F4)),
                        StudentTheme.surface(context),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 22),

                      _header(),

                      const SizedBox(height: 20),

                      _countdownBanner(),

                      const SizedBox(height: 13),

                      _goalBanner(),

                      const SizedBox(height: 24),

                      _title('LỘ TRÌNH HÔM NAY'),

                      const SizedBox(height: 15),

                      _lessonCard(
                        title: 'Toán - Hàm số',
                        subtitle: '20 câu',
                        icon: Icons.calculate_rounded,
                        background: const Color(0xFFDCEAFF),
                        onTap: () {
                          _open(const TrangTracNghiem());
                        },
                      ),

                      _lessonCard(
                        title: 'Tiếng Anh - Reading',
                        subtitle: 'Luyện đọc hiểu',
                        icon: Icons.translate_rounded,
                        background: const Color(0xFFFFE8D8),
                        onTap: () {
                          _open(const TrangChonMonOnTap());
                        },
                      ),

                      _lessonCard(
                        title: 'Sinh học - Tiến hóa',
                        subtitle: 'Ôn tập kiến thức',
                        icon: Icons.biotech_rounded,
                        background: const Color(0xFFDEF2DD),
                        onTap: () {
                          _open(const TrangChonMonOnTap());
                        },
                      ),

                      const SizedBox(height: 18),

                      _reviewToday(),

                      const SizedBox(height: 18),

                      _focusMode(),

                      const SizedBox(height: 26),
                    ],
                  ),
                ),
              ),
            ),

            _bottomNavigation(),
          ],
        ),
      ),
    );
  }

  // 1. AVATAR + TÊN HỌC SINH + THÔNG BÁO
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ValueListenableBuilder<Map<String, String>>(
        valueListenable: StudentProfile.data,
        builder: (context, profile, _) {
          final currentAvatar = resolveProfileAvatarUrl(profile['avatar']);
          return Row(
            children: [
              ClipOval(
                child: _image(
                  currentAvatar ?? avatarUrl,
                  width: 61,
                  height: 61,
                  fit: BoxFit.cover,
                  fallback: Icons.person_rounded,
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Xin chào,',
                      style: TextStyle(color: muted, fontSize: 12),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${profile['name']?.isNotEmpty == true ? profile['name'] : 'Đang tải hồ sơ...'} 👋',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: ink,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      [
                        if (profile['school']?.isNotEmpty == true)
                          profile['school'],
                        if (profile['class']?.isNotEmpty == true)
                          'Lớp ${profile['class']}',
                      ].join(' - '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {
                  _open(const ThongBao());
                },
                icon: Icon(Icons.notifications_outlined, size: 28, color: ink),
              ),
            ],
          );
        },
      ),
    );
  }

  // 2. BANNER ĐẾM NGÀY - GIỮ ẢNH GỐC
  Widget _countdownBanner() {
    return InkWell(
      onTap: () {
        _open(const LoTrinhHocTap());
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 21),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 17),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF9A9ED7),
          image: const DecorationImage(
            image: NetworkImage(countdownBackground),
            fit: BoxFit.fill,
          ),
        ),
        child: ValueListenableBuilder<List<MucTieuOnTap>>(
          valueListenable: DuLieuLoTrinh.mucTieu,
          builder: (context, _, _) {
            final goal = DuLieuLoTrinh.mucTieuSapToi;
            return Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal?.demNguocText ?? 'Chưa đặt mục tiêu',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 7),
                      Text(
                        goal == null
                            ? 'Chạm để thêm mục tiêu ôn tập'
                            : '${goal.tenMucTieu} • ${goal.ngayThiText}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                _image(
                  countdownImage,
                  width: 45,
                  height: 45,
                  fallback: Icons.calendar_month_rounded,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // 3. BANNER MỤC TIÊU - GIỮ ẢNH GỐC
  Widget _goalBanner() {
    return InkWell(
      onTap: () {
        _open(const MucTieuHocTap());
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 23),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color(0xFFEAF8EA),
          image: const DecorationImage(
            image: NetworkImage(goalBackground),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mục tiêu của bạn',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),

                  SizedBox(height: 13),

                  Text(
                    '8.0 🍀',
                    style: TextStyle(
                      color: Color(0xFF1D7543),
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            _image(
              goalImage,
              width: 48,
              height: 48,
              fallback: Icons.emoji_events_rounded,
            ),
          ],
        ),
      ),
    );
  }

  // TIÊU ĐỀ MỤC
  Widget _title(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26),
      child: Text(
        title,
        style: TextStyle(color: ink, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  // 4. THẺ BÀI HỌC
  Widget _lessonCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color background,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(23, 0, 23, 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: StudentTheme.tint(context, const Color(0xFFF4F8FF)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 53,
            height: 53,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 27, color: ink),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(subtitle, style: TextStyle(color: muted, fontSize: 11)),
              ],
            ),
          ),

          const SizedBox(width: 6),

          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(9),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF487CCE),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Text(
                'Bắt đầu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 5. ÔN TẬP HÔM NAY
  Widget _reviewToday() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 23),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: StudentTheme.tint(context, const Color(0xFFFFF8EE)),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: StudentTheme.border(context, light: const Color(0xFFFFEDD6)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE4BE),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: Color(0xFFD18A37),
              size: 28,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              'Ôn tập hôm nay',
              style: TextStyle(
                color: ink,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          _actionButton(
            label: 'Ôn ngay',
            color: const Color(0xFFEA942B),
            onTap: () {
              _open(const TrangChonMonOnTap());
            },
          ),
        ],
      ),
    );
  }

  // 6. CHẾ ĐỘ TẬP TRUNG
  Widget _focusMode() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 23),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: StudentTheme.tint(context, const Color(0xFFFFEFF5)),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: StudentTheme.border(context, light: const Color(0xFFFADDE8)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFFBD9E8),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(Icons.timer_outlined, color: pink, size: 28),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chế độ tập trung',
                  style: TextStyle(
                    color: ink,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'Tập trung học hiệu quả hơn',
                  style: TextStyle(color: muted, fontSize: 11),
                ),
              ],
            ),
          ),

          _actionButton(
            label: 'Bắt đầu',
            color: pink,
            onTap: () {
              _open(const ChonMonHoc());
            },
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // 7. THANH ĐIỀU HƯỚNG DƯỚI CÙNG
  Widget _bottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: StudentTheme.surface(context),
        border: Border(
          top: BorderSide(
            color: StudentTheme.border(context, light: const Color(0xFFF0EAF0)),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            _navItem(
              title: 'Trang chủ',
              icon: Icons.home_rounded,
              section: StudentSection.home,
              selected: true,
            ),

            _navItem(
              title: 'Đề thi',
              icon: Icons.assignment_outlined,
              section: StudentSection.exams,
            ),

            _navItem(
              title: 'Lịch học',
              icon: Icons.calendar_month_outlined,
              section: StudentSection.schedule,
            ),

            _navItem(
              title: 'Tài liệu',
              icon: Icons.folder_outlined,
              section: StudentSection.documents,
            ),

            _navItem(
              title: 'Cá nhân',
              icon: Icons.person_outline_rounded,
              section: StudentSection.profile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required String title,
    required IconData icon,
    required StudentSection section,
    bool selected = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (!selected) {
            navigateToStudentSection(context, section);
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 32,
                decoration: BoxDecoration(
                  color: selected
                      ? StudentTheme.tint(context, const Color(0xFFFFE5F0))
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 24, color: selected ? pink : muted),
              ),

              const SizedBox(height: 4),

              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  style: TextStyle(
                    color: selected ? pink : muted,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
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
