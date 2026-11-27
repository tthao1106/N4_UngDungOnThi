
import 'package:flutter/material.dart';

import 'package:ungdungonthi/services/admin_account_service.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131410.dart';

const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);

class TaiKhoanIPhone131411 extends StatefulWidget {
  final String fullName;
  final String email;
  final String password;
  final String schoolId;
  final String schoolName;
  final String subjectId;
  final String subjectName;
  final String roleId;

  const TaiKhoanIPhone131411({
    super.key,
    required this.fullName,
    required this.email,
    required this.password,
    required this.schoolId,
    required this.schoolName,
    required this.subjectId,
    required this.subjectName,
    required this.roleId,
  });

  @override
  State<TaiKhoanIPhone131411> createState() =>
      _TaiKhoanIPhone131411State();
}

class _TaiKhoanIPhone131411State
    extends State<TaiKhoanIPhone131411> {
  bool _isSubmitting = false;

  String get _roleName {
    return widget.roleId == 'R03'
        ? 'Trưởng bộ môn'
        : 'Giáo viên';
  }

  Future<void> _createAccount() async {
    if (_isSubmitting) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final result = await AdminAccountService.createAccount(
        fullName: widget.fullName,
        email: widget.email,
        password: widget.password,
        roleId: widget.roleId,
        schoolId: widget.schoolId,
        subjectId: widget.subjectId,
      );

      if (!mounted) return;

      final accountId = result['accountId']?.toString();

      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: const Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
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
              accountId != null
                  ? 'Đã tạo tài khoản giáo viên với mã: $accountId'
                  : 'Tài khoản đã được tạo thành công.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Đóng'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      // Quay về màn hình danh sách sau khi tạo thành công.
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
          backgroundColor: Colors.red.shade700,
          duration: const Duration(seconds: 4),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 22,
        right: 22,
        bottom: 16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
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
        elevation: 0,
        foregroundColor: _navy,
        title: const Text(
          'Xác nhận thông tin',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          child: Column(
            children: [
              const _StepHeader(activeStep: 3),
              const SizedBox(height: 25),

              const Text(
                'Xác nhận thông tin',
                style: TextStyle(
                  color: Color(0xFF096D26),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                  top: 22,
                  bottom: 15,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color(0x75AEE0F5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 19,
                        bottom: 23,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.account_circle,
                            size: 55,
                            color: _navy,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Thông tin tài khoản',
                            style: TextStyle(
                              color: Color(0xFF0D2A8B),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _infoRow('Họ tên', widget.fullName),
                    _infoRow('Email', widget.email),
                    _infoRow('Trường', widget.schoolName),
                    _infoRow('Vai trò', _roleName),
                    _infoRow('Môn giảng dạy', widget.subjectName),

                    const Padding(
                      padding: EdgeInsets.only(
                        left: 22,
                        bottom: 12,
                      ),
                      child: Text(
                        'Mật khẩu: Đã thiết lập',
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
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
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0x99A7D1EF),
                        foregroundColor: Colors.black,
                        side: BorderSide.none,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Quay lại'),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: ElevatedButton(
                      onPressed:
                          _isSubmitting ? null : _createAccount,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA6E5B8),
                        foregroundColor: Colors.black,
                        disabledBackgroundColor:
                            Colors.grey.shade400,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.black,
                              ),
                            )
                          : const Text('Xác nhận'),
                    ),
                  ),
                ],
              ),
            ],
          ),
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
