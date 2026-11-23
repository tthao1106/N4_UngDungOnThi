import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/notification_view.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/chambaivan/gv_giaobai.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_nganhangcauhoi.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlycauhoi/gv_taocauhoi.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_quanlydethi.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tt.dart';
import 'package:ungdungonthi/giaodiengiaovien/thongbao/gv_thongbao.dart';

/// Trang chủ Giáo viên 
class GvDashboard extends StatelessWidget {
  const GvDashboard({super.key});

  @override
  Widget build(BuildContext context) => DuLieuGate(child: _noiDung(context));

  Widget _noiDung(BuildContext context) {
    final me = QuanLyStore.gv;
    return StoreView<Map<String, int>>(
      loader: () {
        final mine = QuanLyStore.cauHoi(me, chiCuaToi: true);
        return {
          'total': mine.length,
          'pending': mine.where((q) => q.status == TT.choDuyet).length,
          'rejected': mine.where((q) => q.status == TT.tuChoi).length,
          'exams': [TT.nhap, TT.choDuyet, TT.daDuyet, TT.tuChoi].fold(0, (a, s) => a + QuanLyStore.deCuaToi(me, s).length),
        };
      },
      builder: (context, d, _) {
        void go(Widget w) => Navigator.push(context, MaterialPageRoute(builder: (_) => w));

        Widget stat(String label, int value, Widget target) => Expanded(
              child: AppCard(
                onTap: () => go(target),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: tsMuted(12)),
                  const SizedBox(height: 2),
                  Text('$value', style: tsTitle(22)),
                ]),
              ),
            );

        Widget shortcut(String label, IconData icon, VoidCallback onTap) => Expanded(
              child: InkWell(
                onTap: onTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(color: kBlue, borderRadius: BorderRadius.circular(12)),
                  child: Column(children: [
                    Icon(icon, color: Colors.white, size: 22),
                    const SizedBox(height: 4),
                    Text(label, style: tsBody(12, FontWeight.w600, Colors.white)),
                  ]),
                ),
              ),
            );

        final recent = QuanLyStore.thongBao(me.id).take(3).toList();
        return ScreenShell(
          title: 'Trang chủ',
          actions: [BellButton(nguoi: me, onTap: () => go(const GvThNgBO()))],
          bottom: const GvBottomNav(chiSo: 0),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Xin chào, ${me.ten}', style: tsTitle(20)),
            Text('${me.truong} · Giáo viên ${me.mon}', style: tsMuted()),
            const SizedBox(height: 12),
            Row(children: [
              stat('Câu hỏi của tôi', d['total']!, GvNgNHNgCUHI()),
              const SizedBox(width: 10),
              stat('Chờ duyệt', d['pending']!, GvNgNHNgCUHI(initialStatus: TT.choDuyet)),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              stat('Đề của tôi', d['exams']!, GvQuNLThi()),
              const SizedBox(width: 10),
              stat('Bị từ chối', d['rejected']!, GvNgNHNgCUHI(initialStatus: TT.tuChoi)),
            ]),
            const SizedBox(height: 16),
            Text('Lối tắt', style: tsBody(14, FontWeight.w700)),
            const SizedBox(height: 8),
            Row(children: [
              shortcut('Tạo câu hỏi', Icons.add_circle_outline, () => gvMoLuong(context, GvTOCUHI())),
              const SizedBox(width: 10),
              shortcut('Tạo đề', Icons.description_outlined, () => gvMoLuong(context, GvTOBC1())),
              const SizedBox(width: 10),
              shortcut('Giao bài', Icons.send_outlined, () => go(GvGiaoBI())),
            ]),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: Text('Hoạt động gần đây', style: tsBody(14, FontWeight.w700))),
              InkWell(onTap: () => go(const GvThNgBO()), child: Text('Xem tất cả', style: tsBody(12, FontWeight.w600, kBlue))),
            ]),
            const SizedBox(height: 8),
            if (recent.isEmpty) const EmptyNote('Chưa có hoạt động nào.'),
            for (final r in recent)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(r.title, style: tsBody(13)),
                    const SizedBox(height: 2),
                    Text(r.content, style: tsMuted(12)),
                    const SizedBox(height: 4),
                    Text(timeAgo(r.time), style: tsMuted(11)),
                  ]),
                ),
              ),
          ]),
        );
      },
    );
  }
}
