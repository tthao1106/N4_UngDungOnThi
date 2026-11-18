import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/tbm_chung.dart';

/// Thống kê bộ môn 
class TbmThNgK extends StatelessWidget {
  const TbmThNgK({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreView<void>(
      loader: () {},
      builder: (context, _, __) {
        final byLevel = QuanLyStore.coMucDo ? QuanLyStore.soCauTheoMucDo() : QuanLyStore.soCauTheoDe();
        final tieuDe = QuanLyStore.coMucDo ? 'Số câu hỏi theo mức độ' : 'Số câu hỏi theo đề nguồn';
        final total = byLevel.values.fold(0, (a, b) => a + b);
        final teachers = QuanLyStore.thongKeGiaoVien();
        final thin = QuanLyStore.soCauTheoChuyenDe().entries.where((e) => e.value < 2).toList();
        final low = QuanLyStore.soCauBatThuong();

        return ScreenShell(
          title: 'Thống kê bộ môn',
          bottom: const TbmBottomNav(chiSo: 3),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('$tieuDe ($total câu đã duyệt)', style: tsBody(13, FontWeight.w700)),
                const SizedBox(height: 10),
                for (final l in byLevel.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(children: [
                      SizedBox(width: 110, child: Text(l.key, maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(12, FontWeight.w500))),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(minHeight: 10, value: total == 0 ? 0 : l.value / total, backgroundColor: kBlueSoft, color: kBlue),
                        ),
                      ),
                      SizedBox(width: 40, child: Text('${l.value}', textAlign: TextAlign.right, style: tsBody(12))),
                    ]),
                  ),
              ]),
            ),
            const SizedBox(height: 12),
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Tỷ lệ được duyệt theo giáo viên', style: tsBody(13, FontWeight.w700)),
                const SizedBox(height: 8),
                for (final t in teachers)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(children: [
                      Expanded(child: Text(t.gv.ten, style: tsBody(12, FontWeight.w500))),
                      Text(t.tyLeDuyet == null ? 'Chưa có dữ liệu' : '${t.tyLeDuyet}%', style: tsBody(12, FontWeight.w700)),
                    ]),
                  ),
              ]),
            ),
            const SizedBox(height: 12),
            if (QuanLyStore.coNhieuChuyenDe) ...[
              AppCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Chuyên đề thiếu câu hỏi', style: tsBody(13, FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(thin.isEmpty ? 'Tất cả chuyên đề đều đủ câu hỏi.' : thin.map((e) => '${e.key}: ${e.value} câu').join(' · '), style: tsMuted(12)),
                ]),
              ),
              const SizedBox(height: 12),
            ],
            AppCard(
              color: low > 0 ? const Color(0xFFFEF3C7) : Colors.white,
              child: Text(low > 0 ? '$low câu có tỷ lệ đúng bất thường (< 15%)' : 'Chưa có câu hỏi nào có tỷ lệ đúng bất thường.', style: tsBody(12, FontWeight.w500)),
            ),
          ]),
        );
      },
    );
  }
}
