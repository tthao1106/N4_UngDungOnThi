import 'dart:math';
import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131424.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131426.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131427.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone13143.dart';
import 'package:ungdungonthi/services/auth_service.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TrangChu.dart'
    as HS;
import 'package:ungdungonthi/giaodiengiaovien/trangchu/gv_dashboard.dart' as GV;
import 'package:ungdungonthi/giaodientruongbomon/trangchu/tbm_dashboard.dart'
    as TBM;
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart'
    as QTV;
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/services/google_auth_service.dart';
import 'package:ungdungonthi/services/push_notification_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
class _AuthField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final bool showPasswordToggle;

  const _AuthField({
    required this.controller,
    required this.hint,
    this.obscure = false,
    this.keyboardType,
    this.showPasswordToggle = false,
  });
  @override
  State<_AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<_AuthField> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: _outline(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          controller: widget.controller,
          obscureText: widget.obscure && !isPasswordVisible,
          keyboardType: widget.keyboardType,
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            hintText: widget.hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
            border: InputBorder.none,
            suffixIcon: widget.showPasswordToggle
                ? IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                  )
                : null,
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
  final _accountCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _isLoading = false;

  Future<void> handleGoogleLogin() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Bước 1: Đăng nhập Google và lấy ID Token
      final idToken = await GoogleAuthService.signInAndGetIdToken();

      // Bước 2: Gửi ID Token đến API Backend
      final result = await AuthService.googleSignIn(idToken: idToken);

      final pushWarning = await _registerPushToken();
      if (!mounted) return;

      // Bước 3: Lấy vai trò tài khoản
      final roleId = result['roleId'];

      if (roleId == null) {
        throw Exception('Không tìm thấy thông tin vai trò tài khoản');
      }

      // Bước 4: Chào người dùng
      _showSnack(
        pushWarning ??
            'Đăng nhập thành công! Xin chào ${result['fullName'] ?? ''}',
        color: pushWarning == null ? Colors.green : Colors.orange,
      );

      // Bước 5: Chuyển đến Dashboard theo vai trò
      _navigateByRole(
        result['roleId'].toString(),
        result['fullName']?.toString() ?? '',
        result['avatar']?.toString(),
      );
    } catch (e) {
      if (!mounted) return;

      _showSnack(
        e.toString().replaceFirst('Exception: ', ''),
        color: Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSnack(String msg, {Color? color}) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  Future<void> _login() async {
    final email = _accountCtrl.text.trim();
    final password = _passwordCtrl.text;

    if (email.isEmpty || password.isEmpty) {
      _showSnack('Vui lòng nhập Email và mật khẩu');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Bước 1: Đăng nhập bằng Firebase Authentication
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Bước 2: Lấy Firebase ID Token
      final idToken = await credential.user?.getIdToken();

      if (idToken == null) {
        throw Exception('Không lấy được Firebase ID Token');
      }

      // Bước 3: Gửi ID Token đến Backend
      final result = await AuthService.login(idToken: idToken);

      final pushWarning = await _registerPushToken();
      if (!mounted) return;

      // Bước 4: Lấy vai trò tài khoản
      final roleId = result['roleId'];

      if (roleId == null) {
        throw Exception('Không tìm thấy thông tin vai trò tài khoản');
      }

      // Bước 5: Thông báo đăng nhập thành công
      _showSnack(
        pushWarning ??
            'Đăng nhập thành công! Xin chào ${result['fullName'] ?? ''}',
        color: pushWarning == null ? Colors.green : Colors.orange,
      );

      // Bước 6: Điều hướng theo vai trò
      _navigateByRole(
        roleId.toString(),
        result['fullName']?.toString() ?? '',
        result['avatar']?.toString(),
      );
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case 'user-not-found':
        case 'invalid-credential':
          message = 'Email hoặc mật khẩu không chính xác';
          break;
        case 'wrong-password':
          message = 'Mật khẩu không chính xác';
          break;
        case 'invalid-email':
          message = 'Email không hợp lệ';
          break;
        case 'too-many-requests':
          message = 'Bạn đã thử đăng nhập quá nhiều lần';
          break;
        default:
          message = e.message ?? 'Đăng nhập Firebase thất bại';
      }

      if (mounted) {
        _showSnack(message, color: Colors.red);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(
          e.toString().replaceFirst('Exception: ', ''),
          color: Colors.red,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<String?> _registerPushToken() async {
    final accessToken = await AuthService.getToken();
    if (accessToken == null || accessToken.isEmpty) return null;

    try {
      final registered = await PushNotificationService.instance.registerDevice(
        accessToken,
      );
      if (!registered) {
        return 'Đăng nhập được nhưng quyền thông báo đang tắt.';
      }
      return null;
    } catch (error) {
      return 'Đăng nhập được nhưng chưa đăng ký được thông báo đẩy: $error';
    }
  }

  void _navigateByRole(String roleId, String fullName, String? avatar) {
    final Widget page;
    switch (roleId) {
      case 'R01':
        page = const HS.TrangChu();
        break;
      case 'R02':
        page = GV.GvDashboard();
        break;
      case 'R03':
        page = TBM.TbmDashboard();
        break;
      case 'R04':
        page = QTV.DashboardIPhone13145(fullName: fullName, avatar: avatar);

        break;
      default:
        _showSnack(
          'Vai trò không hợp lệ. Vui lòng liên hệ quản trị viên.',
          color: Colors.red,
        );
        return;
    }
    // Remove the welcome and login screens from the authenticated route stack.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        settings: roleId == 'R04'
            ? const RouteSettings(name: AdminRouteNames.dashboard)
            : null,
        builder: (_) => page,
      ),
      (route) => false,
    );
  }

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
            final logoSize = min(
              280.0,
              min(box.maxWidth * 0.6, box.maxHeight * 0.35),
            );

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
                              "Welcome back!",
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
                            showPasswordToggle: true,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              // SizedBox(
                              //   width: 24,
                              //   height: 24,
                              //   child: Checkbox(
                              //     value: _rememberMe,
                              //     activeColor: _blue,
                              //     onChanged: (v) =>
                              //         setState(() => _rememberMe = v ?? false),
                              //   ),
                              // ),
                              const SizedBox(width: 8),
                              // const Flexible(
                              //   child: Text(
                              //     "Nhớ tài khoản",
                              //     overflow: TextOverflow.ellipsis,
                              //     style: TextStyle(color: _blue, fontSize: 15),
                              //   ),
                              // ),
                              const Spacer(),
                              // InkWell(
                              //   onTap: () => _go(const DangNhapIPhone13143()),
                              //   child: const Padding(
                              //     padding: EdgeInsets.symmetric(vertical: 8),
                              //     child: Text(
                              //       "Quên mật khẩu?",
                              //       style: TextStyle(
                              //         color: _blue,
                              //         fontSize: 15,
                              //       ),
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _AuthButton(
                            text: _isLoading
                                ? "Đang đăng nhập..."
                                : "Đăng nhập",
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
                            onTap: () => handleGoogleLogin(),
                          ),
                          const SizedBox(height: 32),
                          TextButton(
                            onPressed: () => _go(const DangNhapIPhone131424()),
                            child: const Text(
                              "Bạn chưa có tài khoản?",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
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
