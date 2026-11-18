import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlydethi/tbm_ct_de.dart';
import 'package:ungdungonthi/giaodientruongbomon/tbm_chung.dart';

/// Duyệt đề thi: Chờ duyệt / Đã duyệt / Từ chối
class TbmDuyTThi extends StatefulWidget {
  const TbmDuyTThi({super.key});
  @override
  State<TbmDuyTThi> createState() => _TbmDuyTThiState();
}

class _TbmDuyTThiState extends State<TbmDuyTThi> {
  String _tab = TT.choDuyet;

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Duyệt đề thi',
      showBack: true,
      bottom: const TbmBottomNav(chiSo: 1),
      body: StoreView<List<DeThi>>(
        loader: () => QuanLyStore.deTheoTrangThai(_tab),
        builder: (context, items, _) => Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: ChipBar(
              options: [
                MapEntry<String?, String>(TT.choDuyet, 'Chờ duyệt (${QuanLyStore.demDe(TT.choDuyet)})'),
                const MapEntry<String?, String>(TT.daDuyet, 'Đã duyệt'),
                const MapEntry<String?, String>(TT.tuChoi, 'Từ chối'),
              ],
              value: _tab,
              onChanged: (v) => setState(() => _tab = v ?? TT.choDuyet),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const EmptyNote('Không có đề nào ở mục này.')
                : ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 16), children: [
                    for (final e in items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AppCard(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [
                              Expanded(child: Text(e.name, style: tsBody(14, FontWeight.w700))),
                              statusPill(e.status),
                            ]),
                            const SizedBox(height: 4),
                            Text('GV: ${e.authorName} · ${e.questionIds.length} câu · ${e.duration} phút', style: tsMuted(12)),
                            const SizedBox(height: 10),
                            PrimaryButton('Xem chi tiết', outlined: true,
                                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TbmChiTiTDuyT(examId: e.id)))),
                          ]),
                        ),
                      ),
                  ]),
          ),
        ]),
      ),
    );
  }
}
