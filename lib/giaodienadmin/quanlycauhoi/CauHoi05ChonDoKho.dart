import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi06DanhSachCauHoi.dart';

class CauHoi05ChonDoKho extends StatefulWidget {
  const CauHoi05ChonDoKho({super.key});

  @override
  CauHoi05ChonDoKhoState createState() => CauHoi05ChonDoKhoState();
}

class CauHoi05ChonDoKhoState extends State<CauHoi05ChonDoKho> {
  final List<_DifficultyItem> _difficulties = const [
    _DifficultyItem('Nhận biết', '180 câu hỏi', Color(0xFFD4E8D1)),
    _DifficultyItem('Thông hiểu', '210 câu hỏi', Color(0xFFD6E4F7)),
    _DifficultyItem('Vận dụng', '150 câu hỏi', Color(0xFFFDE8CF)),
    _DifficultyItem('Vận dụng cao', '80 câu hỏi', Color(0xFFF8D7D3)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFF6F4F0),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 36, left: 15, right: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 12, bottom: 17),
                  child: Row(
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => Navigator.maybePop(context),
                        child: const SizedBox(
                          width: 35,
                          height: 35,
                          child: Icon(Icons.arrow_back_ios_new, color: Color(0xFF072C56), size: 24),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Text(
                        'Chọn độ khó',
                        style: TextStyle(
                          color: Color(0xFF072C56),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 12, bottom: 21),
                  child: Text(
                    'Toán • Hàm số và đồ thị',
                    style: TextStyle(
                      color: Color(0xFF144497),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ..._difficulties.map(_difficultyButton),
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 11, bottom: 48),
                    child: Text(
                      'Tổng cộng: 620 câu hỏi',
                      style: TextStyle(
                        color: Color(0xFF072C56),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _difficultyButton(_DifficultyItem item) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CauHoi06DanhSachCauHoi(),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: item.color,
        ),
        padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 20),
        margin: const EdgeInsets.only(bottom: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Color(0xFF072C56),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    color: Color(0xFF144497),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF0A3694), size: 28),
          ],
        ),
      ),
    );
  }
}

class _DifficultyItem {
  const _DifficultyItem(this.name, this.subtitle, this.color);

  final String name;
  final String subtitle;
  final Color color;
}
