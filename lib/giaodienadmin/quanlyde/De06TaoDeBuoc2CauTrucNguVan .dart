import 'package:flutter/material.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Một phần của đề: tiêu đề, điểm và các dòng nội dung
class _Section {
  final String roman, title, score;
  final List<(String, String)> rows;
  final bool tappableRows;
  const _Section({
    required this.roman,
    required this.title,
    required this.score,
    required this.rows,
    this.tappableRows = false,
  });
}

const _sections = [
  _Section(
    roman: 'I',
    title: 'Phần I – Đọc hiểu',
    score: '4,0 điểm',
    tappableRows: true,
    rows: [
      ('1 văn bản ngữ liệu (văn học, nghị luận hoặc thông tin)', '1 bài'),
      ('Các câu hỏi nhỏ theo mức nhận biết → vận dụng', '4,0đ'),
    ],
  ),
  _Section(
    roman: 'II',
    title: 'Phần II – Viết',
    score: '6,0 điểm',
    rows: [
      ('Câu 1 · Nghị luận xã hội (≈200 chữ)', '2,0đ'),
      ('Câu 2 · Nghị luận văn học (≈600 chữ)', '4,0đ'),
    ],
  ),
];

const _steps = ['Thông tin', 'Cấu trúc', 'Chọn câu', 'Xem lại'];

class De06TaoDeBuoc2CauTrucNguVan extends StatefulWidget {
  const De06TaoDeBuoc2CauTrucNguVan({super.key});

  @override
  De06TaoDeBuoc2CauTrucNguVanState createState() => De06TaoDeBuoc2CauTrucNguVanState();
}

class De06TaoDeBuoc2CauTrucNguVanState extends State<De06TaoDeBuoc2CauTrucNguVan> {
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
                          ..._sections.map(_sectionCard),
                          _note(),
                          _summary(),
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
        padding: const EdgeInsets.fromLTRB(0, 36, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const SizedBox(width: 27),
              _img('mqe5j11f_expires_30_days.png', 35),
              const SizedBox(width: 18),
              const Expanded(
                child: Text(
                  'Cấu trúc đề',
                  style: TextStyle(color: _navy, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ]),
            const Padding(
              padding: EdgeInsets.only(top: 17, left: 27),
              child: Text(
                'Ngữ văn · 120 phút · theo quy định THPT quốc gia',
                style: TextStyle(color: _blue, fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );

  /// Bước 1 đã xong (ảnh), bước 2 đang chọn, bước 3-4 chưa tới
  Widget _stepper() => Padding(
        padding: const EdgeInsets.fromLTRB(6, 0, 6, 12),
        child: Row(
          children: List.generate(_steps.length * 2 - 1, (i) {
            if (i.isOdd) return const SizedBox(width: 14);
            final index = i ~/ 2;
            final active = index == 1;
            final Widget badge = index == 0
                ? _img('j08i7gkt_expires_30_days.png', 22, radius: 11)
                : Container(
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
                  );
            return Expanded(
              child: Row(children: [
                badge,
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

  Widget _sectionCard(_Section s) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF174D94)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              _flatButton(
                onPressed: () {
                  print('Pressed');
                },
                bg: const Color(0xFFDFF0DC),
                radius: 18,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minSize: const Size(40, 36),
                child: Text(
                  s.roman,
                  style: const TextStyle(color: _navy, fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  s.title,
                  style: const TextStyle(color: _navy, fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFD4E8D1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  s.score,
                  style: const TextStyle(color: _green, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ]),
            const SizedBox(height: 10),
            for (int i = 0; i < s.rows.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              _row(s.rows[i].$1, s.rows[i].$2, tappable: s.tappableRows),
            ],
          ],
        ),
      );

  Widget _row(String text, String value, {required bool tappable}) {
    final content = Row(children: [
      Expanded(
        child: Text(text, style: const TextStyle(color: Colors.black, fontSize: 13)),
      ),
      const SizedBox(width: 12),
      Text(value, style: const TextStyle(color: _green, fontSize: 13, fontWeight: FontWeight.bold)),
    ]);
    if (!tappable) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F4F0),
          borderRadius: BorderRadius.circular(10),
        ),
        child: content,
      );
    }
    return SizedBox(
      width: double.infinity,
      child: _flatButton(
        onPressed: () {
          print('Pressed');
        },
        bg: const Color(0xFFF6F4F0),
        radius: 10,
        padding: const EdgeInsets.all(10),
        child: content,
      ),
    );
  }

  Widget _note() => SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _flatButton(
            onPressed: () {
              print('Pressed');
            },
            bg: Colors.white,
            radius: 10,
            side: const BorderSide(color: Color(0xFFCBD5E1)),
            padding: const EdgeInsets.all(11),
            child: Row(children: [
              _img('0yldh4a2_expires_30_days.png', 16, radius: 10),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Cấu trúc môn Ngữ văn cố định theo quy định, không thể thay đổi số câu.',
                  style: TextStyle(color: _grey, fontSize: 12),
                ),
              ),
            ]),
          ),
        ),
      );

  Widget _summary() => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFD4E8D1),
          border: Border.all(color: _green),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(children: [
          _img('55r142o0_expires_30_days.png', 20, radius: 10),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Tổng: 2 phần · 10,0 điểm · 120 phút',
              style: TextStyle(color: _green, fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
        ]),
      );

  /// ElevatedButton phẳng dùng chung cho huy hiệu, dòng nội dung và ghi chú
  Widget _flatButton({
    required VoidCallback onPressed,
    required Color bg,
    required double radius,
    required EdgeInsets padding,
    required Widget child,
    BorderSide side = BorderSide.none,
    Size minSize = Size.zero,
  }) =>
      ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          elevation: 0,
          minimumSize: minSize,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: padding,
          side: side,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        ),
        child: child,
      );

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
                child: const Text('Quay lại'),
              ),
            ),
            const SizedBox(width: 16),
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
                    const Flexible(
                        child: Text('Tiếp tục', maxLines: 1, overflow: TextOverflow.ellipsis)),
                    const SizedBox(width: 11),
                    _img('qef5yc8t_expires_30_days.png', 18, radius: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}