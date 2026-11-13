import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';

class CaNhan03DoiMatKhau extends StatefulWidget {
  const CaNhan03DoiMatKhau({super.key});

  @override
  State<CaNhan03DoiMatKhau> createState() => _CaNhan03DoiMatKhauState();
}

class _CaNhan03DoiMatKhauState extends State<CaNhan03DoiMatKhau> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool _saving = false;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await AdminContentRepository.changePassword({
        'currentPassword': _current.text,
        'newPassword': _next.text,
      });
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Đã đổi mật khẩu.')));
        Navigator.pop(context);
      }
    } catch (error) {
      if (mounted) showAdminError(context, error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: adminBackground,
    appBar: AppBar(
      backgroundColor: adminBackground,
      title: const Text('Đổi mật khẩu'),
    ),
    body: Form(
      key: _form,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _passwordField(
            controller: _current,
            label: 'Mật khẩu hiện tại',
            validator: (value) => value == null || value.isEmpty
                ? 'Vui lòng nhập mật khẩu hiện tại.'
                : null,
          ),
          const SizedBox(height: 12),
          _passwordField(
            controller: _next,
            label: 'Mật khẩu mới',
            validator: (value) {
              if (value == null || value.length < 6) {
                return 'Mật khẩu mới cần ít nhất 6 ký tự.';
              }
              if (value == _current.text) {
                return 'Mật khẩu mới phải khác mật khẩu hiện tại.';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          _passwordField(
            controller: _confirm,
            label: 'Nhập lại mật khẩu mới',
            validator: (value) =>
                value != _next.text ? 'Mật khẩu nhập lại chưa khớp.' : null,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _saving ? null : _save,
            style: FilledButton.styleFrom(backgroundColor: adminBlue),
            child: _saving
                ? const CircularProgressIndicator()
                : const Text('Cập nhật mật khẩu'),
          ),
        ],
      ),
    ),
  );

  Widget _passwordField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
  }) => TextFormField(
    controller: controller,
    obscureText: true,
    validator: validator,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      filled: true,
      fillColor: Colors.white,
    ),
  );
}
