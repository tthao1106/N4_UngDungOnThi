import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan02ChinhSuaThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan03DoiMatKhau.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan04XacNhanDangXuat.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan05NhatKyHoatDong.dart';
import 'package:ungdungonthi/shared/profile_avatar.dart';

class CaNhan01HoSo extends StatefulWidget {
  const CaNhan01HoSo({super.key});

  @override
  State<CaNhan01HoSo> createState() => _CaNhan01HoSoState();
}

class _CaNhan01HoSoState extends State<CaNhan01HoSo> {
  late Future<AdminProfile> _profile;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() => _profile = AdminContentRepository.profile();

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    if (mounted) setState(_reload);
  }

  @override
  Widget build(BuildContext context) => AdminDashboardBack(
    child: Scaffold(
      backgroundColor: adminBackground,
      appBar: AppBar(
        backgroundColor: adminBackground,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () => returnToAdminDashboard(context),
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Về trang chủ',
        ),
        title: const Text('Cá nhân'),
      ),
      body: FutureBuilder<AdminProfile>(
        future: _profile,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return adminLoading();
          }
          if (snapshot.hasError) {
            return adminLoadError(
              'Không tải được hồ sơ: ${snapshot.error}',
              () => setState(_reload),
            );
          }
          final profile = snapshot.data!;
          final avatarUrl = resolveProfileAvatarUrl(profile.avatar);
          return ListView(
            padding: const EdgeInsets.all(15),
            children: [
              const SizedBox(height: 10),
              CircleAvatar(
                radius: 42,
                backgroundColor: const Color(0xFFD9F0F4),
                child: avatarUrl == null
                    ? _avatarInitial(profile.fullName)
                    : ClipOval(
                        child: Image.network(
                          avatarUrl,
                          width: 84,
                          height: 84,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              _avatarInitial(profile.fullName),
                        ),
                      ),
              ),
              const SizedBox(height: 10),
              Text(
                profile.fullName.isEmpty
                    ? 'Chưa cập nhật tên'
                    : profile.fullName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: adminNavy,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                [
                  profile.roleLabel,
                  profile.email,
                ].where((value) => value.isNotEmpty).join(' • '),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF4A5B6B), fontSize: 12),
              ),
              if (profile.schoolName.isNotEmpty)
                Text(
                  profile.schoolName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF4A5B6B),
                    fontSize: 12,
                  ),
                ),
              const SizedBox(height: 22),
              _menu(
                context,
                'Thông tin cá nhân',
                Icons.person_outline,
                () => _open(const CaNhan02ChinhSuaThongTin()),
              ),
              _menu(
                context,
                'Đổi mật khẩu',
                Icons.lock_outline,
                () => _open(const CaNhan03DoiMatKhau()),
              ),
              _menu(
                context,
                'Nhật ký hoạt động',
                Icons.history,
                () => _open(const CaNhan05NhatKyHoatDong()),
              ),
              _menu(
                context,
                'Đăng xuất',
                Icons.logout,
                () => _open(const CaNhan04XacNhanDangXuat()),
                color: const Color(0xFFC0392B),
              ),
            ],
          );
        },
      ),
    ),
  );

  Widget _avatarInitial(String fullName) => Text(
    fullName.trim().isEmpty
        ? '?'
        : fullName.trim().substring(0, 1).toUpperCase(),
    style: const TextStyle(
      color: adminNavy,
      fontSize: 28,
      fontWeight: FontWeight.bold,
    ),
  );

  Widget _menu(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap, {
    Color color = adminNavy,
  }) => Card(
    color: Colors.white,
    child: ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );
}
