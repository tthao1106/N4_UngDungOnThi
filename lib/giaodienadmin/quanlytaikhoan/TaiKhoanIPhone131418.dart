
import 'package:flutter/material.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';

import 'TaiKhoanHocSinhStep2.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);

class TaiKhoanIPhone131418 extends StatefulWidget {
  const TaiKhoanIPhone131418({super.key});

  @override
  State<TaiKhoanIPhone131418> createState() =>
      TaiKhoanIPhone131418State();
}

class TaiKhoanIPhone131418State
    extends State<TaiKhoanIPhone131418> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  List<dynamic> _schools = [];
  dynamic _selectedSchool;

  bool _isLoading = true;
  bool _isNavigating = false;

  String _schoolId(dynamic school) {
    final map = school as Map<String, dynamic>;
    return (map['schoolId'] ??
            map['SchoolId'] ??
            map['id'] ??
            map['Id'] ??
            '')
        .toString();
  }

  String _schoolName(dynamic school) {
    final map = school as Map<String, dynamic>;
    return (map['schoolName'] ??
            map['SchoolName'] ??
            map['name'] ??
            map['Name'] ??
            '')
        .toString();
  }

  @override
  void initState() {
    super.initState();
    _loadSchools();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadSchools() async {
    try {
      final result = await AdminAccountService.getSchools();

      if (!mounted) return;

      setState(() {
        _schools = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không tải được danh sách trường: $e')),
      );
    }
  }

  void _nextStep() async {
    if (_isNavigating) return;

    final fullName = _nameController.text.trim();
    final email = _emailController.text.trim();

    if (fullName.isEmpty || email.isEmpty) {
      _showMessage('Vui lòng nhập họ tên và email');
      return;
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _showMessage('Email không hợp lệ');
      return;
    }

    if (_selectedSchool == null) {
      _showMessage('Vui lòng chọn trường');
      return;
    }

    setState(() {
      _isNavigating = true;
    });

    try {
      final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => TaiKhoanHocSinhStep2(
            fullName: fullName,
            email: email,
            schoolId: _schoolId(_selectedSchool),
            schoolName: _schoolName(_selectedSchool),
          ),
        ),
      );

      if (result == true && mounted) {
        Navigator.pop(context, true);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isNavigating = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _textField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0x40D9D9D9),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 13,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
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
        foregroundColor: _navy,
        elevation: 0,
        title: const Text(
          'Thêm tài khoản học sinh',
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
                  'Bước 1: Điền thông tin',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              _textField(
                label: 'Họ và tên',
                hint: 'Nhập họ và tên',
                controller: _nameController,
              ),

              _textField(
                label: 'Email',
                hint: 'Nhập email đăng nhập',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              const Text(
                'Trường',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 9),

              if (_isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: CircularProgressIndicator(),
                  ),
                )
              else
                DropdownButtonFormField<dynamic>(
                  value: _selectedSchool,
                  isExpanded: true,
                  decoration: InputDecoration(
                    hintText: 'Chọn trường',
                    filled: true,
                    fillColor: const Color(0x40D9D9D9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  items: _schools.map((school) {
                    return DropdownMenuItem<dynamic>(
                      value: school,
                      child: Text(
                        _schoolName(school),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedSchool = value;
                    });
                  },
                ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading || _isNavigating
                      ? null
                      : _nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF728EE9),
                    foregroundColor: const Color(0xFF0E2C97),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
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
