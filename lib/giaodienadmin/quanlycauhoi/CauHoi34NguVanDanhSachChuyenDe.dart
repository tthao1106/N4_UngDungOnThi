import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi18NguVanDanhSachCauHoi.dart';

class CauHoi34NguVanDanhSachChuyenDe extends StatefulWidget {
  const CauHoi34NguVanDanhSachChuyenDe({super.key});

  @override
  CauHoi34NguVanDanhSachChuyenDeState createState() => CauHoi34NguVanDanhSachChuyenDeState();
}

class CauHoi34NguVanDanhSachChuyenDeState extends State<CauHoi34NguVanDanhSachChuyenDe> {
  final List<_LiteratureTopic> _topics = const [
    _LiteratureTopic('Thơ hiện đại', '420 câu hỏi', Color(0xFFF8EDED)),
    _LiteratureTopic('Truyện hiện đại', '380 câu hỏi', Color(0xFFDFF0DC)),
    _LiteratureTopic('Kịch', '190 câu hỏi', Color(0xFFFDF7D6)),
    _LiteratureTopic('Nghị luận văn học', '410 câu hỏi', Color(0xFFF6E4F6)),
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
                  padding: EdgeInsets.only(left: 12, bottom: 13),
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
                        'Chuyên đề • Ngữ văn',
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
                  padding: EdgeInsets.only(bottom: 12),
                  child: Text(
                    '1.400 câu hỏi • 4 chuyên đề',
                    style: TextStyle(color: Color(0xFF4A5B6B), fontSize: 12),
                  ),
                ),
                ..._topics.map(_topicButton),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topicButton(_LiteratureTopic topic) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CauHoi18NguVanDanhSachCauHoi(),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
          color: topic.color,
        ),
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(topic.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 3),
                  Text(topic.subtitle, style: const TextStyle(color: Color(0xFF4A5B6B), fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF0A3694), size: 22),
          ],
        ),
      ),
    );
  }
}

class _LiteratureTopic {
  const _LiteratureTopic(this.name, this.subtitle, this.color);

  final String name;
  final String subtitle;
  final Color color;
}
