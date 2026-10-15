import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De07SoanDeTongQuanToan%20.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double w, double h, {double radius = 0}) => SizedBox(
      width: w,
      height: h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Dữ liệu một phần của đề
class _Part {
  final String roman, title, subtitle, count, points, total;
  final String minusIcon, plusIcon;
  final double plusWidth;
  final String? note;
  const _Part({
    required this.roman,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.points,
    required this.total,
    required this.minusIcon,
    required this.plusIcon,
    this.plusWidth = 28,
    this.note,
  });
}

const _parts = [
  _Part(
    roman: 'I', title: 'Phần I – Nhiều lựa chọn',
    subtitle: 'Chọn 1 trong 4 phương án A, B, C, D',
    count: '12', points: '0,25', total: '3,0',
    minusIcon: 'f5kkfipp_expires_30_days.png',
    plusIcon: 'j9ttedrm_expires_30_days.png', plusWidth: 22,
  ),
  _Part(
    roman: 'II', title: 'Phần II – Đúng sai',
    subtitle: 'Mỗi câu có 4 ý a), b), c), d)',
    count: '4', points: 'tối đa 1,0', total: '4,0',
    minusIcon: 'r8rqyuvt_expires_30_days.png',
    plusIcon: '15dldp7c_expires_30_days.png',
    note: 'Chấm theo số ý đúng: 1 ý 0,1 · 2 ý 0,25 · 3 ý 0,5 · 4 ý 1,0',
  ),
  _Part(
    roman: 'III', title: 'Phần III – Trả lời ngắn',
    subtitle: 'Đáp án là số, tối đa 4 ký tự',
    count: '6', points: '0,5', total: '3,0',
    minusIcon: '508uwe6t_expires_30_days.png',
    plusIcon: 'xv6z8j8r_expires_30_days.png',
  ),
];

const _steps = ['Thông tin', 'Cấu trúc', 'Chọn câu', 'Xem lại'];

class De05TaoDeBuoc2CauTrucToan extends StatefulWidget {
  const De05TaoDeBuoc2CauTrucToan({super.key});

  @override
  De05TaoDeBuoc2CauTrucToanState createState() => De05TaoDeBuoc2CauTrucToanState();
}

class De05TaoDeBuoc2CauTrucToanState extends State<De05TaoDeBuoc2CauTrucToan> {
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
                          ..._parts.map(_partCard),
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
              IconButton (icon: Icon(Icons.arrow_back),
              onPressed: ()
              {
                Navigator.pop(context);
              },),
              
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
                'Toán · 90 phút · theo quy định THPT quốc gia',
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
            final done = index == 0;
            final Widget badge = done
                ? _img('ws5iv9fe_expires_30_days.png', 22, 22, radius: 11)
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

  Widget _partCard(_Part p) => Container(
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
              ElevatedButton(
                onPressed: () {
                  print('Pressed');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDBE6FB),
                  foregroundColor: _navy,
                  elevation: 0,
                  minimumSize: const Size(40, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: Text(p.roman),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.title,
                        style: const TextStyle(
                            color: _navy, fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    Text(p.subtitle, style: const TextStyle(color: _grey, fontSize: 12)),
                  ],
                ),
              ),
            ]),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _stat('Số câu', _counter(p), flex: 4),
                const SizedBox(width: 8),
                _stat('Điểm / câu', _value(p.points, _navy), flex: 3),
                const SizedBox(width: 8),
                _stat('Tổng điểm', _value(p.total, _green), flex: 3),
              ],
            ),
            if (p.note != null) ...[
              const SizedBox(height: 10),
              Text(p.note!, style: const TextStyle(color: _grey, fontSize: 11)),
            ],
          ],
        ),
      );

  Widget _stat(String label, Widget child, {required int flex}) => Expanded(
        flex: flex,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F4F0),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: _grey, fontSize: 11)),
              const SizedBox(height: 6),
              FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: child),
            ],
          ),
        ),
      );

  Widget _value(String text, Color color) => Text(
        text,
        style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.bold),
      );

  Widget _counter(_Part p) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _img(p.minusIcon, 28, 28, radius: 14),
          const SizedBox(width: 10),
          Text(p.count,
              style: const TextStyle(color: _navy, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(width: 13),
          _img(p.plusIcon, p.plusWidth, 28, radius: 14),
        ],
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
          _img('r9oa74lp_expires_30_days.png', 20, 20, radius: 10),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Tổng: 22 câu · 10,0 điểm · 90 phút',
              style: TextStyle(color: _green, fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
        ]),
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const De07SoanDeTongQuanToan()),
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
                    const Flexible(
                        child: Text('Tiếp tục', maxLines: 1, overflow: TextOverflow.ellipsis)),
                    const SizedBox(width: 11),
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}