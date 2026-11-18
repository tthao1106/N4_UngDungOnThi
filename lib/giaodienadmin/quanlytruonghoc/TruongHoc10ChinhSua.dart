import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc11XacNhanLuu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc10ChinhSua extends StatefulWidget {
  const TruongHoc10ChinhSua({super.key});

  @override
  State<TruongHoc10ChinhSua> createState() => _TruongHoc10ChinhSuaState();
}

class _TruongHoc10ChinhSuaState extends State<TruongHoc10ChinhSua> {
  final _nameController = TextEditingController(text: SchoolDraft.name);
  final _idController = TextEditingController(
    text: SchoolDraft.selectedSchool?.id ?? '',
  );
  final _addressController = TextEditingController(text: SchoolDraft.address);
  final _emailController = TextEditingController(text: SchoolDraft.email);
  final _phoneController = TextEditingController(text: SchoolDraft.phoneNumber);
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() => SchoolDraft.name = _nameController.text);
    _addressController.addListener(
      () => SchoolDraft.address = _addressController.text,
    );
    _emailController.addListener(
      () => SchoolDraft.email = _emailController.text,
    );
    _phoneController.addListener(
      () => SchoolDraft.phoneNumber = _phoneController.text,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _addressController.dispose();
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
              const SchoolPageHeader(title: 'Chỉnh sửa trường học'),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0x992540D8), width: 2),
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                margin: const EdgeInsets.only(bottom: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _field(
                      controller: _nameController,
                      label: 'Tên trường',
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Vui lòng nhập tên trường.'
                          : null,
                    ),
                    _field(
                      controller: _idController,
                      label: 'Mã trường',
                      readOnly: true,
                    ),
                    _field(controller: _addressController, label: 'Địa chỉ'),
                    _field(
                      controller: _emailController,
                      label: 'Email liên hệ',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        if (email.isEmpty) return 'Vui lòng nhập email.';
                        if (!email.contains('@')) return 'Email chưa hợp lệ.';
                        return null;
                      },
                    ),
                    _field(
                      controller: _phoneController,
                      label: 'Số điện thoại',
                      keyboardType: TextInputType.phone,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 27),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFEFD6D6),
                        foregroundColor: const Color(0xFF3A1818),
                        side: const BorderSide(color: Color(0x33000000)),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 10,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Hủy'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xD10B7024),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 34,
                          vertical: 10,
                        ),
                      ),
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) return;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TruongHoc11XacNhanLuu(),
                          ),
                        );
                      },
                      child: const Text('Lưu'),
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

  Widget _field({
    required TextEditingController controller,
    required String label,
    bool readOnly = false,
    TextInputType? keyboardType,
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
            readOnly: readOnly,
            keyboardType: keyboardType,
            validator: validator,
            decoration: InputDecoration(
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
