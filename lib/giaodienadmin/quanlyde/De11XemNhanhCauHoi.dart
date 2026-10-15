import 'package:flutter/material.dart';

const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _red = Color(0xFFD92D20);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Một mệnh đề đúng/sai của câu hỏi
class _Statement {
  final String label, text;
  final bool isTrue;
  const _Statement(this.label, this.text, this.isTrue);
}

const _statements = [
  _Statement('a)', 'Hàm số có ba điểm cực trị.', true),
  _Statement('b)', 'Hàm số đồng biến trên khoảng (0; +∞).', false),
  _Statement('c)', 'Giá trị cực tiểu của hàm số bằng −3.', true),
  _Statement('d)', 'Đồ thị hàm số cắt trục hoành tại 2 điểm.', false),
];

class De11XemNhanhCauHoi extends StatefulWidget {
  const De11XemNhanhCauHoi({super.key});

  @override
  De11XemNhanhCauHoiState createState() => De11XemNhanhCauHoiState();
}

class De11XemNhanhCauHoiState extends State<De11XemNhanhCauHoi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0x80000000),
      body: SafeArea(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SingleChildScrollView(
            reverse: true,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header(),
                  const SizedBox(height: 14),
                  _tagsRow(),
                  const SizedBox(height: 14),
                  const Padding(
                    padding: EdgeInsets.only(right: 21),
                    child: Text(
                      'Cho hàm số y = x⁴ − 4x² + 1. Xét tính đúng sai của các mệnh đề sau.',
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ..._statements.map(_statementRow),
                  _actions(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() => Row(
        children: [
          const Expanded(
            child: Text(
              'Xem nhanh câu hỏi',
              style: TextStyle(color: _navy, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          _img('rs4i4jp8_expires_30_days.png', 22),
        ],
      );

  Widget _pill(String text, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
        child: Text(text,
            style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold)),
      );

  Widget _tagsRow() => Row(
        children: [
          _pill('Đúng sai', const Color(0xFFD4E8D1), _green),
          const SizedBox(width: 6),
          _pill('Vận dụng', const Color(0xFFFDE8CF), const Color(0xFFB45309)),
          const Spacer(),
          const Text('#Q-0112', style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
        ],
      );

  Widget _statementRow(_Statement s) {
    final accent = s.isTrue ? _green : _red;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: BoxDecoration(
        color: s.isTrue ? const Color(0xFFD4E8D1) : const Color(0xFFFDECEA),
        border: Border.all(color: accent),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(s.label,
              style: const TextStyle(color: _navy, fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(width: 11),
          Expanded(
            child: Text(s.text, style: const TextStyle(color: Colors.black, fontSize: 13)),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: s.isTrue ? const Color(0xFF14AE5C) : _red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              s.isTrue ? 'Đúng' : 'Sai',
              style: const TextStyle(
                  color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actions() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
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
                child: const Text('Đóng'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  print('Pressed');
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
                    _img('3oy89j9y_expires_30_days.png', 18, radius: 10),
                    const SizedBox(width: 8),
                    const Flexible(
                      child: Text('Chọn câu này', maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}