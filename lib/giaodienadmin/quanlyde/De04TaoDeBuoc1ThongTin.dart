import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De05TaoDeBuoc2CauTrucToan .dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _fieldBg = Color(0x40D9D9D9);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

class De04TaoDeBuoc1ThongTin extends StatefulWidget {
  const De04TaoDeBuoc1ThongTin({super.key});

  @override
  De04TaoDeBuoc1ThongTinState createState() => De04TaoDeBuoc1ThongTinState();
}

class De04TaoDeBuoc1ThongTinState extends State<De04TaoDeBuoc1ThongTin> {
  String textField1 = '';
  String textField3 = '';
  String textField4 = '';
  String textField5 = '';
  int selectedType = 0; // 0: Đề thi, 1: Đề ôn

  static const _steps = ['Thông tin', 'Cấu trúc', 'Chọn câu', 'Xem lại'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4F0),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _stepper(),
                          _label('Tên đề'),
                          _input('Đề thi thử THPT 2026 – Toán (Đề 01)',
                              (v) => setState(() => textField1 = v)),
                          _label('Môn học'),
                          _subjectBox(),
                          _infoBox(),
                          _label('Loại đề'),
                          _typeSelector(),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _label('Thời gian (phút)'),
                                    _input('90', (v) => setState(() => textField3 = v)),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _label('Năm thi'),
                                    _input('2026', (v) => setState(() => textField4 = v)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _label('Mô tả (không bắt buộc)'),
                          _input('Nhập mô tả ngắn về đề', (v) => setState(() => textField5 = v),
                              textColor: const Color(0xFF7A7A7A), vertical: 21),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _bottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _header() => Padding(
        padding: const EdgeInsets.only(top: 36),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(width: 27),
            IconButton (icon: Icon(Icons.arrow_back),
              onPressed: ()
              {
                Navigator.pop(context);
              },),
            const SizedBox(width: 18),
            const Expanded(
              child: Text(
                'Tạo đề mới',
                style: TextStyle(color: _navy, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );

  Widget _stepper() => Padding(
        padding: const EdgeInsets.fromLTRB(6, 0, 6, 12),
        child: Row(
          children: List.generate(_steps.length * 2 - 1, (i) {
            if (i.isOdd) return const SizedBox(width: 14);
            final index = i ~/ 2;
            final active = index == 0;
            return Expanded(
              child: Row(children: [
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: active ? _navy : Colors.white,
                    border: active ? null : Border.all(color: const Color(0xFF9AA6BD)),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: active ? Colors.white : const Color(0xFF9AA6BD),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    _steps[index],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: active ? _navy : _grey,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ]),
            );
          }),
        ),
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
        ),
      );

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.black),
      );

  Widget _input(String hint, ValueChanged<String> onChanged,
          {Color textColor = Colors.black, double vertical = 12}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          style: TextStyle(color: textColor, fontSize: 14),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            filled: true,
            fillColor: _fieldBg,
            contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: vertical),
            border: _border,
            enabledBorder: _border,
            focusedBorder: _border,
          ),
        ),
      );

  Widget _subjectBox() => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: _fieldBg,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Toán', style: TextStyle(color: Colors.black, fontSize: 14)),
            _img('jxaaj5kg_expires_30_days.png', 20, radius: 10),
          ],
        ),
      );

  Widget _infoBox() => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EFFB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Text(
          'Bố cục đề tự động theo cấu trúc thi THPT quốc gia của môn đã chọn.',
          style: TextStyle(color: _blue, fontSize: 12),
        ),
      );

  Widget _typeSelector() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _typeOption(0, 'Đề thi', 'Thi thử theo bố cục chuẩn')),
              const SizedBox(width: 10),
              Expanded(child: _typeOption(1, 'Đề ôn', 'Luyện tập theo chuyên đề')),
            ],
          ),
        ),
      );

  Widget _typeOption(int index, String title, String subtitle) {
    final sel = index == selectedType;
    return ElevatedButton(
      onPressed: () => setState(() => selectedType = index),
      style: ElevatedButton.styleFrom(
        backgroundColor: sel ? const Color(0xFFDBE6FB) : Colors.white,
        elevation: 0,
        padding: const EdgeInsets.all(13),
        side: BorderSide(color: sel ? _blue : const Color(0xFFCBD5E1)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                  color: sel ? _blue : _navy, fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(color: _grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar() => Container(
        width: double.infinity,
        color: const Color(0xFFF6F4F0),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.maybePop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEFD7D7),
                  foregroundColor: const Color(0xFF3A1818),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  side: const BorderSide(color: Colors.black),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Hủy'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const De05TaoDeBuoc2CauTrucToan()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xD10B7024),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Flexible(child: Text('Tiếp tục', maxLines: 1, overflow: TextOverflow.ellipsis)),
                    const SizedBox(width: 11),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}