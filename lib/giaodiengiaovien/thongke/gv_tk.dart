import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/GiaoBaiData.dart';
import 'package:ungdungonthi/main/ui_giaobai.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Thống kê của Giáo viên - số liệu thật tính từ database theo khoảng thời gian.
class GvThNgK extends StatefulWidget {
  const GvThNgK({super.key});

  @override
  State<GvThNgK> createState() => _GvThNgKState();
}

class _GvThNgKState extends State<GvThNgK> {
  String _range = '30';

  Widget _o(String nhan, String giaTri) => Expanded(
    child: AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(nhan, style: tsMuted(12)),
          const SizedBox(height: 4),
          Text(giaTri, style: tsTitle(22)),
        ],
      ),
    ),
  );

  Widget _thanhTyLe(ThongKeGv t) {
    final tong = t.approvedPercent + t.pendingPercent + t.rejectedPercent;
    if (tong == 0) {
      return Container(
        height: 10,
        decoration: BoxDecoration(
          color: kBorder,
          borderRadius: BorderRadius.circular(6),
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 10,
        child: Row(
          children: [
            if (t.approvedPercent > 0)
              Expanded(flex: t.approvedPercent, child: Container(color: kGreen)),
            if (t.pendingPercent > 0)
              Expanded(flex: t.pendingPercent, child: Container(color: kAmber)),
            if (t.rejectedPercent > 0)
              Expanded(flex: t.rejectedPercent, child: Container(color: kRed)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Thống kê',
      showBack: true,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: ChipBar(
              options: const [
                MapEntry<String?, String>('7', '7 ngày'),
                MapEntry<String?, String>('30', '30 ngày'),
                MapEntry<String?, String>('term', 'Học kỳ'),
              ],
              value: _range,
              onChanged: (v) => setState(() => _range = v ?? '30'),
            ),
          ),
          Expanded(
            child: AsyncView<ThongKeGv>(
              key: ValueKey<String>(_range),
              loader: () => GiaoBaiApi.thongKe(_range),
              builder: (context, t, reload) {
                final coCau = t.questionsCreated > 0;
                const trong = 'Chưa có dữ liệu làm bài trong giai đoạn này.';
                return RefreshIndicator(
                  onRefresh: reload,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Row(
                        children: [
                          _o('Câu hỏi đã tạo', '${t.questionsCreated}'),
                          const SizedBox(width: 12),
                          _o('Tỷ lệ được duyệt', coCau ? '${t.approvedRate}%' : '--'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _o('Bài đã giao', '${t.assignmentCount}'),
                          const SizedBox(width: 12),
                          _o(
                            'Điểm TB học sinh',
                            t.avgScore == null ? '--' : t.avgScore!.toStringAsFixed(1),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tỷ lệ duyệt / từ chối câu hỏi',
                              style: tsBody(13, FontWeight.w700),
                            ),
                            const SizedBox(height: 10),
                            _thanhTyLe(t),
                            const SizedBox(height: 8),
                            Text(
                              coCau
                                  ? 'Duyệt ${t.approvedPercent}% · Chờ ${t.pendingPercent}% · Từ chối ${t.rejectedPercent}%'
                                  : 'Chưa có câu hỏi nào được gửi duyệt trong giai đoạn này.',
                              style: tsMuted(12),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Điểm trung bình theo chuyên đề',
                              style: tsBody(13, FontWeight.w700),
                            ),
                            const SizedBox(height: 10),
                            if (t.topicScores.isEmpty)
                              Text(trong, style: tsMuted(12))
                            else
                              for (final c in t.topicScores)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 5),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 110,
                                        child: Text(
                                          c.topic,
                                          overflow: TextOverflow.ellipsis,
                                          style: tsMuted(12),
                                        ),
                                      ),
                                      Expanded(
                                        child: LinearProgressIndicator(
                                          value: (c.score / 10).clamp(0.0, 1.0),
                                          minHeight: 8,
                                          color: kBlue,
                                          backgroundColor: kBlueSoft,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        c.score.toStringAsFixed(1),
                                        style: tsBody(12, FontWeight.w700),
                                      ),
                                    ],
                                  ),
                                ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Câu học sinh hay sai nhất',
                              style: tsBody(13, FontWeight.w700),
                            ),
                            const SizedBox(height: 10),
                            if (t.hardest.isEmpty)
                              Text(trong, style: tsMuted(12))
                            else
                              for (var i = 0; i < t.hardest.length; i++)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Text(
                                    '${i + 1}. ${t.hardest[i].content} (${t.hardest[i].rate}% đúng)',
                                    style: tsBody(12, FontWeight.w400),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
