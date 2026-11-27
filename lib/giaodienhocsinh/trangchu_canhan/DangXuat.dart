
import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhap.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class DangXuat extends StatefulWidget {
  final Future<String?> Function()? onLogout;

  const DangXuat({super.key, this.onLogout});

  @override
  DangXuatState createState() => DangXuatState();
}

class DangXuatState extends State<DangXuat> {
  bool _loading = false;

  Future<void> _logout() async {
    if (_loading) return;

    if (widget.onLogout == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Chưa kết nối chức năng đăng xuất tài khoản. '
            'Hãy truyền onLogout từ hệ thống đăng nhập.',
          ),
        ),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      final messenger = ScaffoldMessenger.of(context);
      final warning = await widget.onLogout!();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) => const DangNhap(),
        ),
        (_) => false,
      );
      if (warning != null) {
        messenger.showSnackBar(SnackBar(content: Text(warning)));
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đăng xuất thất bại: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: const Color(0xFFF8FAFD)),
      appBar: AppBar(
        title: const Text(
          'Đăng xuất',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF8FAFD),
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0D405070),
                      blurRadius: 22,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFE8E4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        size: 55,
                        color: Color(0xFFCB7776),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Bạn muốn đăng xuất?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF30394B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Bạn sẽ cần đăng nhập lại để tiếp tục '
                      'sử dụng tài khoản của mình.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF788395),
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton.icon(
                        onPressed: _loading ? null : _logout,
                        style: FilledButton.styleFrom(
                          backgroundColor:
                              const Color(0xFFCB7776),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: _loading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.logout_rounded),
                        label: const Text(
                          'Đăng xuất',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: OutlinedButton(
                        onPressed: _loading
                            ? null
                            : () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Color(0xFFDCE3EB),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Hủy',
                          style: TextStyle(
                            color: Color(0xFF30394B),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
