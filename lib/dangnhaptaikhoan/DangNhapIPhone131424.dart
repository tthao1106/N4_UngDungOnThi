
import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131425.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131426.dart';
import 'package:ungdungonthi/services/auth_service.dart';
import 'package:ungdungonthi/services/google_auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DangNhapIPhone131424 extends StatefulWidget {
  const DangNhapIPhone131424({super.key});

  @override
  DangNhapIPhone131424State createState() =>
      DangNhapIPhone131424State();
}

class DangNhapIPhone131424State
    extends State<DangNhapIPhone131424> {

  // Dữ liệu nhập
  String textField1 = ''; // Họ tên
  String textField2 = ''; // Email
  String textField3 = ''; // Mật khẩu
  String textField4 = ''; // Nhập lại mật khẩu

  // Trạng thái giao diện
  bool isAcceptedTerms = false;
  bool isLoading = false;
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  static const _black = Color(0xFF000000);
  static const _white = Color(0xFFFFFFFF);

  static const _fieldTextStyle = TextStyle(
    color: _black,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  // Hiển thị thông báo
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Khung nhập liệu dùng chung
  Widget _buildField({
    required String text,
    required ValueChanged<String> onChanged,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
    double bottom = 30,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
        bottom: bottom,
        left: 15,
        right: 15,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: _black, width: 1),
        borderRadius: BorderRadius.circular(10),
        color: _white,
      ),
      child: TextField(
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: _fieldTextStyle,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: text,
          hintStyle: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
            fontWeight: FontWeight.normal,
          ),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 29,
          ),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: false,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }

  // Nút dùng chung
  Widget _buildButton({
    required String text,
    required VoidCallback onTap,
    required Color bgColor,
    required Color textColor,
    required double radius,
    required EdgeInsets margin,
    String? iconPath,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: double.infinity,
        margin: margin,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          border: Border.all(color: _black, width: 1),
          borderRadius: BorderRadius.circular(radius),
          color: bgColor,
        ),
        child: Row(
          children: [
            if (iconPath != null)
              Container(
                margin: const EdgeInsets.only(
                  left: 30,
                  right: 10,
                ),
                width: 40,
                height: 40,
                child: Image.asset(
                  iconPath,
                  fit: BoxFit.fill,
                ),
              ),

            Expanded(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            if (iconPath != null)
              const SizedBox(width: 58),
          ],
        ),
      ),
    );
  }

  // Xử lý đăng ký tài khoản
 Future<void> _handleRegister() async {
  // 1. Kiểm tra họ tên
  if (textField1.trim().isEmpty) {
    _showMessage('Vui lòng nhập họ và tên');
    return;
  }

  // 2. Kiểm tra email
  final email = textField2.trim();

  if (email.isEmpty) {
    _showMessage('Vui lòng nhập Email');
    return;
  }

  final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

  if (!emailRegex.hasMatch(email)) {
    _showMessage('Email không hợp lệ');
    return;
  }

  // 3. Kiểm tra mật khẩu
  if (textField3.isEmpty) {
    _showMessage('Vui lòng nhập mật khẩu');
    return;
  }

  if (textField3.length < 8) {
    _showMessage('Mật khẩu phải có ít nhất 8 ký tự');
    return;
  }

  // 4. Kiểm tra xác nhận mật khẩu
  if (textField4.isEmpty) {
    _showMessage('Vui lòng nhập lại mật khẩu');
    return;
  }

  if (textField3 != textField4) {
    _showMessage('Mật khẩu xác nhận không khớp');
    return;
  }

  // 5. Kiểm tra điều khoản
  if (!isAcceptedTerms) {
    _showMessage('Vui lòng đồng ý với điều khoản sử dụng');
    return;
  }

  setState(() => isLoading = true);

  try {
    // Bước 1: Tạo tài khoản trên Firebase Authentication
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: email,
      password: textField3,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception('Không tạo được tài khoản Firebase');
    }

    await user.updateDisplayName(textField1.trim());

  
    final idToken = await user.getIdToken();

    if (idToken == null) {
      throw Exception('Không lấy được Firebase ID Token');
    }

    // Bước 5: Gửi ID Token đến Backend
    // Backend xác minh token và tạo ACCOUNT trong SQLite
    final result = await AuthService.registerFreeStudent(
      fullName: textField1.trim(),
      idToken: idToken,
    );

    if (!mounted) return;

    _showMessage(
      result['message']?.toString() ??
          'Đăng ký thành công! Vui lòng xác minh email.',
    );

    // Quay về màn hình đăng nhập
    Navigator.pop(context);

  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case 'email-already-in-use':
        message = 'Email này đã được đăng ký trên Firebase';
        break;
      case 'invalid-email':
        message = 'Email không hợp lệ';
        break;
      case 'weak-password':
        message = 'Mật khẩu chưa đủ mạnh';
        break;
      case 'network-request-failed':
        message = 'Không có kết nối mạng';
        break;
      default:
        message = e.message ?? 'Đăng ký Firebase thất bại';
    }

    if (mounted) {
      _showMessage(message);
    }

  } catch (e) {
    if (mounted) {
      _showMessage(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }

  } finally {
    if (mounted) {
      setState(() => isLoading = false);
    }
  }
}

  Future<void> handleGoogleLogin() async {
  if (isLoading) return;

  setState(() => isLoading = true);

  try {
    // Đăng nhập Google qua Firebase
    final idToken =
        await GoogleAuthService.signInAndGetIdToken();

    // Gửi Firebase ID Token đến Backend
    final result = await AuthService.googleSignIn(
      idToken: idToken,
    );

    if (!mounted) return;

    _showMessage(
      'Xin chào: ${result['fullName'] ?? ''}',
    );

    // Có thể điều hướng đến Dashboard nếu cần.
    // Hiện tại giữ nguyên hành vi của màn hình cũ.

  } on FirebaseAuthException catch (e) {
    if (mounted) {
      _showMessage(e.message ?? 'Đăng nhập Google thất bại');
    }
  } catch (e) {
    if (mounted) {
      _showMessage(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  } finally {
    if (mounted) {
      setState(() => isLoading = false);
    }
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFFF6F4F0),

          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 36),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Header: nút back + tiêu đề
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 82,
                    left: 27,
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 23),
                        width: 35,
                        height: 35,
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.arrow_back,
                            size: 30,
                            color: Color(0xFF072C56),
                          ),
                        ),
                      ),

                      const Text(
                        "Tạo tài khoản",
                        style: TextStyle(
                          color: Color(0xFF072C56),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Họ và tên
                _buildField(
                  text: "Họ và tên",
                  onChanged: (v) {
                    textField1 = v;
                  },
                ),

                // Email
                _buildField(
                  text: "Email",
                  onChanged: (v) {
                    textField2 = v;
                  },
                  keyboardType: TextInputType.emailAddress,
                ),

                // Mật khẩu
                _buildField(
                  text: "Mật khẩu",
                  onChanged: (v) {
                    textField3 = v;
                  },
                  obscureText: !isPasswordVisible,
                  bottom: 33,
                  suffixIcon: IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        isPasswordVisible =
                            !isPasswordVisible;
                      });
                    },
                  ),
                ),

                // Nhập lại mật khẩu
                _buildField(
                  text: "Nhập lại mật khẩu",
                  onChanged: (v) {
                    textField4 = v;
                  },
                  obscureText: !isConfirmPasswordVisible,
                  bottom: 20,
                  suffixIcon: IconButton(
                    icon: Icon(
                      isConfirmPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        isConfirmPasswordVisible =
                            !isConfirmPasswordVisible;
                      });
                    },
                  ),
                ),

                // Checkbox điều khoản
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 47,
                    left: 27,
                    right: 20,
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 30,
                        height: 25,
                        child: Checkbox(
                          value: isAcceptedTerms,
                          activeColor: const Color(0xFF0D4973),
                          onChanged: (value) {
                            setState(() {
                              isAcceptedTerms =
                                  value ?? false;
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 13),

                      const Expanded(
                        child: Text(
                          "Tôi đồng ý với điều khoản sử dụng và chính sách bảo mật",
                          style: TextStyle(
                            color: _black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Nút Đăng ký
                _buildButton(
                  text: isLoading
                      ? "Đang đăng ký..."
                      : "Đăng ký",

                  onTap: isLoading
                      ? () {}
                      : _handleRegister,

                  bgColor: const Color(0xFF0D4973),
                  textColor: _white,
                  radius: 25,

                  margin: const EdgeInsets.only(
                    bottom: 20,
                    left: 45,
                    right: 45,
                  ),
                ),

                // Nút Đăng nhập với Google
                _buildButton(
                  text: "Đăng nhập với Google",

                  onTap: () {
                    handleGoogleLogin();
                  },

                  bgColor: _white,
                  textColor: const Color(0xFF0E4974),
                  radius: 10,

                  margin: const EdgeInsets.only(
                    bottom: 48,
                    left: 15,
                    right: 15,
                  ),

                  iconPath: 'assets/images/google_logo.png',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
