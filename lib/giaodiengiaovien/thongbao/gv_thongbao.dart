import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/notification_view.dart';

/// Thông báo của Giáo viên - dùng màn hình chung.
class GvThNgBO extends StatelessWidget {
  const GvThNgBO({super.key});
  @override
  Widget build(BuildContext context) => NotificationScreen(nguoi: QuanLyStore.gv);
}
