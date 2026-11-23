
import 'package:flutter/material.dart';
import 'TaiKhoanHocSinhStep3.dart';

const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);

class TaiKhoanHocSinhStep2 extends StatefulWidget {
  final String fullName;
  final String email;
  final String schoolId;
  final String schoolName;

  const TaiKhoanHocSinhStep2({
    super.key,
    required this.fullName,
    required this.email,
    required this.schoolId,
    required this.schoolName,
  });

  @override
  State<TaiKhoanHocSinhStep2> createState() =>
      _TaiKhoanHocSinhStep2State();
}

class _TaiKhoanHocSinhStep2State
    extends State<TaiKhoanHocSinhStep2> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hidePassword = true;
  bool _hideConfirm = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _nextStep() async {
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    if (password.isEmpty || confirm.isEmpty) {
      _message('Vui lòng nhập đầy đủ mật khẩu');
      return;
    }

    if (password.length < 8) {
      _message('Mật khẩu phải có ít nhất 8 ký tự');
      return;
    }

    if (password != confirm) {
      _message('Mật khẩu xác nhận không khớp');
      return;
    }

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => TaiKhoanHocSinhStep3(
          fullName: widget.fullName,
          email: widget.email,
          schoolId: widget.schoolId,
          schoolName: widget.schoolName,
          password: password,
        ),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  void _message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(value)),
    );
  }

  Widget _passwordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required bool hidden,
    required VoidCallback toggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          obscureText: hidden,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0x40D9D9D9),
            suffixIcon: IconButton(
              onPressed: toggle,
              icon: Icon(
                hidden ? Icons.visibility_off : Icons.visibility,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 22),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _navy,
        elevation: 0,
        title: const Text(
          'Thông tin đăng nhập',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0x992540D8), width: 2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Bước 2: Thông tin đăng nhập',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              _passwordField(
                label: 'Mật khẩu',
                hint: 'Nhập mật khẩu',
                controller: _passwordController,
                hidden: _hidePassword,
                toggle: () {
                  setState(() => _hidePassword = !_hidePassword);
                },
              ),

              _passwordField(
                label: 'Xác nhận mật khẩu',
                hint: 'Nhập lại mật khẩu',
                controller: _confirmController,
                hidden: _hideConfirm,
                toggle: () {
                  setState(() => _hideConfirm = !_hideConfirm);
                },
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF728EE9),
                    foregroundColor: const Color(0xFF0E2C97),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Tiếp theo',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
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
