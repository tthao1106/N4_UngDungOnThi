import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De08SoanDeChiTietPhanII.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De15TaoDeBuoc4XemLai.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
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

/// Dữ liệu một câu hỏi trong ngân hàng
class _Question {
  final String code, text;
  final String? quickIcon; // biểu tượng "Xem nhanh"
  final String? usedNote; // ghi chú nếu câu đã có trong đề
  const _Question(this.code, this.text, {this.quickIcon, this.usedNote});
  bool get enabled => usedNote == null;
}

const _questions = [
  _Question('#Q-0112', 'Cho hàm số y = x⁴ − 4x² + 1. Xét tính đúng sai của các mệnh đề sau.',
      quickIcon: 'v2vm2g7i_expires_30_days.png'),
  _Question('#Q-0105', 'Cho hàm số y = (2x + 1)/(x − 1). Xét tính đúng sai của các mệnh đề sau.',
      quickIcon: 'hbd4zh76_expires_30_days.png'),
  _Question('#Q-0099', 'Cho hàm số y = x³ + 3x² − 9x + 5. Xét tính đúng sai của các mệnh đề sau.',
      quickIcon: '2sk8mzqp_expires_30_days.png'),
  _Question('#Q-0148', 'Cho hàm số f(x) = x³ − 3x. Xét tính đúng sai của các mệnh đề sau.',
      usedNote: 'Đã có trong đề · Câu 13'),
];

const _levels = ['Tất cả', 'Nhận biết', 'Thông hiểu', 'Vận dụng'];

class De10ChonCauHoiDanhSach extends StatefulWidget {
  const De10ChonCauHoiDanhSach({super.key});

  @override
  De10ChonCauHoiDanhSachState createState() => De10ChonCauHoiDanhSachState();
}

class De10ChonCauHoiDanhSachState extends State<De10ChonCauHoiDanhSach> {
  String textField1 = '';
  int selectedLevel = 3; // "Vận dụng"
  String? selectedCode = '#Q-0112'; // còn 1 vị trí trống nên chỉ chọn được 1 câu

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
                          _searchBox(),
                          _levelFilter(),
                          ..._questions.map(_questionCard),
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
              _img('nxfxqd5o_expires_30_days.png', 35),
              const SizedBox(width: 18),
              const Expanded(
                child: Text(
                  'Chọn câu hỏi',
                  style: TextStyle(color: _navy, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ]),
            const Padding(
              padding: EdgeInsets.only(top: 17, left: 27),
              child: Text(
                'Câu 16 · Đúng sai › Hàm số và đồ thị',
                style: TextStyle(color: _blue, fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );

  Widget _searchBox() => Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(children: [
          const SizedBox(width: 15),
          _img('2meo3os3_expires_30_days.png', 22, radius: 15),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: const TextStyle(
                  color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
              onChanged: (v) => setState(() => textField1 = v),
              decoration: const InputDecoration(
                hintText: 'Tìm kiếm câu hỏi...',
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
              ),
            ),
          ),
          const SizedBox(width: 4),
        ]),
      );

  /// "Tất cả" ôm vừa chữ, 3 mức độ còn lại chia đều phần còn lại
  Widget _levelFilter() => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          children: [
            for (int i = 0; i < _levels.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              i == 0 ? _levelChip(i) : Expanded(child: _levelChip(i)),
            ],
          ],
        ),
      );

  Widget _levelChip(int i) {
    final sel = i == selectedLevel;
    return ElevatedButton(
      onPressed: () => setState(() => selectedLevel = i),
      style: ElevatedButton.styleFrom(
        backgroundColor: sel ? _blue : Colors.white,
        foregroundColor: sel ? Colors.white : _navy,
        elevation: 0,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
        side: BorderSide(color: sel ? _blue : const Color(0xFF174D94)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(_levels[i],
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _pill(String text, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
        child: Text(text,
            style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold)),
      );

  Widget _questionCard(_Question q) {
    final selected = q.code == selectedCode;
    final Color border = selected
        ? _blue
        : q.enabled
            ? const Color(0xFFCBD5E1)
            : const Color(0xFFE5E7EB);
    final Widget checkbox = selected
        ? _img('1t4d6110_expires_30_days.png', 22, radius: 6)
        : Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF9AA6BD)),
              borderRadius: BorderRadius.circular(6),
            ),
          );

    final Widget footer = q.usedNote != null
        ? _pill(q.usedNote!, const Color(0xFFFDE8CF), const Color(0xFFB45309))
        : Row(mainAxisSize: MainAxisSize.min, children: [
            _img(q.quickIcon!, 14),
            const SizedBox(width: 4),
            const Text('Xem nhanh',
                style: TextStyle(color: _blue, fontSize: 12, fontWeight: FontWeight.bold)),
          ]);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: border, width: selected ? 2 : 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: q.enabled
            ? () => setState(() => selectedCode = selected ? null : q.code)
            : null,
        child: Padding(
          padding: EdgeInsets.all(selected ? 14 : 13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              checkbox,
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      _pill('Đúng sai', const Color(0xFFD4E8D1), const Color(0xFF168763)),
                      const SizedBox(width: 6),
                      _pill('Vận dụng', const Color(0xFFFDE8CF), const Color(0xFFB45309)),
                      const Spacer(),
                      Text(q.code, style: const TextStyle(color: _grey, fontSize: 11)),
                    ]),
                    const SizedBox(height: 6),
                    Text(q.text, style: const TextStyle(color: Colors.black, fontSize: 13)),
                    const SizedBox(height: 6),
                    footer,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomBar() {
    final count = selectedCode == null ? 0 : 1;
    return Container(
      width: double.infinity,
      color: const Color(0xFFF6F4F0),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Đã chọn $count câu',
                    style: const TextStyle(
                        color: _navy, fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                const Text('Còn trống 1 vị trí (Câu 16)',
                    style: TextStyle(color: _grey, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: count == 0
                  ? null
                  : () {
                      print('Pressed');
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xD10B7024),
                foregroundColor: Colors.white,
                disabledBackgroundColor: const Color(0xFFCBD5E1),
                disabledForegroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    _img('gtpwsrb5_expires_30_days.png', 18, radius: 10),
    const SizedBox(width: 8),
    Flexible(
      child: InkWell(
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (context) => const De15TaoDeBuoc4XemLai()));
        },
        child: const Text(
          'Thêm vào đề',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  ],
),
            ),
          ),
        ],
      ),
    );
  }
}