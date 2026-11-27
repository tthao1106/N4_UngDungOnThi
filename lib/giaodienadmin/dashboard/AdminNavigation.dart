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

void _returnToAdminRoute(BuildContext context, String routeName) {
  final navigator = Navigator.of(context);
  var targetFound = false;

  navigator.popUntil((route) {
    if (route.settings.name == routeName) {
      targetFound = true;
      return true;
    }

    return route.isFirst;
  });

  if (!targetFound) {
    navigator.pushNamedAndRemoveUntil(routeName, (route) => false);
  }
}

void returnToAdminDashboard(BuildContext context) =>
    _returnToAdminRoute(context, AdminRouteNames.dashboard);

void returnToAdminMenu(BuildContext context) =>
    _returnToAdminRoute(context, AdminRouteNames.menu);

void openAdminMenuItem(BuildContext context, Widget page) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => AdminMenuBack(child: page)),
    (route) => route.settings.name == AdminRouteNames.menu,
  );
}

class AdminDashboardBack extends StatelessWidget {
  const AdminDashboardBack({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope<void>(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) returnToAdminDashboard(context);
    },
    child: child,
  );
}

class AdminMenuBack extends StatelessWidget {
  const AdminMenuBack({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope<void>(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) returnToAdminMenu(context);
    },
    child: child,
  );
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
            imageUrl: '',
            width: 30,
            height: 30,
            margin: const EdgeInsets.only(right: 23),
            icon: Icons.home_outlined,
            label: 'Trang chủ',
            keyValue: AdminRouteNames.dashboard,
            onTap: () => returnToAdminDashboard(context),
            isActive: currentIndex == 0,
            allowActiveTap: allowActiveTap,
          ),
          _AdminImageNavItem(
            imageUrl: '',
            width: 25,
            height: 25,
            icon: Icons.grid_view_outlined,
            label: 'Menu',
            keyValue: AdminRouteNames.menu,
            onTap: () {
              if (currentIndex != 1) {
                Navigator.of(context).pushNamed(AdminRouteNames.menu);
              }
            },
            isActive: currentIndex == 1,
            allowActiveTap: allowActiveTap,
          ),
          const Expanded(child: SizedBox()),
          _AdminImageNavItem(
            imageUrl: '',
            width: 30,
            height: 30,
            icon: Icons.checklist_outlined,
            label: 'Cần xử lý',
            keyValue: AdminRouteNames.pending,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DanhMuc01TongQuan(),
              ),
            ),
            isActive: currentIndex == 3,
            allowActiveTap: allowActiveTap,
          ),
          const Expanded(child: SizedBox()),
          _AdminImageNavItem(
            imageUrl: '',
            width: 30,
            height: 30,
            icon: Icons.bar_chart,
            label: 'Thống kê',
            keyValue: AdminRouteNames.notifications,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ThongKe01TongQuan(),
              ),
            ),

            isActive: currentIndex == 2,
            allowActiveTap: allowActiveTap,
          ),
          const Expanded(child: SizedBox()),
          _AdminImageNavItem(
            imageUrl: '',
            width: 30,
            height: 30,
            icon: Icons.person_outline,
            label: 'Cá nhân',
            keyValue: AdminRouteNames.profile,
            onTap: () {
              if (currentIndex != 4) {
                Navigator.of(context).pushNamed(AdminRouteNames.profile);
              }
            },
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
