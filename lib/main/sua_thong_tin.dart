import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_giaobai.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

class SuaThongTinScreen extends StatefulWidget {
  const SuaThongTinScreen({super.key});

  @override
  State<SuaThongTinScreen> createState() => _SuaThongTinScreenState();
}

class _SuaThongTinScreenState extends State<SuaThongTinScreen> {
  final TextEditingController _ten = TextEditingController(
    text: ApiService.fullName ?? '',
  );
  final TextEditingController _email = TextEditingController(
    text: ApiService.email ?? '',
  );
  final TextEditingController _cu = TextEditingController();
  final TextEditingController _moi = TextEditingController();
  final TextEditingController _nhapLai = TextEditingController();
  bool _busyInfo = false;
  bool _busyPass = false;

  @override
  void dispose() {
    _ten.dispose();
    _email.dispose();
    _cu.dispose();
    _moi.dispose();
    _nhapLai.dispose();
    super.dispose();
  }

  Future<void> _luuThongTin() async {
    if (_busyInfo) return;
    final ten = _ten.text.trim();
    final email = _email.text.trim();
    if (ten.length < 2) {
      toast(context, 'Họ tên phải có ít nhất 2 ký tự.', error: true);
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      toast(context, 'Email không hợp lệ.', error: true);
      return;
    }
    setState(() => _busyInfo = true);
    try {
      await ApiService.put('/api/admin/profile', {
        'fullName': ten,
        'email': email,
        'avatar': null,
      });
      ApiService.fullName = ten;
      ApiService.email = email;
      QuanLyStore.lamMoi();
      if (!mounted) return;
      toast(context, 'Đã cập nhật thông tin cá nhân.');
    } on ApiException catch (e) {
      if (mounted) toast(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _busyInfo = false);
    }
  }

  Future<void> _doiMatKhau() async {
    if (_busyPass) return;
    if (_cu.text.isEmpty) {
      toast(context, 'Hãy nhập mật khẩu hiện tại.', error: true);
      return;
    }
    if (_moi.text.length < 6) {
      toast(context, 'Mật khẩu mới phải có ít nhất 6 ký tự.', error: true);
      return;
    }
    if (_moi.text != _nhapLai.text) {
      toast(context, 'Nhập lại mật khẩu mới chưa khớp.', error: true);
      return;
    }
    if (_moi.text == _cu.text) {
      toast(context, 'Mật khẩu mới phải khác mật khẩu hiện tại.', error: true);
      return;
    }
    setState(() => _busyPass = true);
    try {
      await ApiService.post('/api/admin/profile/password', {
        'currentPassword': _cu.text,
        'newPassword': _moi.text,
      });
      if (!mounted) return;
      _cu.clear();
      _moi.clear();
      _nhapLai.clear();
      toast(context, 'Đã đổi mật khẩu.');
    } on ApiException catch (e) {
      if (mounted) toast(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _busyPass = false);
    }
  }

  Widget _docChiDoc(String nhanText, String giaTri) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        SizedBox(width: 90, child: Text(nhanText, style: tsMuted(12))),
        Expanded(child: Text(giaTri, style: tsBody(13))),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Thông tin cá nhân',
      showBack: true,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          nhan('Họ và tên'),
          TextField(controller: _ten, decoration: oNhap()),
          nhan('Email'),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: oNhap(),
          ),
          const SizedBox(height: 8),
          AppCard(
            child: Column(
              children: [
                _docChiDoc('Trường', ApiService.schoolName ?? ''),
                _docChiDoc('Bộ môn', ApiService.subjectName ?? ''),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            _busyInfo ? 'Đang lưu...' : 'Lưu thông tin',
            onTap: _busyInfo ? null : _luuThongTin,
          ),
          const SizedBox(height: 20),
          Text('Đổi mật khẩu', style: tsBody(14, FontWeight.w700)),
          nhan('Mật khẩu hiện tại'),
          TextField(controller: _cu, obscureText: true, decoration: oNhap()),
          nhan('Mật khẩu mới (ít nhất 6 ký tự)'),
          TextField(controller: _moi, obscureText: true, decoration: oNhap()),
          nhan('Nhập lại mật khẩu mới'),
          TextField(
            controller: _nhapLai,
            obscureText: true,
            decoration: oNhap(),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            _busyPass ? 'Đang đổi...' : 'Đổi mật khẩu',
            outlined: true,
            onTap: _busyPass ? null : _doiMatKhau,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
