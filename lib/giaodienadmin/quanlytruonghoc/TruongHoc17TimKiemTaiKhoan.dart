import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc17TimKiemTaiKhoan extends StatefulWidget {
  const TruongHoc17TimKiemTaiKhoan({super.key});

  @override
  State<TruongHoc17TimKiemTaiKhoan> createState() =>
      _TruongHoc17TimKiemTaiKhoanState();
}

class _TruongHoc17TimKiemTaiKhoanState
    extends State<TruongHoc17TimKiemTaiKhoan> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Column(
          children: [
            const SchoolPageHeader(title: 'Tìm kiếm tài khoản'),
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Tên, email, chức vụ, môn học...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onSubmitted: (query) => Navigator.pop(context, query),
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, _controller.text),
              child: const Text('Áp dụng'),
            ),
          ],
        ),
      ),
    );
  }
}
