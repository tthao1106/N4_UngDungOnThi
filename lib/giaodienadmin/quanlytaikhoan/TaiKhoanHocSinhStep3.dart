
import 'package:flutter/material.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';

const _navy = Color(0xFF072C56);
const _blue = Color(0xFF144497);
const _background = Color(0xFFF6F4F0);

class TaiKhoanHocSinhStep3 extends StatefulWidget {
  final String fullName;
  final String email;
  final String schoolId;
  final String schoolName;
  final String password;

  const TaiKhoanHocSinhStep3({
    super.key,
    required this.fullName,
    required this.email,
    required this.schoolId,
    required this.schoolName,
    required this.password,
  });

  @override
  State<TaiKhoanHocSinhStep3> createState() =>
      _TaiKhoanHocSinhStep3State();
}

class _TaiKhoanHocSinhStep3State
    extends State<TaiKhoanHocSinhStep3> {
  bool _isSubmitting = false;

  Future<void> _createAccount() async {
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    try {
      await AdminAccountService.createAccount(
        fullName: widget.fullName,
        email: widget.email,
        password: widget.password,
        roleId: 'R01',
        schoolId: widget.schoolId,
      );

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tạo tài khoản thành công',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
            content: Text(
              'Đã tạo tài khoản học sinh cho ${widget.fullName}.',
            ),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Hoàn tất'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: _navy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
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
          'Xác nhận thông tin',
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
                  'Bước 3: Xác nhận tài khoản',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              _info('Họ và tên', widget.fullName),
              _info('Email đăng nhập', widget.email),
              _info('Trường', widget.schoolName),
              _info('Vai trò', 'Học sinh'),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF728EE9),
                    foregroundColor: const Color(0xFF0E2C97),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Xác nhận tạo tài khoản',
                          style: TextStyle(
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
    );
  }
}
