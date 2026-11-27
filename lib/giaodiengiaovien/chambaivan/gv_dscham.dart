import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodiengiaovien/chambaivan/gv_chambaivan.dart';
import 'package:ungdungonthi/giaodiengiaovien/gv_chung.dart';
import 'package:ungdungonthi/main/GiaoBaiData.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_giaobai.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Danh sách bài tự luận học sinh đã nộp (lấy từ database) để Giáo viên chấm.
class GvDanhSChChChM extends StatefulWidget {
  const GvDanhSChChChM({super.key});

  @override
  State<GvDanhSChChChM> createState() => _GvDanhSChChChMState();
}

class _GvDanhSChChChMState extends State<GvDanhSChChChM> {
  final GlobalKey<AsyncViewState<List<BaiNop>>> _key =
      GlobalKey<AsyncViewState<List<BaiNop>>>();
  String _tab = 'need';

  (String, Color, Color) _tt(BaiNop b) => switch (b.status) {
    'RETURNED' => ('Đã chấm', const Color(0xFFDCFCE7), kGreen),
    'DRAFT' => ('Đã lưu nháp', const Color(0xFFFEF3C7), const Color(0xFFB45309)),
    _ => ('Cần chấm', const Color(0xFFFEF3C7), const Color(0xFFB45309)),
  };

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Chấm bài ${QuanLyStore.gv.mon}',
      bottom: const GvBottomNav(chiSo: 3),
      body: AsyncView<List<BaiNop>>(
        key: _key,
        loader: GiaoBaiApi.dsBaiNop,
        builder: (context, ds, reload) {
          if (ds.isEmpty) {
            return const EmptyNote(
              'Chưa có bài tự luận nào được nộp.\nBài trắc nghiệm được chấm tự động, không cần chấm tay.',
            );
          }
          final can = ds.where((b) => !b.daCham).toList();
          final da = ds.where((b) => b.daCham).toList();
          final hienThi = _tab == 'need' ? can : da;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tiến độ chấm: ${da.length} / ${ds.length} bài',
                        style: tsBody(13, FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: ds.isEmpty ? 0 : da.length / ds.length,
                        minHeight: 8,
                        color: kBlue,
                        backgroundColor: kBlueSoft,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: ChipBar(
                  options: [
                    MapEntry<String?, String>('need', 'Cần chấm (${can.length})'),
                    MapEntry<String?, String>('done', 'Đã chấm (${da.length})'),
                  ],
                  value: _tab,
                  onChanged: (v) => setState(() => _tab = v ?? 'need'),
                ),
              ),
              Expanded(
                child: hienThi.isEmpty
                    ? EmptyNote(
                        _tab == 'need'
                            ? 'Không còn bài nào cần chấm.'
                            : 'Chưa chấm bài nào.',
                      )
                    : RefreshIndicator(
                        onRefresh: reload,
                        child: ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            for (final b in hienThi)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: AppCard(
                                  onTap: () async {
                                    final xong = await Navigator.push<bool>(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => GvChMBIVN(bai: b),
                                      ),
                                    );
                                    if (xong == true) reload();
                                  },
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              b.studentName,
                                              style: tsBody(14, FontWeight.w700),
                                            ),
                                          ),
                                          Pill(
                                            _tt(b).$1,
                                            bg: _tt(b).$2,
                                            fg: _tt(b).$3,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${b.assignmentTitle} · Lớp ${b.className}',
                                        style: tsMuted(12),
                                      ),
                                      Text(
                                        'Nộp ${fmtGio(b.submittedAt)}',
                                        style: tsMuted(12),
                                      ),
                                      if (b.score != null)
                                        Text(
                                          'Điểm: ${b.score!.toStringAsFixed(1)}',
                                          style: tsBody(12, FontWeight.w700, kBlue),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
