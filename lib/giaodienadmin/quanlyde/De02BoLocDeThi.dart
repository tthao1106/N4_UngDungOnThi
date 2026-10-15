import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);

class De02BoLocDeThi extends StatefulWidget {
  const De02BoLocDeThi({super.key});

  @override
  De02BoLocDeThiState createState() => De02BoLocDeThiState();
}

class De02BoLocDeThiState extends State<De02BoLocDeThi> {
  static const _subjects = ['Toán', 'Ngữ văn', 'Tiếng Anh', 'Vật lí', 'Hóa học', 'Sinh học', 'Lịch sử'];
  static const _types = ['Đề thi', 'Đề ôn'];
  static const _statuses = ['Đã xuất bản', 'Bản nháp'];

  // Trạng thái chọn mặc định giống thiết kế gốc
  final Set<String> _selSubjects = {'Toán', 'Vật lí'};
  final Set<String> _selTypes = {'Đề ôn'};
  final Set<String> _selStatuses = {'Bản nháp'};

  void _toggle(Set<String> set, String value) =>
      setState(() => set.contains(value) ? set.remove(value) : set.add(value));

  void _clearAll() => setState(() {
        _selSubjects.clear();
        _selTypes.clear();
        _selStatuses.clear();
      });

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
                  _section('Môn học', _subjects, _selSubjects),
                  _section('Loại đề', _types, _selTypes),
                  _section('Trạng thái', _statuses, _selStatuses),
                  _actions(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Bộ lọc',
              style: TextStyle(color: _navy, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              width: 22,
              height: 22,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.close, color: _navy, size: 22),
                onPressed: () => Navigator.maybePop(context),
              ),
            ),
          ],
        ),
      );

  Widget _section(String title, List<String> options, Set<String> selected) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: options.map((o) => _chip(o, selected, () => _toggle(selected, o))).toList(),
            ),
          ],
        ),
      );

  Widget _chip(String label, Set<String> selected, VoidCallback onTap) {
    final sel = selected.contains(label);
    return ElevatedButton(
      onPressed: onTap,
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
      child: Text(label),
    );
  }

  Widget _actions() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: _actionButton(
                'Xóa lọc',
                bg: const Color(0xFFEFD7D7),
                fg: const Color(0xFF3A1818),
                side: const BorderSide(color: Colors.black),
                onTap: _clearAll,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _actionButton(
                'Áp dụng (6 đề)',
                bg: const Color(0xD10B7024),
                fg: Colors.white,
                onTap: () => Navigator.maybePop(context),
              ),
            ),
          ],
        ),
      );

  Widget _actionButton(String label,
          {required Color bg,
          required Color fg,
          BorderSide side = BorderSide.none,
          required VoidCallback onTap}) =>
      ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 13),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          side: side,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      );
}