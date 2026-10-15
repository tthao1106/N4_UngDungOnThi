import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi02DanhSachChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi34NguVanDanhSachChuyenDe.dart';

class CauHoi01DanhSachMonHoc extends StatefulWidget {
  const CauHoi01DanhSachMonHoc({super.key});
  @override
  CauHoi01DanhSachMonHocState createState() => CauHoi01DanhSachMonHocState();
}

class CauHoi01DanhSachMonHocState extends State<CauHoi01DanhSachMonHoc> {
  String textField1 = '';
  final List<_SubjectItem> _subjects = const [
    _SubjectItem(
      'T',
      'Toán',
      '3.200 câu hỏi • 7 chuyên đề',
      Color(0xFFF8EDED),
      'qfap1tlt',
      'u1opy049',
      122,
    ),
    _SubjectItem(
      'V',
      'Ngữ văn',
      '1.400 câu hỏi • 4 chuyên đề',
      Color(0xFFDFF0DC),
      'pqpoxiy1',
      '9t2c0o1w',
      95,
      isLiterature: true,
    ),
    _SubjectItem(
      'A',
      'Tiếng Anh',
      '2.800 câu hỏi • 6 chuyên đề',
      Color(0xFFFDF7D6),
      'wyqpy3ei',
      'jfc5jlt6',
      81,
    ),
    _SubjectItem(
      'L',
      'Vật lý',
      '2.100 câu hỏi • 7 chuyên đề',
      Color(0xFFF6E4F6),
      '4kxwxxht',
      'a5oss0v3',
      113,
      letterPadding: 18,
    ),
    _SubjectItem(
      'H',
      'Hóa học',
      '2.300 câu hỏi • 6 chuyên đề',
      Color(0xFFEEF1F7),
      '7f6ou7p5',
      'yqszcmam',
      98,
    ),
    _SubjectItem(
      'S',
      'Sinh học',
      '1.900 câu hỏi • 6 chuyên đề',
      Color(0xFFDFF0DC),
      'lzrkbo5p',
      'r3rjn0k4',
      92,
    ),
    _SubjectItem(
      'Sử',
      'Lịch sử',
      '1.500 câu hỏi • 5 chuyên đề',
      Color(0xFFFDF7D6),
      'x0e5fetp',
      'qfxnrj71',
      101,
      letterPadding: 12,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    color: Color(0xFFF6F4F0),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicWidth(
                            child: IntrinsicHeight(
                              child: Container(
                                margin: const EdgeInsets.only(
                                  bottom: 17,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    InkWell(
                                      key: const ValueKey(
                                        'admin-back-questions',
                                      ),
                                      borderRadius: BorderRadius.circular(18),
                                      onTap: () => Navigator.maybePop(context),
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xd5cb15m_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Quản lý câu hỏi",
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
                          ),
                          Container(
                            margin: const EdgeInsets.only(bottom: 12, left: 27),
                            child: Text(
                              "18.000 câu hỏi • 9 môn học",
                              style: TextStyle(
                                color: Color(0xFF144497),
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0x80000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                color: Color(0xFFFFFFFF),
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 14,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      left: 15,
                                      right: 8,
                                    ),
                                    width: 25,
                                    height: 25,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zav8rpz3_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        alignment: Alignment.center,
                                        margin: const EdgeInsets.only(right: 4),
                                        width: double.infinity,
                                        child: TextField(
                                          style: TextStyle(
                                            color: Color(0xFF000000),
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          onChanged: (value) {
                                            setState(() {
                                              textField1 = value;
                                            });
                                          },
                                          decoration: InputDecoration(
                                            hintText: "Tìm kiếm môn học...",
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  vertical: 11,
                                                ),
                                            border: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                            filled: false,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 76,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ..._subjects.map(
                                    (subject) =>
                                        _buildSubjectCard(context, subject),
                                  ),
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
      bottomNavigationBar: SafeArea(
        top: false,
        child: const AdminClassicBottomNavigation(
          currentIndex: 1,
          allowActiveTap: true,
        ),
      ),
    );
  }
}

Widget _buildSubjectCard(BuildContext context, _SubjectItem subject) {
  return IntrinsicHeight(
    child: Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF000000), width: 1),
        borderRadius: BorderRadius.circular(10),
        color: subject.color,
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 12, left: 14, right: 14),
      margin: const EdgeInsets.only(bottom: 8),
      width: double.infinity,
      child: Row(
        children: [
          IntrinsicWidth(
            child: IntrinsicHeight(
              child: Container(
                padding: EdgeInsets.only(
                  top: 13,
                  bottom: 13,
                  left: subject.letterPadding,
                  right: subject.letterPadding,
                ),
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/${subject.iconAsset}_expires_30_days.png',
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.letter,
                      style: const TextStyle(
                        color: Color(0xFF072C56),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IntrinsicWidth(
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(
                      bottom: 8,
                      right: subject.titleRightMargin,
                    ),
                    child: Text(
                      subject.name,
                      style: const TextStyle(
                        color: Color(0xFF072C56),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    subject.summary,
                    style: const TextStyle(
                      color: Color(0xFF000000),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(width: double.infinity, child: const SizedBox()),
          ),
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            width: 28,
            height: 28,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => subject.isLiterature
                        ? const CauHoi34NguVanDanhSachChuyenDe()
                        : const CauHoi02DanhSachChuyenDe(),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/${subject.arrowAsset}_expires_30_days.png',
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _SubjectItem {
  const _SubjectItem(
    this.letter,
    this.name,
    this.summary,
    this.color,
    this.iconAsset,
    this.arrowAsset,
    this.titleRightMargin, {
    this.letterPadding = 17,
    this.isLiterature = false,
  });

  final String letter;
  final String name;
  final String summary;
  final Color color;
  final String iconAsset;
  final String arrowAsset;
  final double titleRightMargin;
  final double letterPadding;
  final bool isLiterature;
}
