import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/ui_kit.dart';
import 'package:ungdungonthi/giaodientruongbomon/quanlygiaovien/tbm_ql_gv.dart';
import 'package:ungdungonthi/giaodientruongbomon/tbm_chung.dart';

/// Cá nhân Trưởng bộ môn
class TbmCNhN extends StatelessWidget {
  const TbmCNhN({super.key});

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          SizedBox(width: 80, child: Text(label, style: tsMuted(12))),
          Expanded(child: Text(value, style: tsBody(13))),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: QuanLyStore.revision,
      builder: (context, _, __) {
        final me = QuanLyStore.tbm;
        return ScreenShell(
      title: 'Cá nhân',
      bottom: const TbmBottomNav(chiSo: 4),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        AppCard(
          child: Row(children: [
            const CircleAvatar(radius: 28, backgroundColor: kBlueSoft, child: Icon(Icons.person, color: kBlue, size: 30)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(me.ten, style: tsBody(16, FontWeight.w700)),
                Text('Trưởng bộ môn ${me.mon}', style: tsMuted(12)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        AppCard(child: Column(children: [
          _row('Trường', me.truong),
          _row('Bộ môn', me.mon),
          _row('Email', me.email),
        ])),
        const SizedBox(height: 12),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Môn dùng để demo (dữ liệu tải từ API theo môn)', style: tsBody(13, FontWeight.w700)),
            const SizedBox(height: 8),
            ValueListenableBuilder<int>(
              valueListenable: QuanLyStore.revision,
              builder: (_, __, ___) => Wrap(spacing: 8, children: [
                for (final e in QuanLyStore.tenMon.entries)
                  ChoiceChip(
                    label: Text(e.value),
                    selected: QuanLyStore.monId == e.key,
                    selectedColor: kBlue,
                    labelStyle: tsBody(12, FontWeight.w600, QuanLyStore.monId == e.key ? Colors.white : kMuted),
                    onSelected: (_) => QuanLyStore.doiMon(e.key),
                  ),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        AppCard(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TbmQuNLGiOViN())),
          child: Row(children: [
            Expanded(child: Text('Giáo viên bộ môn', style: tsBody(13))),
            const Text('›'),
          ]),
        ),
        const SizedBox(height: 24),
        PrimaryButton('Đăng xuất', color: kRed, outlined: true, onTap: () {
              Navigator.popUntil(context, (r) => r.isFirst); // về màn đầu tiên (Đăng nhập / chọn vai trò)
        }),
      ]),
        );
      },
    );
  }
}
