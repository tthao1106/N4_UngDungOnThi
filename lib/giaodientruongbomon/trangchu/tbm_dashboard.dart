import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/notification_view.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlycauhoi/tbm_duyetch.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlycauhoi/tbm_nganhang.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlydethi/tbm_duyetde.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlygiaovien/tbm_ql_gv.dart';
import 'package:ungdungonthi/giaodientruongbomon/tbm_chung.dart';
import 'package:ungdungonthi/giaodientruongbomon/thongbao/tbm_tb.dart';

/// Trang chủ Trưởng bộ môn
class TbmDashboard extends StatelessWidget {
  const TbmDashboard({super.key});

  @override
  Widget build(BuildContext context) => DuLieuGate(child: _noiDung(context));

  Widget _noiDung(BuildContext context) {
    final me = QuanLyStore.tbm;
    return StoreView<void>(
      loader: () {},
      builder: (context, _, __) {
        void go(Widget w) => Navigator.push(context, MaterialPageRoute(builder: (_) => w));
        String fmt(int n) => '$n'.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.');

        Widget stat(String label, int v, Widget target) => Expanded(
              child: AppCard(
                onTap: () => go(target),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: tsMuted(12)),
                  const SizedBox(height: 2),
                  Text(fmt(v), style: tsTitle(22)),
                ]),
              ),
            );

        final cho = QuanLyStore.choDuyet();
        final deCho = QuanLyStore.deTheoTrangThai(TT.choDuyet);
        // "Việc cần xử lý": gom câu chờ duyệt theo giáo viên + từng đề chờ duyệt
        final todo = <({String title, String sub, DateTime when, bool exam})>[];
        for (final g in QuanLyStore.dsGiaoVien) {
          final ds = cho.where((q) => q.authorId == g.id).toList();
          if (ds.isEmpty) continue;
          todo.add((
            title: '${ds.length} câu hỏi mới từ ${ds.first.authorName}',
            sub: 'Chờ kiểm duyệt nội dung và đáp án',
            when: ds.map((q) => q.createdDate).reduce((a, b) => a.isAfter(b) ? a : b),
            exam: false,
          ));
        }
        for (final e in deCho) {
          todo.add((title: 'Đề ${e.name}', sub: '${e.authorName} gửi đề chờ duyệt', when: e.createdDate, exam: true));
        }
        todo.sort((a, b) => b.when.compareTo(a.when));

        return ScreenShell(
          title: 'Trang chủ',
          actions: [BellButton(nguoi: me, onTap: () => go(const TbmThNgBO()))],
          bottom: const TbmBottomNav(chiSo: 0),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Xin chào, ${me.ten}', style: tsTitle(20)),
            Text('Trưởng bộ môn ${me.mon} · ${me.truong}', style: tsMuted()),
            const SizedBox(height: 12),
            Row(children: [
              stat('Câu hỏi chờ duyệt', cho.length, TbmDuyTCUHI()),
              const SizedBox(width: 10),
              stat('Đề chờ duyệt', deCho.length, TbmDuyTThi()),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              stat('Câu trong ngân hàng', QuanLyStore.nganHangBoMon().length, TbmNgNHNgCUHI()),
              const SizedBox(width: 10),
              stat('Giáo viên bộ môn', QuanLyStore.dsGiaoVien.length, TbmQuNLGiOViN()),
            ]),
            const SizedBox(height: 16),
            Text('Việc cần xử lý hôm nay', style: tsBody(14, FontWeight.w700)),
            const SizedBox(height: 8),
            if (todo.isEmpty) const EmptyNote('Không có việc nào đang chờ.'),
            for (final t in todo)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  onTap: () => go(t.exam ? TbmDuyTThi() : TbmDuyTCUHI()),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.title, style: tsBody(13)),
                    const SizedBox(height: 2),
                    Text(t.sub, style: tsMuted(12)),
                    const SizedBox(height: 4),
                    Text(timeAgo(t.when), style: tsMuted(11)),
                  ]),
                ),
              ),
          ]),
        );
      },
    );
  }
}
