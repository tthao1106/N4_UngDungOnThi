import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlydanhmuc/DanhMuc01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe01TongQuan.dart';

class AdminRouteNames {
  static const dashboard = '/admin/dashboard';
  static const menu = '/admin/menu';
  static const notifications = '/admin/notifications';
  static const unreadNotifications = '/admin/notifications/unread';
  static const pending = '/admin/pending';
  static const profile = '/admin/profile';

  static const accounts = '/admin/accounts';
  static const schools = '/admin/schools';
  static const questions = '/admin/questions';
  static const exams = '/admin/exams';
  static const documents = '/admin/documents';
  static const systemNotifications = '/admin/system-notifications';
}

class AdminBottomNavigation extends StatelessWidget {
  const AdminBottomNavigation({
    super.key,
    required this.currentIndex,
    this.allowActiveTap = true,
  });

  final int currentIndex;
  final bool allowActiveTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFD8EFF4),
      padding: const EdgeInsets.only(top: 14, bottom: 14, left: 21, right: 21),
      width: double.infinity,
      child: Row(
        children: [
          _AdminImageNavItem(
            imageUrl:
                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sbvfvzay_expires_30_days.png',
            width: 30,
            height: 30,
            margin: const EdgeInsets.only(right: 23),
            icon: Icons.home_outlined,
            label: 'Trang chủ',
            keyValue: AdminRouteNames.dashboard,
            onTap: () => Navigator.of(
              context,
            ).pushReplacementNamed(AdminRouteNames.dashboard),
            isActive: currentIndex == 0,
            allowActiveTap: allowActiveTap,
          ),
          _AdminImageNavItem(
            imageUrl:
                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lyl1k5wc_expires_30_days.png',
            width: 25,
            height: 25,
            icon: Icons.grid_view_outlined,
            label: 'Menu',
            keyValue: AdminRouteNames.menu,
            onTap: () => Navigator.of(
              context,
            ).pushReplacementNamed(AdminRouteNames.menu),
            isActive: currentIndex == 1,
            allowActiveTap: allowActiveTap,
          ),
          const Expanded(child: SizedBox()),
          _AdminImageNavItem(
            imageUrl:
                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gz87ra7o_expires_30_days.png',
            width: 30,
            height: 30,
            icon: Icons.checklist_outlined,
            label: 'Cần xử lý',
            keyValue: AdminRouteNames.pending,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DanhMuc01TongQuan())),
            isActive: currentIndex == 3,
            allowActiveTap: allowActiveTap,
          ),
          const Expanded(child: SizedBox()),
          _AdminImageNavItem(
            imageUrl:
                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/q44pa5gi_expires_30_days.png',
            width: 30,
            height: 30,
            icon: Icons.notifications_none_outlined,
            label: 'Thông báo',
            keyValue: AdminRouteNames.notifications,
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ThongKe01TongQuan())),

            isActive: currentIndex == 2,
            allowActiveTap: allowActiveTap,
          ),
          const Expanded(child: SizedBox()),
          _AdminImageNavItem(
            imageUrl:
                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/eys8re04_expires_30_days.png',
            width: 30,
            height: 30,
            icon: Icons.person_outline,
            label: 'Cá nhân',
            keyValue: AdminRouteNames.profile,
            onTap: () => Navigator.of(
              context,
            ).pushReplacementNamed(AdminRouteNames.profile),
            isActive: currentIndex == 4,
            allowActiveTap: allowActiveTap,
          ),
        ],
      ),
    );
  }
}

class AdminClassicBottomNavigation extends StatelessWidget {
  const AdminClassicBottomNavigation({
    super.key,
    this.currentIndex,
    this.allowActiveTap = true,
  });

  final int? currentIndex;
  final bool allowActiveTap;

  @override
  Widget build(BuildContext context) {
    return AdminBottomNavigation(
      currentIndex: currentIndex ?? -1,
      allowActiveTap: allowActiveTap,
    );
  }
}

class _AdminImageNavItem extends StatelessWidget {
  const _AdminImageNavItem({
    required this.imageUrl,
    required this.width,
    required this.height,
    required this.icon,
    required this.label,
    required this.keyValue,
    required this.onTap,
    required this.isActive,
    required this.allowActiveTap,
    this.margin = EdgeInsets.zero,
  });

  final String imageUrl;
  final double width;
  final double height;
  final IconData icon;
  final String label;
  final String keyValue;
  final VoidCallback? onTap;
  final bool isActive;
  final bool allowActiveTap;
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: Semantics(
        button: onTap != null,
        enabled: onTap != null,
        label: label,
        child: Tooltip(
          message: label,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              key: ValueKey<String>('admin-navigation-$keyValue'),
              customBorder: const CircleBorder(),
              onTap: onTap == null || (isActive && !allowActiveTap)
                  ? null
                  : onTap,
              child: SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: SizedBox(
                    width: width,
                    height: height,
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        icon,
                        color: const Color(0xFF072C56),
                        size: width,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
