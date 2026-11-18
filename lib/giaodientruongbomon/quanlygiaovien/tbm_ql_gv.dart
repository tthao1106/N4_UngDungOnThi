import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';

/// Giáo viên bộ môn (cùng trường + cùng môn)
class TbmQuNLGiOViN extends StatefulWidget {
  const TbmQuNLGiOViN({super.key});
  @override
  State<TbmQuNLGiOViN> createState() => _TbmQuNLGiOViNState();
}

class _TbmQuNLGiOViNState extends State<TbmQuNLGiOViN> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    return ScreenShell(
      title: 'Giáo viên bộ môn',
      showBack: true,
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: SearchBox(hint: 'Tìm giáo viên...', onChanged: (v) => setState(() => _q = v)),
        ),
        Expanded(
          child: StoreView<List<({NguoiDung gv, int soCau, int? tyLeDuyet})>>(
            loader: () => QuanLyStore.thongKeGiaoVien(tuKhoa: _q),
            builder: (context, items, _) {
              if (items.isEmpty) return const EmptyNote('Không có giáo viên nào.');
              return ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), children: [
                for (final t in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      child: Row(children: [
                        const CircleAvatar(backgroundColor: kBlueSoft, child: Icon(Icons.person, color: kBlue)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(t.gv.ten, style: tsBody(14, FontWeight.w700)),
                            Text('Đã đóng góp ${t.soCau} câu hỏi', style: tsMuted(12)),
                          ]),
                        ),
                        Text(t.tyLeDuyet == null ? '—' : '${t.tyLeDuyet}%', style: tsBody(14, FontWeight.w700, kGreen)),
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
