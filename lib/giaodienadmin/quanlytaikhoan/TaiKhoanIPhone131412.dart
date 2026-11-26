
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131411.dart';

const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);

class TaiKhoanIPhone131412 extends StatefulWidget {
  final String fullName;
  final String email;
  final String schoolId;
  final String schoolName;
  final String subjectId;
  final String subjectName;
  final String roleId;

  const TaiKhoanIPhone131412({
    super.key,
    required this.fullName,
    required this.email,
    required this.schoolId,
    required this.schoolName,
    required this.subjectId,
    required this.subjectName,
    required this.roleId,
  });

  @override
  State<TaiKhoanIPhone131412> createState() =>
      _TaiKhoanIPhone131412State();
}

class _TaiKhoanIPhone131412State
    extends State<TaiKhoanIPhone131412> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _nextStep() async {
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập đầy đủ mật khẩu'),
        ),
      );
      return;
    }

    if (password.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mật khẩu phải có ít nhất 8 ký tự'),
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mật khẩu xác nhận không khớp'),
        ),
      );
      return;
    }

    final result = await Navigator.push<bool>(context,
    MaterialPageRoute(builder: (_) => TaiKhoanIPhone131411(
      fullName: widget.fullName,
      email: widget.email,
      password: password,
      schoolId: widget.schoolId,
      schoolName: widget.schoolName,
      subjectId: widget.subjectId,
      subjectName: widget.subjectName,
      roleId: widget.roleId,
    ),
  ),
);

if (result == true && mounted) {
  Navigator.pop(context, true);
}
}

  Widget _passwordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: 'Nhập $label',
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            suffixIcon: IconButton(
              onPressed: toggle,
              icon: Icon(
                obscure
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        foregroundColor: _navy,
        title: const Text(
          'Thông tin đăng nhập',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _StepHeader(activeStep: 2),
            const SizedBox(height: 28),

            const Center(
              child: Text(
                'Thông tin đăng nhập',
                style: TextStyle(
                  color: Color(0xFF096D26),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Email đăng nhập',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),

            TextField(
              readOnly: true,
              controller: TextEditingController(
                text: widget.email,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade200,
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 22),

            _passwordField(
              label: 'Mật khẩu',
              controller: _passwordController,
              obscure: _obscurePassword,
              toggle: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),

            _passwordField(
              label: 'Xác nhận mật khẩu',
              controller: _confirmPasswordController,
              obscure: _obscureConfirmPassword,
              toggle: () {
                setState(() {
                  _obscureConfirmPassword =
                      !_obscureConfirmPassword;
                });
              },
            ),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0x75AEE0F5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: _navy),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Mật khẩu phải có ít nhất 8 ký tự. '
                      'Hãy kiểm tra kỹ trước khi xác nhận tạo tài khoản.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      foregroundColor: Colors.black,
                      backgroundColor: const Color(0x99A7D1EF),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Quay lại'),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    onPressed: _nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA6E5B8),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Tiếp theo'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  final int activeStep;

  const _StepHeader({
    required this.activeStep,
  });

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF5DDA76);

    return Column(
      children: [
        SizedBox(
          height: 32,
          child: LayoutBuilder(
            builder: (context, constraints) {
              const radius = 16.0;
              final width = constraints.maxWidth;
              final center1 = radius;
              final center2 = width / 2;
              final center3 = width - radius;

              return Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: center1,
                    right: width - center3,
                    child: Container(
                      height: 2,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  Positioned(
                    left: center1,
                    width: center2 - center1,
                    child: Container(
                      height: 2,
                      color: activeStep >= 2
                          ? activeColor
                          : Colors.grey.shade300,
                    ),
                  ),
                  Positioned(
                    left: center2,
                    width: center3 - center2,
                    child: Container(
                      height: 2,
                      color: activeStep >= 3
                          ? activeColor
                          : Colors.grey.shade300,
                    ),
                  ),
                  Positioned(
                    left: center1 - radius,
                    child: _buildCircle(1, activeStep),
                  ),
                  Positioned(
                    left: center2 - radius,
                    child: _buildCircle(2, activeStep),
                  ),
                  Positioned(
                    left: center3 - radius,
                    child: _buildCircle(3, activeStep),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        
      ],
    );
  }

  Widget _buildCircle(int step, int activeStep) {
    final active = step <= activeStep;

    return CircleAvatar(
      radius: 16,
      backgroundColor: active
          ? const Color(0xFF5DDA76)
          : Colors.grey.shade300,
      child: Text(
        '$step',
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}