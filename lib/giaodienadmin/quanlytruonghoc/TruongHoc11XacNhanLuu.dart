import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc12CapNhatThanhCong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_data.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/school_widgets.dart';

class TruongHoc11XacNhanLuu extends StatefulWidget {
  const TruongHoc11XacNhanLuu({super.key});

  @override
  State<TruongHoc11XacNhanLuu> createState() => _TruongHoc11XacNhanLuuState();
}

class _TruongHoc11XacNhanLuuState extends State<TruongHoc11XacNhanLuu> {
  bool _saving = false;

  Future<void> _save() async {
    final school = SchoolDraft.selectedSchool;
    if (school == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không tìm thấy trường cần cập nhật.')),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      await SchoolRepository.updateSchool(school.id, SchoolDraft.toPayload());
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TruongHoc12CapNhatThanhCong()),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không thể cập nhật trường: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: schoolPageBackground,
      body: SafeArea(
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF174D94)),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Lưu thay đổi?',
                  style: TextStyle(
                    color: schoolPrimaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Bạn có chắc chắn muốn lưu thay đổi thông tin của trường '
                  '${SchoolDraft.name}?',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _saving
                            ? null
                            : () => Navigator.pop(context),
                        child: const Text('Hủy'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _saving ? null : _save,
                        child: _saving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Lưu'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
