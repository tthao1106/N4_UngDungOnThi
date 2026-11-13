import 'dart:math';
import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131426.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131427.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone13143.dart';
import 'package:ungdungonthi/services/auth_service.dart';

// ===== Định dạng dùng chung (khai báo trước) =====
const _bgColor = Color(0xFFF6F3F0);
const _blue = Color(0xFF17449E);
const _navy = Color(0xFF0D4973);
const _googleBlue = Color(0xFF0E4974);

/// Viền đen + bo góc, dùng cho ô nhập và các nút
ShapeBorder _outline(double radius) => RoundedRectangleBorder(
      side: const BorderSide(color: Colors.black, width: 1),
      borderRadius: BorderRadius.circular(radius),
    );

/// Ô nhập liệu tái sử dụng
class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;

  const _AuthField({
    required this.controller,
    required this.hint,
    this.obscure = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: _outline(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}

/// Nút bấm tái sử dụng (nút Đăng nhập và nút Google)
class _AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color bg, fg;
  final double radius, vPadding, hMargin;

  const _AuthButton({
    required this.text,
    required this.onTap,
    required this.bg,
    required this.fg,
    this.radius = 10,
    this.vPadding = 16,
    this.hMargin = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hMargin),
      child: Material(
        color: bg,
        shape: _outline(radius),
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: vPadding, horizontal: 12),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  text,
                  style: TextStyle(
                    color: fg,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===== Màn hình =====
class DangNhapIPhone13142 extends StatefulWidget {
  const DangNhapIPhone13142({super.key});

  @override
  DangNhapIPhone13142State createState() => DangNhapIPhone13142State();
}

class DangNhapIPhone13142State extends State<DangNhapIPhone13142> {
  bool _isLoading = false;

  Future<void> _login() async {
  final email = _accountCtrl.text.trim();
  final password = _passwordCtrl.text;

  if (email.isEmpty || password.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vui lòng nhập Email và mật khẩu'),
      ),
    );
    return;
  }

  setState(() => _isLoading = true);

  try {
    final result = await AuthService.login(
      email: email,
      password: password,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Đăng nhập thành công! Xin chào ${result['fullName']}',
        ),
        backgroundColor: Colors.green,
      ),
    );

    // Đã lưu token. Bước tiếp theo sẽ điều hướng theo Role.
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          e.toString().replaceFirst('Exception: ', ''),
        ),
        backgroundColor: Colors.red,
      ),
    );
  } finally {
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }
}
  final _accountCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _accountCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _go(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            final logoSize =
                min(280.0, min(box.maxWidth * 0.6, box.maxHeight * 0.35));

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Image.asset(
                              "assets/images/login_logo.png",
                              width: logoSize,
                              height: logoSize,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "Đăng nhập tài khoản",
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          _AuthField(
                            controller: _accountCtrl,
                            hint: "Email",
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),
                          _AuthField(
                            controller: _passwordCtrl,
                            hint: "Mật khẩu",
                            obscure: true,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  value: _rememberMe,
                                  activeColor: _blue,
                                  onChanged: (v) =>
                                      setState(() => _rememberMe = v ?? false),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Flexible(
                                child: Text(
                                  "Nhớ tài khoản",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(color: _blue, fontSize: 15),
                                ),
                              ),
                              const Spacer(),
                              InkWell(
                                onTap: () => _go(const DangNhapIPhone13143()),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    "Quên mật khẩu?",
                                    style:
                                        TextStyle(color: _blue, fontSize: 15),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _AuthButton(
                            text: _isLoading ? "Đang đăng nhập..." : "Đăng nhập",
                            bg: _navy,
                            fg: Colors.white,
                            radius: 25,
                            vPadding: 15,
                            hMargin: 28,
                            onTap: _isLoading ? () {} : _login,
                          ),
                          const SizedBox(height: 20),
                          _AuthButton(
                            text: "Đăng nhập với Google",
                            bg: Colors.white,
                            fg: _googleBlue,
                            radius: 25,
                            vPadding: 15,
                            hMargin: 28,
                            onTap: () => _go(const DangNhapIPhone131426()),
                          ),
                          const SizedBox(height: 32),
                          const Text(
                            "Bạn chưa có tài khoản? Liên hệ quản trị viên",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}