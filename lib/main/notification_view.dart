import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Màn hình Thông báo dùng chung cho Giáo viên và Trưởng bộ môn 
class NotificationScreen extends StatelessWidget {
  final NguoiDung nguoi;
  const NotificationScreen({super.key, required this.nguoi});

  static IconData _icon(String type) => switch (type) {
        'CORRECTION' => Icons.error_outline,
        'UPDATE' => Icons.check_circle_outline,
        _ => Icons.notifications_none,
      };

  static Color _color(String type) => switch (type) {
        'CORRECTION' => kRed,
        'UPDATE' => kGreen,
        _ => kBlue,
      };

  @override
  Widget build(BuildContext context) {
    return StoreView<List<ThongBaoQL>>(
      loader: () => QuanLyStore.thongBao(nguoi.id),
      builder: (context, items, _) {
        final now = DateTime.now();
        final today = items.where((n) => now.difference(n.time).inHours < 24).toList();
        final earlier = items.where((n) => now.difference(n.time).inHours >= 24).toList();
        return ScreenShell(
          title: 'Thông báo',
          showBack: true,
          actions: [
            InkWell(
              onTap: () => QuanLyStore.docTatCa(nguoi.id),
              child: Text('Đọc tất cả', style: tsBody(12, FontWeight.w600, kBlue)),
            ),
          ],
          body: items.isEmpty
              ? const EmptyNote('Chưa có thông báo nào.')
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (today.isNotEmpty) ...[Text('Hôm nay', style: tsBody(13, FontWeight.w700)), const SizedBox(height: 8)],
                    for (final n in today) _tile(n),
                    if (earlier.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text('Trước đó', style: tsBody(13, FontWeight.w700)),
                      const SizedBox(height: 8)
                    ],
                    for (final n in earlier) _tile(n),
                  ],
                ),
        );
      },
    );
  }

  Widget _tile(ThongBaoQL n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        color: n.isRead ? const Color(0xFFF1F5F9) : Colors.white,
        onTap: () => QuanLyStore.danhDauDaDoc(n.id),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(_icon(n.type), color: _color(n.type), size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(n.title, style: tsBody(13, n.isRead ? FontWeight.w600 : FontWeight.w700)),
              const SizedBox(height: 2),
              Text(n.content, style: tsMuted(12)),
              const SizedBox(height: 4),
              Text(timeAgo(n.time), style: tsMuted(11)),
            ]),
          ),
          if (!n.isRead)
            Container(width: 8, height: 8, margin: const EdgeInsets.only(top: 4), decoration: const BoxDecoration(color: kRed, shape: BoxShape.circle)),
        ]),
      ),
    );
  }
}

/// Nút người dùng có chấm đỏ khi còn thông báo chưa đọc 
class BellButton extends StatelessWidget {
  final NguoiDung nguoi;
  final VoidCallback onTap;
  const BellButton({super.key, required this.nguoi, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ValueListenableBuilder<int>(
        valueListenable: QuanLyStore.revision,
        builder: (_, __, ___) => SizedBox(
          width: 30,
          height: 30,
          child: Stack(children: [
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(color: kBlueSoft, shape: BoxShape.circle),
              child: const Icon(Icons.person, size: 18, color: kBlue),
            ),
            if (QuanLyStore.chuaDoc(nguoi.id) > 0)
              Positioned(
                left: 20,
                top: 0,
                child: Container(width: 9, height: 9, decoration: const BoxDecoration(color: kRed, shape: BoxShape.circle)),
              ),
          ]),
        ),
      ),
    );
  }
}
