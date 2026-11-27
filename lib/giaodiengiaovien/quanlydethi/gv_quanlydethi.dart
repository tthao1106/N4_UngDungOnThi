import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodiengiaovien/chambaivan/gv_giaobai.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/exam_draft.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_tt.dart';
import 'package:ungdungonthi/giaodiengiaovien/quanlydethi/gv_taode_xemtt.dart';

/// Quản lý đề thi của Giáo viên (Nháp / Chờ duyệt / Đã duyệt / Từ chối / Đề hệ thống).
class GvQuNLThi extends StatefulWidget {
  const GvQuNLThi({super.key});
  @override
  State<GvQuNLThi> createState() => _GvQuNLThiState();
}

class _GvQuNLThiState extends State<GvQuNLThi> {
  static const Map<String, String> _tabs = {
    TT.nhap: 'Nháp',
    TT.choDuyet: 'Chờ duyệt',
    TT.daDuyet: 'Đã duyệt',
    TT.tuChoi: 'Từ chối',
    'LIBRARY': 'Đề hệ thống',
  };
  String _tab = TT.nhap;

  @override
  Widget build(BuildContext context) {
    final me = QuanLyStore.gv;
    return ScreenShell(
      title: 'Quản lý đề thi',
      bottom: const GvBottomNav(chiSo: 2),
      actions: [
        InkWell(
          onTap: () => gvMoLuong(context, GvTOBC1()),
          child: Text('+ Tạo đề', style: tsBody(13, FontWeight.w700, kBlue)),
        ),
      ],
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: ChipBar(
            options: [for (final e in _tabs.entries) MapEntry<String?, String>(e.key, e.value)],
            value: _tab,
            onChanged: (v) => setState(() => _tab = v ?? TT.nhap),
          ),
        ),
        Expanded(
          child: StoreView<List<DeThi>>(
            loader: () => _tab == 'LIBRARY' ? QuanLyStore.thuVienDe() : QuanLyStore.deCuaToi(me, _tab),
            builder: (context, items, _) {
              if (items.isEmpty) return const EmptyNote('Chưa có đề nào ở mục này.');
              return ListView(padding: const EdgeInsets.all(16), children: [
                for (final e in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Expanded(child: Text(e.name, style: tsBody(14, FontWeight.w700))),
                          if (_tab != 'LIBRARY') statusPill(e.status),
                        ]),
                        const SizedBox(height: 4),
                        Text('${e.questionIds.length} câu · ${e.duration} phút · ${e.examType}'
                            '${_tab == 'LIBRARY' ? ' · ${e.scope == 'SYSTEM' ? 'Hệ thống' : e.authorName}' : ''}', style: tsMuted(12)),
                        if (e.status == TT.tuChoi && (e.rejectReason ?? '').isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text('Lý do: ${e.rejectReason}', style: tsBody(12, FontWeight.w500, kRed)),
                        ],
                        const SizedBox(height: 10),
                        Row(children: [
                          if (_tab == TT.daDuyet) ...[
                            Expanded(child: PrimaryButton('Giao bài', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GvGiaoBI(examId: e.id))))),
                            const SizedBox(width: 8),
                          ],
                          if (_tab == TT.nhap || _tab == TT.tuChoi) ...[
                            Expanded(
                              child: PrimaryButton(_tab == TT.nhap ? 'Tiếp tục soạn' : 'Sửa và gửi lại', onTap: () {
                                ExamDraft.nap(e);
                                gvMoLuong(context, GvTOBC1(keepDraft: true));
                              }),
                            ),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                            child: PrimaryButton('Xem', outlined: true,
                                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GvTOBC3(examId: e.id)))),
                          ),
                        ]),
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
