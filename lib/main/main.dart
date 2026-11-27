
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:ungdungonthi/dangnhaptaikhoan/DangNhap.dart';
import 'package:ungdungonthi/firebase_options.dart';
import 'package:ungdungonthi/services/auth_service.dart';
import 'package:ungdungonthi/services/push_notification_service.dart';

import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/Dashboard09CanXuLy.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13146.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13147.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';

import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi01DanhSachMonHoc.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu01DanhSachMon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone13149.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT01DanhSachDaGui.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc01DanhSach.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan01HoSo.dart';
import 'package:ungdungonthi/giaodienhocsinh/app_settings.dart';


// Đổi đường dẫn này nếu CaiDat.dart
// nằm trong thư mục khác.
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/CaiDat.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  try {
    await PushNotificationService.instance.initialize(
      tokenProvider: AuthService.getToken,
    );
  } catch (error) {
    debugPrint('Không khởi tạo được dịch vụ thông báo đẩy: $error');
  }
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const UngDungOnThi());
}

class UngDungOnThi extends StatelessWidget {
  const UngDungOnThi({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppSettings.darkMode,
      builder: (context, isDark, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          // Chuyển giao diện theo công tắc
          // trong màn hình Cài đặt.
          themeMode: isDark
              ? ThemeMode.dark
              : ThemeMode.light,

          // GIAO DIỆN SÁNG
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,

            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFED75A3),
              brightness: Brightness.light,
            ),

            scaffoldBackgroundColor:
                const Color(0xFFF8FAFD),

            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFF8FAFD),
              foregroundColor: Color(0xFF30394B),
              surfaceTintColor: Colors.transparent,
            ),

            cardTheme: CardThemeData(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            elevatedButtonTheme:
                ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFFED75A3),
                foregroundColor: Colors.white,
              ),
            ),
          ),

          // GIAO DIỆN TỐI
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,

            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFED75A3),
              brightness: Brightness.dark,
              surface: const Color(0xFF252532),
            ),

            scaffoldBackgroundColor:
                const Color(0xFF15151F),

            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF15151F),
              foregroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
            ),

            cardTheme: CardThemeData(
              color: const Color(0xFF252532),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            iconTheme: const IconThemeData(
              color: Color(0xFFF4A1C3),
            ),

            textTheme: const TextTheme(
              bodyLarge: TextStyle(
                color: Colors.white,
              ),
              bodyMedium: TextStyle(
                color: Color(0xFFE5E5EB),
              ),
              titleLarge: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            elevatedButtonTheme:
                ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFFED75A3),
                foregroundColor: Colors.white,
              ),
            ),

            switchTheme: SwitchThemeData(
              thumbColor:
                  WidgetStateProperty.resolveWith(
                (states) {
                  if (states.contains(
                    WidgetState.selected,
                  )) {
                    return const Color(0xFFED75A3);
                  }
                  return Colors.grey;
                },
              ),
              trackColor:
                  WidgetStateProperty.resolveWith(
                (states) {
                  if (states.contains(
                    WidgetState.selected,
                  )) {
                    return const Color(0xFF70455B);
                  }
                  return const Color(0xFF464653);
                },
              ),
            ),
          ),

          // GIỮ NGUYÊN MÀN HÌNH ĐĂNG NHẬP
          home: DangNhap(),

          // GIỮ NGUYÊN TOÀN BỘ ROUTE ADMIN
          routes: {
            AdminRouteNames.dashboard:
                (_) => DashboardIPhone13145(),

            AdminRouteNames.menu:
                (_) => DashboardMenuMoRong(),

            AdminRouteNames.notifications:
                (_) => DashboardIPhone13146(),

            AdminRouteNames.unreadNotifications:
                (_) => DashboardIPhone13147(),

            AdminRouteNames.pending:
                (_) => Dashboard09CanXuLy(),

            AdminRouteNames.profile:
                (_) => CaNhan01HoSo(),

            AdminRouteNames.accounts:
                (_) => TaiKhoanIPhone13149(),

            AdminRouteNames.schools:
                (_) => TruongHoc01DanhSach(),

            AdminRouteNames.questions:
                (_) => CauHoi01DanhSachMonHoc(),

            AdminRouteNames.exams:
                (_) => De01DanhSachDeThi(),

            AdminRouteNames.documents:
                (_) => TaiLieu01DanhSachMon(),

            AdminRouteNames.systemNotifications:
                (_) => ThongBaoHT01DanhSachDaGui(),

            // Các route của role khác
            // vẫn có thể thêm tại đây.
          },
        );
      },
    );
  }
}
