
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131413.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131418.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131419.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone13149.dart';

class TaiKhoanIPhone131415 extends StatefulWidget {
  const TaiKhoanIPhone131415({super.key});

  @override
  State<TaiKhoanIPhone131415> createState() =>
      TaiKhoanIPhone131415State();
}

class TaiKhoanIPhone131415State
    extends State<TaiKhoanIPhone131415> {
  static const Color _background = Color(0xFFF6F4F0);
  static const Color _green = Color(0xFF17AD5D);
  static const Color _titleGreen = Color(0xFF0D9046);
  static const Color _black = Color(0xFF000000);
  static const Color _white = Color(0xFFFFFFFF);
  static const Color _cancelColor = Color(0xFFCFB2B2);

  Widget _accountCard({
    required String imageUrl,
    required String title,
    required String description,
    required VoidCallback onTap,
    double imageSize = 50,
    double verticalPadding = 16,
    double horizontalMargin = 23,
    bool centerText = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.only(
            left: horizontalMargin,
            right: horizontalMargin,
            bottom: 23,
          ),
          padding: EdgeInsets.symmetric(
            vertical: verticalPadding,
            horizontal: 18,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: _green, width: 1),
            borderRadius: BorderRadius.circular(10),
            color: _white,
          ),
          child: Row(
            children: [
              SizedBox(
                width: imageSize,
                height: imageSize,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.account_circle,
                      size: 45,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: centerText
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      description,
                      style: const TextStyle(
                        color: _black,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openTeacherForm(String roleId) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => TaiKhoanIPhone131413(
          initialRoleId: roleId,
        ),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _openStudentForm() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const TaiKhoanIPhone131418(),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _openAdminForm() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const TaiKhoanIPhone131419(),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  void _cancel() {
    Navigator.pop(context, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 44, bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 268,
                margin: const EdgeInsets.only(bottom: 38),
                child: const Text(
                  'Vui lòng chọn tài khoản bạn muốn thêm',
                  style: TextStyle(
                    color: _titleGreen,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // Giáo viên
              _accountCard(
                imageUrl:
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/n4iijnyj_expires_30_days.png',
                title: 'Giáo viên',
                description: 'Tạo tài khoản giáo viên',
                imageSize: 45,
                onTap: () => _openTeacherForm('R02'),
              ),

              // Trưởng bộ môn
              _accountCard(
                imageUrl:
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/n4iijnyj_expires_30_days.png',
                title: 'Trưởng bộ môn',
                description: 'Tạo tài khoản trưởng bộ môn',
                imageSize: 45,
                onTap: () => _openTeacherForm('R03'),
              ),

              // Học sinh
              _accountCard(
                imageUrl:
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4kx6rqnc_expires_30_days.png',
                title: 'Học sinh',
                description: 'Liên kết với trường học',
                imageSize: 50,
                verticalPadding: 15,
                onTap: _openStudentForm,
              ),

              // Quản trị viên
              _accountCard(
                imageUrl:
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6fdr6poa_expires_30_days.png',
                title: 'Quản trị viên',
                description: 'Quản lý hệ thống',
                imageSize: 50,
                onTap: _openAdminForm,
              ),

              // Hủy
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _cancel,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 23),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: _cancelColor,
                    ),
                    child: const Text(
                      'Hủy',
                      style: TextStyle(
                        color: _black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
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
