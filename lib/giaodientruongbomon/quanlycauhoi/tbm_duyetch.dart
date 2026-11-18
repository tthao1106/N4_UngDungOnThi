import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlycauhoi/tbm_ct_ch.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlydethi/tbm_duyetde.dart';
import 'package:ungdungonthi/giaodientruongbomon/tbm_chung.dart';

/// Duyệt câu hỏi - danh sách câu đang chờ duyệt
class TbmDuyTCUHI extends StatefulWidget {
  const TbmDuyTCUHI({super.key});
  @override
  State<TbmDuyTCUHI> createState() => _TbmDuyTCUHIState();
}

class _TbmDuyTCUHIState extends State<TbmDuyTCUHI> {
  String _q = '';
  String? _level;
  String? _teacher;

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Duyệt câu hỏi',
      bottom: const TbmBottomNav(chiSo: 1),
      actions: [
        InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TbmDuyTThi())),
          child: Text('Duyệt đề', style: tsBody(13, FontWeight.w700, kBlue)),
        ),
      ],
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(children: [
            SearchBox(hint: 'Tìm câu hỏi chờ duyệt...', onChanged: (v) => setState(() => _q = v)),
            const SizedBox(height: 8),
            ChipBar(
              options: [
                const MapEntry<String?, String>(null, 'Mọi giáo viên'),
                for (final t in QuanLyStore.dsGiaoVien) MapEntry<String?, String>(t.id, t.ten),
              ],
              value: _teacher,
              onChanged: (v) => setState(() => _teacher = v),
            ),
            if (QuanLyStore.coMucDo) ...[
            const SizedBox(height: 8),
            ChipBar(
              options: [const MapEntry<String?, String>(null, 'Mọi mức độ'), for (final l in kMucDo) MapEntry<String?, String>(l, l)],
              value: _level,
              onChanged: (v) => setState(() => _level = v),
            ),
            ],
          ]),
        ),
        Expanded(
          child: StoreView<List<CauHoi>>(
            loader: () => QuanLyStore.choDuyet(tacGiaId: _teacher, difficulty: _level, tuKhoa: _q),
            builder: (context, items, _) {
              if (items.isEmpty) return const EmptyNote('Không còn câu hỏi nào chờ duyệt.');
              return ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), children: [
                for (var i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                          builder: (_) => TbmChiTiTDuyTCUHI(ids: [for (final x in items) x.id], index: i))),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(plain(items[i].content), maxLines: 2, overflow: TextOverflow.ellipsis, style: tsBody(13)),
                        const SizedBox(height: 6),
                        Wrap(spacing: 6, children: [Pill(items[i].isEssay ? 'Tự luận' : 'Trắc nghiệm'), if (items[i].difficulty != null) difficultyPill(items[i].difficulty), statusPill(TT.choDuyet)]),
                        const SizedBox(height: 6),
                        Text('${items[i].authorName} · ${timeAgo(items[i].createdDate)}', style: tsMuted(11)),
                      ]),
                    ),
                  ),
              ]);
            },
          ),
        ),
      ]),
    );
  }
}
