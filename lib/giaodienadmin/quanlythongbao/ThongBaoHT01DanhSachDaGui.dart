import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT02SoanThongBao.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT06ChiTietThongBao.dart';

class ThongBaoHT01DanhSachDaGui extends StatefulWidget {
  const ThongBaoHT01DanhSachDaGui({super.key});
  @override
  ThongBaoHT01DanhSachDaGuiState createState() =>
      ThongBaoHT01DanhSachDaGuiState();
}

class ThongBaoHT01DanhSachDaGuiState extends State<ThongBaoHT01DanhSachDaGui> {
  String _selectedFilter = 'Tất cả';

  Widget _buildFilterChip(
    String label, {
    required bool showBorder,
    required bool hasRightMargin,
  }) {
    final selected = _selectedFilter == label;
    return InkWell(
      onTap: () => setState(() => _selectedFilter = label),
      child: IntrinsicWidth(
        child: IntrinsicHeight(
          child: Container(
            decoration: BoxDecoration(
              border: showBorder
                  ? Border.all(color: Color(0xFF000000), width: 1)
                  : null,
              borderRadius: BorderRadius.circular(16),
              color: selected ? Color(0xFF0D99FF) : Color(0xFFFFFFFF),
            ),
            padding: EdgeInsets.only(
              top: showBorder ? 8 : 7,
              bottom: showBorder ? 8 : 7,
              left: showBorder ? 15 : 14,
              right: showBorder ? 15 : 14,
            ),
            margin: hasRightMargin ? const EdgeInsets.only(right: 8) : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? Color(0xFFFFFFFF) : Color(0xFF072C56),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard({
    required String title,
    required String status,
    required String metadata,
    required bool hasBottomMargin,
  }) {
    final statusBackground = switch (status) {
      'Đã gửi' => Color(0xFFD4E8D1),
      'Lên lịch' => Color(0xFFFDF7D6),
      _ => Color(0xFFEEF1F7),
    };
    final statusColor = switch (status) {
      'Đã gửi' => Color(0xFF168763),
      'Lên lịch' => Color(0xFF9A6B00),
      _ => Color(0xFF4A5B6B),
    };

    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: Color(0xFFFFFFFF),
        ),
        padding: const EdgeInsets.only(top: 13, bottom: 13, right: 15),
        margin: hasBottomMargin ? const EdgeInsets.only(bottom: 12) : null,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicHeight(
              child: Container(
                margin: const EdgeInsets.only(bottom: 6, left: 15),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ThongBaoHT06ChiTietThongBao(),
                          ),
                        );
                      },
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IntrinsicWidth(
                      child: IntrinsicHeight(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: statusBackground,
                          ),
                          padding: const EdgeInsets.only(
                            top: 4,
                            bottom: 4,
                            left: 10,
                            right: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                status,
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 15),
              child: Text(
                metadata,
                style: TextStyle(color: Color(0xFF4A5B6B), fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        key: const ValueKey('system-notifications-compose'),
        backgroundColor: const Color(0xFF0D99FF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ThongBaoHT02SoanThongBao(),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      body: SafeArea(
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
                                  bottom: 13,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    InkWell(
                                      key: const ValueKey(
                                        'system-notifications-back',
                                      ),
                                      onTap: () => Navigator.maybePop(context),
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/dde9mljh_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Thông báo hệ thống",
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
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 16,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          _buildFilterChip(
                                            'Tất cả',
                                            showBorder: false,
                                            hasRightMargin: true,
                                          ),
                                          _buildFilterChip(
                                            'Đã gửi',
                                            showBorder: true,
                                            hasRightMargin: true,
                                          ),
                                          _buildFilterChip(
                                            'Lên lịch',
                                            showBorder: true,
                                            hasRightMargin: true,
                                          ),
                                          _buildFilterChip(
                                            'Nháp',
                                            showBorder: true,
                                            hasRightMargin: false,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (_selectedFilter == 'Tất cả' ||
                                      _selectedFilter == 'Đã gửi')
                                    _buildNotificationCard(
                                      title: 'Bảo trì hệ thống đêm 15/09',
                                      status: 'Đã gửi',
                                      metadata:
                                          'Tất cả người dùng • 10/09/2026 08:00',
                                      hasBottomMargin: true,
                                    ),
                                  if (_selectedFilter == 'Tất cả' ||
                                      _selectedFilter == 'Đã gửi')
                                    _buildNotificationCard(
                                      title: 'Mở bộ đề thi thử THPT 2026',
                                      status: 'Đã gửi',
                                      metadata: 'Học sinh • 08/09/2026 19:30',
                                      hasBottomMargin: true,
                                    ),
                                  if (_selectedFilter == 'Tất cả' ||
                                      _selectedFilter == 'Lên lịch')
                                    _buildNotificationCard(
                                      title: 'Cập nhật quy trình duyệt câu hỏi',
                                      status: 'Lên lịch',
                                      metadata:
                                          'Giáo viên, Trưởng bộ môn • 20/09/2026 07:00',
                                      hasBottomMargin: true,
                                    ),
                                  if (_selectedFilter == 'Tất cả' ||
                                      _selectedFilter == 'Nháp')
                                    _buildNotificationCard(
                                      title: 'Nhắc hoàn thiện hồ sơ trường',
                                      status: 'Nháp',
                                      metadata: 'Quản trị viên • chưa gửi',
                                      hasBottomMargin: false,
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
    );
  }
}
