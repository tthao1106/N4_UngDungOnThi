import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De02BoLocDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De04TaoDeBuoc1ThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan01HoSo.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _base =
    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

/// Dữ liệu một thẻ đề thi
class _Exam {
  final String subject, type, status, title, info, date, icon;
  final Color bg, tagBg, tagFg, statusColor;
  final bool outlinedType;
  const _Exam({
    required this.subject,
    required this.type,
    required this.status,
    required this.title,
    required this.info,
    required this.date,
    required this.icon,
    required this.bg,
    required this.tagBg,
    required this.tagFg,
    required this.statusColor,
    this.outlinedType = false,
  });
}

const _exams = [
  _Exam(
    subject: 'Toán',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Toán (Đề 01)',
    info: '22 câu · 90 phút · 10,0 điểm',
    date: 'Cập nhật 05/10/2026',
    icon: 'z3rzruzj_expires_30_days.png',
    bg: Color(0xFFF8EDED),
    tagBg: Color(0xFFF8D7D3),
    tagFg: Color(0xFFB42318),
    statusColor: _green,
  ),
  _Exam(
    subject: 'Ngữ văn',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Ngữ văn (Đề 01)',
    info: '2 phần · 120 phút · 10,0 điểm',
    date: 'Cập nhật 03/10/2026',
    icon: 'qe4jtk7l_expires_30_days.png',
    bg: Color(0xFFDFF0DC),
    tagBg: Color(0xFFD4E8D1),
    tagFg: _green,
    statusColor: _green,
  ),
  _Exam(
    subject: 'Vật lí',
    type: 'Đề ôn',
    status: 'Bản nháp',
    title: 'Đề ôn Vật lí – Dao động cơ',
    info: 'Đã chọn 19/28 câu · 50 phút',
    date: 'Cập nhật 02/10/2026',
    icon: 'qc9q8cwk_expires_30_days.png',
    bg: Color(0xFFF6E4F6),
    tagBg: Color(0xFFF6E4F6),
    tagFg: Color(0xFF86198F),
    statusColor: _grey,
    outlinedType: true,
  ),
  _Exam(
    subject: 'Tiếng Anh',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Tiếng Anh (Đề 02)',
    info: '40 câu · 50 phút · 10,0 điểm',
    date: 'Cập nhật 28/09/2026',
    icon: 'w843kgcj_expires_30_days.png',
    bg: Color(0xFFFDF7D6),
    tagBg: Color(0xFFFDE8CF),
    tagFg: Color(0xFFB45309),
    statusColor: _green,
  ),
];

const _filters = ['Tất cả', 'Đề thi', 'Đề ôn', 'Bản nháp'];

const _navIcons = [
  
  Icons.home,
  Icons.format_list_bulleted,
  Icons.book,
  Icons.bar_chart,
  Icons.person
];

Widget _img(IconData icon, double size, {double radius=0, VoidCallback? onTap,}) => SizedBox (
  width: size, 
  height: size,
  child: IconButton(
    onPressed: onTap,
    icon: Icon(icon),
    iconSize: size*0.7,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),
  )
  
);

class De01DanhSachDeThi extends StatefulWidget {
  const De01DanhSachDeThi({super.key});

  @override
  De01DanhSachDeThiState createState() => De01DanhSachDeThiState();
}

class De01DanhSachDeThiState extends State<De01DanhSachDeThi> {
  String textField1 = '';
  int selectedFilter = 0;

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
                    _searchRow(),
                    _filterRow(),
                    ..._exams.map(_examCard),
                    const SizedBox(height: 52),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 11),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const De04TaoDeBuoc1ThongTin()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _blue,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            minimumSize: const Size(42, 42),
                            padding: EdgeInsets.zero,
                          ),
                          child: IconButton(icon: Icon(Icons.add), iconSize: 42, color: Colors.white, onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const De04TaoDeBuoc1ThongTin()),
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(27, 36, 27, 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _img(Icons.arrow_back, 35, onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardMenuMoRong()));}),
            const SizedBox(width: 18),
            const Expanded(
              child: Text(
                'Quản lý đề thi',
                style: TextStyle(
                  color: _navy,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 17),
        const Text(
          '42 đề • 7 môn học',
          style: TextStyle(
            color: _blue,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );

  Widget _searchRow() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
    child: Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                const SizedBox(width: 15),
                _img(Icons.search, onTap: (){}, 35),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    onChanged: (v) => setState(() => textField1 = v),
                    decoration: const InputDecoration(
                      hintText: 'Tìm kiếm đề thi...',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
              ],
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const De02BoLocDeThi()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            elevation: 0,
            padding: EdgeInsets.zero,
            minimumSize: const Size(42, 42),
          ),
          child: _img(Icons.sort, 35),
        ),
      ],
    ),
  );

  Widget _filterRow() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(_filters.length, (i) {
        final sel = i == selectedFilter;
        return ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const De04TaoDeBuoc1ThongTin()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: sel ? _blue : Colors.white,
            foregroundColor: sel ? Colors.white : _navy,
            elevation: 0,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            side: BorderSide(color: sel ? _blue : const Color(0xFF174D94)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(_filters[i]),
        );
      }),
    ),
  );

  Widget _tag(String text, Color fg, Color bg, {bool outlined = false}) =>
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: outlined ? 11 : 10,
          vertical: outlined ? 5 : 4,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: outlined ? Border.all(color: _blue) : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: fg,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

  Widget _examCard(_Exam e) => Container(
    width: double.infinity,
    margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
    padding: const EdgeInsets.fromLTRB(13, 13, 13, 13),
    decoration: BoxDecoration(
      color: e.bg,
      border: Border.all(color: Colors.black),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _tag(e.subject, e.tagFg, e.tagBg),
            const SizedBox(width: 6),
            e.outlinedType
                ? _tag(e.type, _blue, Colors.white, outlined: true)
                : _tag(e.type, Colors.white, _blue),
            const Spacer(),
            const SizedBox(width: 5),
            Text(
              e.status,
              style: TextStyle(
                color: e.statusColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          e.title,
          style: const TextStyle(
            color: _navy,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Flexible(
              child: Text(
                e.info,
                style: const TextStyle(color: Colors.black, fontSize: 12),
              ),
            ),
            const Spacer(),
            const SizedBox(width: 8),
            Text(e.date, style: const TextStyle(color: _grey, fontSize: 11)),
          ],
        ),
      ],
    ),
  );
}
