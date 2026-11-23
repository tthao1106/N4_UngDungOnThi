import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';
import 'package:ungdungonthi/main/notification_view.dart';

/// Thông báo của Trưởng bộ môn - dùng màn hình chung.
class TbmThNgBO extends StatelessWidget {
  const TbmThNgBO({super.key});
  @override
  Widget build(BuildContext context) => NotificationScreen(nguoi: QuanLyStore.tbm);
}
