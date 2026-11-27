import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';
import 'package:ungdungonthi/shared/profile_avatar.dart';

class CaNhan02ChinhSuaThongTin extends StatefulWidget {
  const CaNhan02ChinhSuaThongTin({super.key});

  @override
  State<CaNhan02ChinhSuaThongTin> createState() =>
      _CaNhan02ChinhSuaThongTinState();
}

class _CaNhan02ChinhSuaThongTinState extends State<CaNhan02ChinhSuaThongTin> {
  late Future<AdminProfile> _profile;
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  AdminProfile? _loaded;
  String _avatar = '';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _profile = AdminContentRepository.profile();
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final updated = await AdminContentRepository.updateProfile({
        'fullName': _name.text.trim(),
        'email': _email.text.trim(),
        'avatar': _avatar,
      });
      ApiService.fullName = updated.fullName;
      ApiService.email = updated.email;
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Đã cập nhật hồ sơ.')));
        Navigator.pop(context, true);
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: adminBackground,
    appBar: AppBar(
      backgroundColor: adminBackground,
      title: const Text('Thông tin cá nhân'),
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
            () => setState(() => _profile = AdminContentRepository.profile()),
          );
        }
        final profile = snapshot.data!;
        if (_loaded?.accountId != profile.accountId) {
          _loaded = profile;
          _name.text = profile.fullName;
          _email.text = profile.email;
          _avatar = profile.avatar;
        }
        return Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ProfileAvatarPicker(
                avatarUrl: _avatar,
                onUploaded: (avatar) => setState(() => _avatar = avatar),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(
                  labelText: 'Họ và tên',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Vui lòng nhập họ và tên.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email đăng nhập',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty || !email.contains('@')) {
                    return 'Vui lòng nhập email hợp lệ.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: profile.roleLabel,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'Vai trò (chỉ xem)',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Color(0xFFECECEC),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(backgroundColor: adminBlue),
                child: _saving
                    ? const CircularProgressIndicator()
                    : const Text('Lưu thay đổi'),
              ),
            ],
          ),
        );
      },
    ),
  );
}
