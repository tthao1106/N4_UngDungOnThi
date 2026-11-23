import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodiengiaovien/trangchu/gv_dashboard.dart';
import 'package:ungdungonthi/giaodientruongbomon/trangchu/tbm_dashboard.dart';

/// ĐIỂM VÀO RIÊNG để chạy chỉ 2 giao diện Giáo viên + Trưởng bộ môn

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GvTbmApp());
}

class GvTbmApp extends StatelessWidget {
  const GvTbmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ôn thi THPT - GV / TBM',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF2563EB)),
      home: const _ChonVaiTro(),
    );
  }
}

class _ChonVaiTro extends StatelessWidget {
  const _ChonVaiTro();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('Chọn vai trò để chạy thử', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GvDashboard())),
                  child: const Text('Giáo viên'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TbmDashboard())),
                  child: const Text('Trưởng bộ môn'),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
