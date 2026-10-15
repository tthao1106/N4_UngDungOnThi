import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu07ThemThanhCong.dart';

class TaiLieu04ThemTaiLieu extends StatefulWidget {
  const TaiLieu04ThemTaiLieu({super.key});

  @override
  TaiLieu04ThemTaiLieuState createState() => TaiLieu04ThemTaiLieuState();
}

class TaiLieu04ThemTaiLieuState extends State<TaiLieu04ThemTaiLieu> {
  String textField1 = '';
  String textField2 = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    color: const Color(0xFFF6F4F0),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _header(),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 48,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _textField(
                                    label: 'Tiêu đề tài liệu',
                                    hint: 'Nhập tiêu đề',
                                    backgroundColor: const Color(0xFFFFFFFF),
                                    onChanged: (value) {
                                      setState(() => textField1 = value);
                                    },
                                  ),
                                  _textField(
                                    label: 'Môn học',
                                    hint: 'Toán',
                                    backgroundColor: const Color(0xFFECECEC),
                                    onChanged: (value) {
                                      setState(() => textField2 = value);
                                    },
                                  ),
                                  _dropdownField(
                                    label: 'Chuyên đề',
                                    value: 'Hàm số và đồ thị',
                                  ),
                                  _documentTypeField(),
                                  _uploadArea(),
                                  _dropdownField(
                                    label: 'Trạng thái hiển thị',
                                    value: 'Công khai cho mọi học sinh',
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    height: 4,
                                    width: double.infinity,
                                    child: const SizedBox(),
                                  ),
                                  _saveButton(),
                                ],
                              ),
                            ),
                          ),
                        ],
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

  Widget _header() {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          margin: const EdgeInsets.only(bottom: 13, left: 27),
          child: Row(
            children: [
              InkWell(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  margin: const EdgeInsets.only(right: 18),
                  width: 35,
                  height: 35,
                  child: Image.network(
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/k1aqsi6g_expires_30_days.png',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const Text(
                'Thêm tài liệu',
                style: TextStyle(
                  color: Color(0xFF072C56),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textField({
    required String label,
    required String hint,
    required Color backgroundColor,
    required ValueChanged<String> onChanged,
  }) {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: Text(
                label,
                style: const TextStyle(color: Color(0xFF072C56), fontSize: 13),
              ),
            ),
            IntrinsicHeight(
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF000000), width: 1),
                  borderRadius: BorderRadius.circular(12),
                  color: backgroundColor,
                ),
                width: double.infinity,
                child: TextField(
                  style: const TextStyle(color: Color(0xFF000000), fontSize: 14),
                  onChanged: onChanged,
                  decoration: InputDecoration(
                    hintText: hint,
                    isDense: true,
                    contentPadding: const EdgeInsets.only(
                      top: 13,
                      bottom: 13,
                      left: 15,
                      right: 15,
                    ),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdownField({required String label, required String value}) {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: Text(
                label,
                style: const TextStyle(color: Color(0xFF072C56), fontSize: 13),
              ),
            ),
            IntrinsicHeight(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF000000), width: 1),
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xFFFFFFFF),
                ),
                padding: const EdgeInsets.only(
                  top: 13,
                  bottom: 13,
                  left: 15,
                  right: 15,
                ),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        color: Color(0xFF000000),
                        fontSize: 14,
                      ),
                    ),
                    const Text(
                      '▾',
                      style: TextStyle(color: Color(0xFF757575), fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _documentTypeField() {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: const Text(
                'Loại tài liệu',
                style: TextStyle(color: Color(0xFF072C56), fontSize: 13),
              ),
            ),
            IntrinsicHeight(
              child: SizedBox(
                width: double.infinity,
                child: Row(
                  children: [
                    _typeOption('Lý thuyết', selected: true, expanded: true),
                    _typeOption('Công thức', expanded: true),
                    _typeOption('PDF'),
                    _typeOption('Video', marginRight: false),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeOption(
    String label, {
    bool selected = false,
    bool expanded = false,
    bool marginRight = true,
  }) {
    final child = IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: selected
              ? null
              : Border.all(color: const Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(16),
          color: selected ? const Color(0xFF0D99FF) : const Color(0xFFFFFFFF),
        ),
        padding: expanded
            ? EdgeInsets.symmetric(vertical: selected ? 7 : 8)
            : const EdgeInsets.only(top: 8, bottom: 8, left: 15, right: 15),
        margin: marginRight ? const EdgeInsets.only(right: 8) : null,
        width: expanded ? double.infinity : null,
        child: Column(
          crossAxisAlignment: expanded ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected
                    ? const Color(0xFFFFFFFF)
                    : const Color(0xFF072C56),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
    final option = InkWell(
      onTap: () {
        print('Pressed');
      },
      child: expanded
          ? child
          : IntrinsicWidth(child: child),
    );

    return expanded ? Expanded(child: option) : option;
  }

  Widget _uploadArea() {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF0D99FF), width: 1),
          borderRadius: BorderRadius.circular(15),
          color: const Color(0xFFFFFFFF),
        ),
        padding: const EdgeInsets.symmetric(vertical: 33),
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              child: const Text(
                '⬆ Chọn tệp để tải lên',
                style: TextStyle(
                  color: Color(0xFF0D99FF),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Text(
              'PDF, DOCX, MP4 • tối đa 50 MB',
              style: TextStyle(color: Color(0xFF757575), fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _saveButton() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TaiLieu07ThemThanhCong(),
          ),
        );
      },
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: const Color(0xFF0D99FF),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          width: double.infinity,
          child: const Column(
            children: [
              Text(
                'Lưu tài liệu',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
