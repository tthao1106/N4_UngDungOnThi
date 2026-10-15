import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De10ChonCauHoiDanhSach.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

// Màu 4 mức độ: nhận biết, thông hiểu, vận dụng, vận dụng cao
const _levelColors = [
  Color(0xFF14AE5C),
  Color(0xFF3B6FD4),
  Color(0xFFF59E0B),
  Color(0xFFD92D20),
];

Widget _img(String file, double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Dữ liệu một chuyên đề: tên, số câu, biểu tượng, tỉ lệ 4 mức độ
class _Topic {
  final String name, count, icon;
  final List<int> levels;
  const _Topic(this.name, this.count, this.icon, this.levels);
}

const _topics = [
  _Topic('Hàm số và đồ thị', '96 câu', 'iv747tkl_expires_30_days.png', [61, 90, 90, 49]),
  _Topic('Mũ và Logarit', '64 câu', 'oaupby2f_expires_30_days.png', [64, 91, 91, 45]),
  _Topic('Nguyên hàm – Tích phân', '72 câu', 'up5frswb_expires_30_days.png', [65, 89, 89, 49]),
  _Topic('Hình học không gian', '58 câu', 'l3nfrkzj_expires_30_days.png', [60, 90, 90, 50]),
  _Topic('Tọa độ Oxyz', '61 câu', '1atbklau_expires_30_days.png', [67, 91, 91, 43]),
  _Topic('Xác suất – Thống kê', '48 câu', '4ed6d6ef_expires_30_days.png', [73, 91, 91, 36]),
];

class De09ChonCauHoiChonChuyenDe extends StatefulWidget {
  const De09ChonCauHoiChonChuyenDe({super.key});

  @override
  De09ChonCauHoiChonChuyenDeState createState() => De09ChonCauHoiChonChuyenDeState();
}

class De09ChonCauHoiChonChuyenDeState extends State<De09ChonCauHoiChonChuyenDe> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4F0),
      body: SafeArea(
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
                    _infoBox(),
                    _searchBox(),
                    ..._topics.map(_topicCard),
                  ],
                ),
              ),
            ],
          ),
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
              _img('47dx7kgl_expires_30_days.png', 35),
              const SizedBox(width: 18),
              const Expanded(
                child: Text(
                  'Chọn từ ngân hàng',
                  style: TextStyle(color: _navy, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ]),
            const Padding(
              padding: EdgeInsets.only(top: 17, left: 27),
              child: Text(
                'Câu 16 · Phần II – Đúng sai · Toán',
                style: TextStyle(color: _blue, fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );

  Widget _infoBox() => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EFFB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Text(
          'Chỉ hiển thị câu hỏi dạng Đúng sai trong ngân hàng câu hỏi.',
          style: TextStyle(color: _blue, fontSize: 12),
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
          _img('y4tcxarq_expires_30_days.png', 22, radius: 15),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: const TextStyle(
                  color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
              onChanged: (v) => setState(() => query = v),
              decoration: const InputDecoration(
                hintText: 'Tìm kiếm chuyên đề...',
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

  Widget _topicCard(_Topic t) => InkWell(
  borderRadius: BorderRadius.circular(10),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const De10ChonCauHoiDanhSach(),
      ),
    );
  },
  child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF174D94)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(
                child: Text(
                  t.name,
                  style: const TextStyle(color: _navy, fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Text(t.count, style: const TextStyle(color: _grey, fontSize: 12)),
              const SizedBox(width: 10),
              _img(t.icon, 20),
            ]),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: _levelBar(t.levels),
            ),
          ],
        ),
      ),
  );

  /// Thanh 4 đoạn màu, độ rộng theo tỉ lệ (flex) nên co giãn theo màn hình
  Widget _levelBar(List<int> levels) => Row(
        children: [
          for (int i = 0; i < levels.length; i++) ...[
            if (i > 0) const SizedBox(width: 2),
            Expanded(
              flex: levels[i],
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  color: _levelColors[i],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ],
      );
}