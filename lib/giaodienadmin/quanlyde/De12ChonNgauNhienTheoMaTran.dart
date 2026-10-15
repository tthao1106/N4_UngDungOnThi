import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De15TaoDeBuoc4XemLai.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _border = Color(0xFFCBD5E1);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double w, double h, {double radius = 0}) => SizedBox(
      width: w,
      height: h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

const _topics = [
  'Hàm số và đồ thị',
  'Mũ và Logarit',
  'Nguyên hàm – Tích phân',
  'Hình học không gian',
  'Tọa độ Oxyz',
  'Xác suất – Thống kê',
];

/// Một mức độ khó: nhãn, màu, số câu có sẵn, số câu cần bốc và 2 nút −/+
class _Level {
  final String name, available, count, minusIcon, plusIcon;
  final Color bg, fg;
  const _Level(this.name, this.bg, this.fg, this.available, this.count, this.minusIcon,
      this.plusIcon);
}

const _levels = [
  _Level('Nhận biết', Color(0xFFD4E8D1), _green, '120', '1',
      'sjm0lusd_expires_30_days.png', 'ixanugcu_expires_30_days.png'),
  _Level('Thông hiểu', Color(0xFFD6E4F7), _blue, '98', '2',
      '71xok9c3_expires_30_days.png', 'ngqo1de7_expires_30_days.png'),
  _Level('Vận dụng', Color(0xFFFDE8CF), Color(0xFFB45309), '74', '2',
      '3hjtvyy4_expires_30_days.png', 'a48r3fal_expires_30_days.png'),
  _Level('Vận dụng cao', Color(0xFFF8D7D3), Color(0xFFB42318), '31', '1',
      'gr5w313y_expires_30_days.png', 'ana11nad_expires_30_days.png'),
];

/// Hai tùy chọn dạng công tắc: nội dung và ảnh công tắc
const _options = [
  ('Loại trừ các câu đã có trong đề này', 'knajrv1g_expires_30_days.png'),
  ('Không lặp câu đã dùng ở đề thi thử khác', 'x8jq30dz_expires_30_days.png'),
];

class De12ChonNgauNhienTheoMaTran extends StatefulWidget {
  const De12ChonNgauNhienTheoMaTran({super.key});

  @override
  De12ChonNgauNhienTheoMaTranState createState() => De12ChonNgauNhienTheoMaTranState();
}

class De12ChonNgauNhienTheoMaTranState extends State<De12ChonNgauNhienTheoMaTran> {
  // Chuyên đề được chọn mặc định giống thiết kế gốc
  final Set<String> _selectedTopics = {
    'Hàm số và đồ thị',
    'Mũ và Logarit',
    'Nguyên hàm – Tích phân',
  };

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
                          _title('Chuyên đề'),
                          const SizedBox(height: 8),
                          _topicChips(),
                          const SizedBox(height: 12),
                          _difficultyHeader(),
                          const SizedBox(height: 8),
                          ..._levels.map(_levelRow),
                          const SizedBox(height: 4),
                          ..._options.map(_optionRow),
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
              _img('xzi48z7u_expires_30_days.png', 35, 35),
              const SizedBox(width: 18),
              const Expanded(
                child: Text(
                  'Chọn ngẫu nhiên',
                  style: TextStyle(color: _navy, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ]),
            const Padding(
              padding: EdgeInsets.only(top: 17, left: 27),
              child: Text(
                'Phần III – Trả lời ngắn · Toán · cần 6 câu',
                style: TextStyle(color: _blue, fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );

  Widget _title(String text) => Text(
        text,
        style: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
      );

  Widget _topicChips() => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _topics.map((t) {
          final sel = _selectedTopics.contains(t);
          return ElevatedButton(
            onPressed: () => setState(
                () => sel ? _selectedTopics.remove(t) : _selectedTopics.add(t)),
            style: ElevatedButton.styleFrom(
              backgroundColor: sel ? _blue : Colors.white,
              foregroundColor: sel ? Colors.white : _navy,
              elevation: 0,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              side: BorderSide(color: sel ? _blue : const Color(0xFF174D94)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(t),
          );
        }).toList(),
      );

  Widget _difficultyHeader() => Row(
        children: [
          Expanded(child: _title('Phân bổ theo độ khó')),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFD4E8D1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Tổng 6/6 câu',
              style: TextStyle(color: _green, fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      );

  Widget _levelRow(_Level l) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                decoration: BoxDecoration(
                  color: l.bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    l.name,
                    style: TextStyle(color: l.fg, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text('có ${l.available} câu', style: const TextStyle(color: _grey, fontSize: 11)),
            const Spacer(),
            _img(l.minusIcon, 28, 28, radius: 14),
            const SizedBox(width: 10),
            Text(l.count,
                style: const TextStyle(color: _navy, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            _img(l.plusIcon, 28, 28, radius: 14),
          ],
        ),
      );

  Widget _optionRow((String, String) o) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(o.$1, style: const TextStyle(color: Colors.black, fontSize: 13)),
            ),
            const SizedBox(width: 12),
            _img(o.$2, 40, 22, radius: 11),
          ],
        ),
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
                child: const Text('Hủy'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const De15TaoDeBuoc4XemLai()));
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
                    _img('iooqh6fz_expires_30_days.png', 18, 18, radius: 10),
                    const SizedBox(width: 8),
                    const Flexible(

                      child: Text('Bốc ngẫu nhiên', maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}