import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu04ThemTaiLieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu05ChiTietTaiLieu.dart';

class TaiLieu03DanhSachTaiLieu extends StatefulWidget {
  const TaiLieu03DanhSachTaiLieu({super.key});

  @override
  TaiLieu03DanhSachTaiLieuState createState() => TaiLieu03DanhSachTaiLieuState();
}

class TaiLieu03DanhSachTaiLieuState extends State<TaiLieu03DanhSachTaiLieu> {
  String _selectedType = 'Tất cả';

  final List<_DocumentItem> _documents = const [
    _DocumentItem('Tóm tắt lý thuyết hàm số', 'Lý thuyết • 12 trang • 05/09/2026', 'Hoạt động', Color(0xFFD4E8D1), Color(0xFF168763)),
    _DocumentItem('Bảng công thức đạo hàm', 'Công thức • 2 trang • 05/09/2026', 'Hoạt động', Color(0xFFD4E8D1), Color(0xFF168763)),
    _DocumentItem('Các dạng bài khảo sát hàm số', 'PDF • 24 trang • 02/09/2026', 'Hoạt động', Color(0xFFD4E8D1), Color(0xFF168763)),
    _DocumentItem('Bài giảng tương giao đồ thị', 'Video • 18 phút • 28/08/2026', 'Đang ẩn', Color(0xFFEEF1F7), Color(0xFF4A5B6B)),
    _DocumentItem('Mẹo xét tính đơn điệu nhanh', 'Lý thuyết • 4 trang • 20/08/2026', 'Hoạt động', Color(0xFFD4E8D1), Color(0xFF168763)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0D99FF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TaiLieu04ThemTaiLieu(),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: const AdminClassicBottomNavigation(
          currentIndex: 1,
          allowActiveTap: true,
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFF6F4F0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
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
                              'Hàm số và đồ thị',
                              style: TextStyle(
                                color: Color(0xFF072C56),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            _FilterChipButton(
                              'Tất cả',
                              selected: _selectedType == 'Tất cả',
                              onTap: () => setState(() => _selectedType = 'Tất cả'),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: _FilterChipButton(
                                'Lý thuyết',
                                selected: _selectedType == 'Lý thuyết',
                                onTap: () => setState(() => _selectedType = 'Lý thuyết'),
                              ),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: _FilterChipButton(
                                'Công thức',
                                selected: _selectedType == 'Công thức',
                                onTap: () => setState(() => _selectedType = 'Công thức'),
                              ),
                            ),
                            SizedBox(width: 8),
                            _FilterChipButton(
                              'PDF',
                              selected: _selectedType == 'PDF',
                              onTap: () => setState(() => _selectedType = 'PDF'),
                            ),
                          ],
                        ),
                      ),
                      ..._documents
                          .where((document) =>
                              _selectedType == 'Tất cả' || document.subtitle.startsWith(_selectedType))
                          .map(_documentButton),
                      const SizedBox(height: 207),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _documentButton(_DocumentItem document) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TaiLieu05ChiTietTaiLieu(),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(document.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 3),
                  Text(document.subtitle, style: const TextStyle(color: Color(0xFF4A5B6B), fontSize: 12)),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: document.badgeColor,
              ),
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              child: Text(
                document.status,
                style: TextStyle(
                  color: document.badgeTextColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton(this.label, {this.selected = false, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: selected ? null : Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(16),
          color: selected ? const Color(0xFF0D99FF) : Colors.white,
        ),
        padding: EdgeInsets.symmetric(vertical: selected ? 7 : 8, horizontal: selected ? 14 : 15),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF072C56),
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _DocumentItem {
  const _DocumentItem(this.title, this.subtitle, this.status, this.badgeColor, this.badgeTextColor);

  final String title;
  final String subtitle;
  final String status;
  final Color badgeColor;
  final Color badgeTextColor;
}
