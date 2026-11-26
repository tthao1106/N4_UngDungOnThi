import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/services/auth_service.dart';

class StudentProfile {
  static final ValueNotifier<Map<String, String>> data = ValueNotifier({
    'name': '',
    'studentId': '',
    'email': '',
    'schoolId': '',
    'phone': '',
    'school': '',
    'class': '12A1',
  });
  static Future<void>? _loadFuture;

  static void update(Map<String, String> values) {
    data.value = {...data.value, ...values};
  }

  static Future<void> load() async {
    final pendingLoad = _loadFuture;
    if (pendingLoad != null) {
      return pendingLoad;
    }

    final request = _loadFromApi();
    _loadFuture = request;
    try {
      await request;
    } finally {
      if (identical(_loadFuture, request)) {
        _loadFuture = null;
      }
    }
  }

  static Future<void> _loadFromApi() async {
    final profile = await AuthService.getProfile();
    final name = profile['fullName']?.toString().trim() ?? '';
    if (name.isEmpty) {
      throw Exception('API không trả về họ tên tài khoản');
    }

    update({
      'name': name,
      'studentId': profile['accountId']?.toString() ?? '',
      'email': profile['email']?.toString() ?? '',
      'schoolId': profile['schoolId']?.toString() ?? '',
      'school': profile['schoolName']?.toString() ?? '',
    });
  }
}

class ChinhSuaThongTinCaNhan extends StatefulWidget {
  const ChinhSuaThongTinCaNhan({super.key});

  @override
  ChinhSuaThongTinCaNhanState createState() => ChinhSuaThongTinCaNhanState();
}

class ChinhSuaThongTinCaNhanState extends State<ChinhSuaThongTinCaNhan> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _studentId;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _school;
  late final TextEditingController _className;

  @override
  void initState() {
    super.initState();
    final data = StudentProfile.data.value;

    _name = TextEditingController(text: data['name']);
    _studentId = TextEditingController(text: data['studentId']);
    _email = TextEditingController(text: data['email']);
    _phone = TextEditingController(text: data['phone']);
    _school = TextEditingController(text: data['school']);
    _className = TextEditingController(text: data['class']);
  }

  @override
  void dispose() {
    _name.dispose();
    _studentId.dispose();
    _email.dispose();
    _phone.dispose();
    _school.dispose();
    _className.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    StudentProfile.update({
      'name': _name.text.trim(),
      'studentId': _studentId.text.trim(),
      'email': _email.text.trim(),
      'phone': _phone.text.trim(),
      'school': _school.text.trim(),
      'class': _className.text.trim(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đã cập nhật thông tin trong ứng dụng')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: const Color(0xFFF8FAFD),
      ),
      appBar: AppBar(
        title: const Text(
          'Chỉnh sửa thông tin cá nhân',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF8FAFD),
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCECFB),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 55,
                    color: Color(0xFF5B91B9),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Hồ sơ học sinh',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(height: 26),
              _field('Họ và tên', _name, Icons.badge_outlined, required: true),
              _field(
                'Mã số học sinh / MSSV',
                _studentId,
                Icons.numbers_rounded,
              ),
              _field(
                'Email',
                _email,
                Icons.email_outlined,
                keyboard: TextInputType.emailAddress,
              ),
              _field(
                'Số điện thoại',
                _phone,
                Icons.phone_outlined,
                keyboard: TextInputType.phone,
              ),
              _field('Trường học', _school, Icons.school_outlined),
              _field('Lớp', _className, Icons.groups_outlined),
              const SizedBox(height: 12),
              SizedBox(
                height: 55,
                child: FilledButton.icon(
                  onPressed: _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF438E82),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: const Icon(Icons.save_rounded),
                  label: const Text(
                    'Lưu thay đổi',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller,
    IconData icon, {
    bool required = false,
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xFF438E82)),
          filled: true,
          fillColor: StudentTheme.surface(context),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFE5EAF0)),
          ),
        ),
        validator: (value) {
          final text = value?.trim() ?? '';

          if (required && text.isEmpty) {
            return 'Vui lòng nhập $label';
          }

          if (label == 'Email' &&
              text.isNotEmpty &&
              !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)) {
            return 'Email không hợp lệ';
          }

          if (label == 'Số điện thoại' &&
              text.isNotEmpty &&
              !RegExp(r'^[0-9]{9,11}$').hasMatch(text)) {
            return 'Số điện thoại không hợp lệ';
          }

          return null;
        },
      ),
    );
  }
}
