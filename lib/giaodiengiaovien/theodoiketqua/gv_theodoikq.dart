import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/GiaoBaiData.dart';
import 'package:ungdungonthi/main/ui_giaobai.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Kết quả của một bài đã giao: số bài nộp, điểm TB / cao nhất, phân bố điểm, danh sách học sinh.
class GvTheoDIKTQu extends StatelessWidget {
  final BaiGiao bai;
  const GvTheoDIKTQu({super.key, required this.bai});

  static const List<String> _nhanDiem = ['<5', '5-6', '6-7', '7-8', '8-9', '9-10'];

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

  String _diem(double? d) => d == null ? '--' : d.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Kết quả bài giao',
      showBack: true,
      body: AsyncView<KetQuaBai>(
        loader: () => GiaoBaiApi.ketQua(bai.id),
        builder: (context, kq, reload) {
          final dist = kq.distribution.length == 6
              ? kq.distribution
              : List<int>.filled(6, 0);
          var max = 1;
          for (final c in dist) {
            if (c > max) max = c;
          }
          return RefreshIndicator(
            onRefresh: reload,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(kq.title, style: tsBody(15, FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(
                        'Lớp ${kq.className} · Đã nộp ${kq.submittedCount} / ${kq.studentCount} học sinh · Hạn ${fmtGioNgan(kq.due)}',
                        style: tsMuted(12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _o('Điểm trung bình', _diem(kq.avgScore)),
                    const SizedBox(width: 12),
                    _o('Điểm cao nhất', _diem(kq.maxScore)),
                  ],
                ),
                const SizedBox(height: 12),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Phân bố điểm', style: tsBody(13, FontWeight.w700)),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          for (var i = 0; i < 6; i++)
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('${dist[i]}', style: tsMuted(11)),
                                const SizedBox(height: 4),
                                Container(
                                  width: 28,
                                  height: 6 + 70 * (dist[i] / max),
                                  decoration: BoxDecoration(
                                    color: kBlue,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(_nhanDiem[i], style: tsMuted(11)),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text('Học sinh', style: tsBody(13, FontWeight.w700)),
                const SizedBox(height: 8),
                if (kq.students.isEmpty)
                  const EmptyNote('Trường chưa có học sinh nào.')
                else
                  AppCard(
                    child: Column(
                      children: [
                        for (final s in kq.students)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(s.name, style: tsBody(13)),
                                      Text(
                                        s.submitted
                                            ? 'Nộp lúc ${fmtGioNgan(s.submittedAt)}'
                                            : 'Chưa nộp',
                                        style: tsMuted(12),
                                      ),
                                    ],
                                  ),
                                ),
                                if (s.score != null)
                                  Text(
                                    s.score!.toStringAsFixed(1),
                                    style: tsBody(14, FontWeight.w700, kBlue),
                                  ),
                              ],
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
    );
  }
}
