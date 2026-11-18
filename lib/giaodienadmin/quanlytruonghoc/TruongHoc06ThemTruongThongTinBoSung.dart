import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc07XacNhanThem.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc06ThemTruongThongTinBoSung extends StatefulWidget {
  const TruongHoc06ThemTruongThongTinBoSung({super.key});

  @override
  State<TruongHoc06ThemTruongThongTinBoSung> createState() =>
      _TruongHoc06ThemTruongThongTinBoSungState();
}

class _TruongHoc06ThemTruongThongTinBoSungState
    extends State<TruongHoc06ThemTruongThongTinBoSung> {
  final _emailController = TextEditingController(text: SchoolDraft.email);
  final _phoneController = TextEditingController(text: SchoolDraft.phoneNumber);
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController.addListener(
      () => SchoolDraft.email = _emailController.text,
    );
    _phoneController.addListener(
      () => SchoolDraft.phoneNumber = _phoneController.text,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 40),
            children: [
              const SchoolPageHeader(title: 'Thêm trường học'),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0x992540D8), width: 2),
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                margin: const EdgeInsets.only(bottom: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _stepProgress(2),
                    _field(
                      controller: _emailController,
                      label: 'Email liên hệ',
                      hint: 'Nhập email liên hệ',
                      keyboardType: TextInputType.emailAddress,
                      validator: validateSchoolEmail,
                    ),
                    _field(
                      controller: _phoneController,
                      label: 'Số điện thoại',
                      hint: 'Nhập số điện thoại',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: validateSchoolPhoneNumber,
                    ),
                  ],
                ),
              ),
              Center(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF728EE9),
                    foregroundColor: const Color(0xFF0E2C97),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 58,
                      vertical: 11,
                    ),
                  ),
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TruongHoc07XacNhanThem(),
                      ),
                    );
                  },
                  child: const Text('Tiếp theo'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepProgress(int current) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        children: [
          Row(
            children: [
              for (var step = 1; step <= 3; step++) ...[
                CircleAvatar(
                  radius: 16,
                  backgroundColor: step <= current
                      ? const Color(0xFF5DDA76)
                      : const Color(0xFFD9D9D9),
                  child: Text('$step'),
                ),
                if (step < 3)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: step < current
                          ? const Color(0xFF5DDA76)
                          : const Color(0xFFD9D9D9),
                    ),
                  ),
              ],
            ],
          ),
          const SizedBox(height: 7),
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Thông tin cơ bản',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  'Thông tin bổ sung',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  'Xác nhận',
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 8),
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            validator: validator,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: const Color(0x40D9D9D9),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.black54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
