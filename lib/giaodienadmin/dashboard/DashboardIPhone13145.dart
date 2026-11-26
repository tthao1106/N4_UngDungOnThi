import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi01DanhSachMonHoc.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu01DanhSachMon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT01DanhSachDaGui.dart';
import 'package:ungdungonthi/models/dashboard_summary.dart';
import 'package:ungdungonthi/services/dashboard_service.dart';

class DashboardIPhone13145 extends StatefulWidget {
  final String fullName;
  final String? avatar;

  const DashboardIPhone13145({
    super.key,
    this.fullName = "Quản trị viên",
    this.avatar,
  });
  @override
  DashboardIPhone13145State createState() => DashboardIPhone13145State();
}

class DashboardIPhone13145State extends State<DashboardIPhone13145> {
  DashboardSummary? dashboardSummary;
  bool isLoading = true;
  String? errorMessage;

  Widget _buildAvatar() {
    final avatar = widget.avatar;

    if (avatar == null || avatar.isEmpty) {
      return const CircleAvatar(
        radius: 32,
        child: Icon(Icons.person, size: 35),
      );
    }

    final avatarUrl = 'https://bjn18zg9-5270.asse.devtunnels.ms$avatar';

    return CircleAvatar(
      radius: 32,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: Image.network(
          avatarUrl,
          width: 64,
          height: 64,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.person, size: 35);
          },
        ),
      ),
    );
  }

  Future<void> loadDashboard() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
      final result = await DashboardService.getDashboardSummary();
      if (!mounted) return;
      setState(() {
        dashboardSummary = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  static const _titleColor = Color(0xFF0E4974);
  static const _white = Color(0xFFFFFFFF);

  static const _cardShadow = [
    BoxShadow(color: Color(0x12000000), blurRadius: 10, offset: Offset(0, 3)),
  ];

  // Ảnh dùng chung (để trống đường dẫn, bạn tự thêm)
  Widget _img(double size, String imgPath, {double radius = 0}) => SizedBox(
    width: size,
    height: size,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(imgPath, fit: BoxFit.fill),
    ),
  );

  // Tiêu đề mục: "Cần xử lý", "Truy cập nhanh", "Hoạt động gần đây"
  Widget _buildSectionTitle(String text, {double bottom = 10}) => Container(
    margin: EdgeInsets.only(bottom: bottom, left: 18),
    child: Text(
      text,
      style: const TextStyle(
        color: _titleColor,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  // Thẻ thống kê (Trường học, Tài khoản)
  Widget _buildStatCard({
    required String value,
    required String label,
    required VoidCallback onTap,
    EdgeInsets margin = EdgeInsets.zero,
    String imgPath = '',
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          margin: margin,
          padding: const EdgeInsets.symmetric(vertical: 31),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE8F0F8), width: 1),
            borderRadius: BorderRadius.circular(16),
            color: _white,
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _img(30, imgPath),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: Color(0xFF072C56),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Color(0xFF6796C6),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Thẻ cảnh báo "Cần xử lý"
  Widget _buildAlertCard({
    required String text,
    required EdgeInsets margin,
    Key? key,
    VoidCallback? onTap,
    bool hasLeftIcon = false,
    bool bold = false,
  }) {
    return InkWell(
      key: key,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: margin,
        padding: EdgeInsets.symmetric(
          vertical: 5,
          horizontal: hasLeftIcon ? 13 : 0,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0x4D000000), width: 1),
          borderRadius: BorderRadius.circular(5),
          color: _white,
        ),
        child: Row(
          children: [
            if (hasLeftIcon) ...[
              _img(25, ''),
              const SizedBox(width: 6),
            ] else
              const SizedBox(width: 44),
            Text(
              text,
              style: TextStyle(
                color: const Color(0xFFB41F1F),
                fontSize: 15,
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const Spacer(),
            _img(25, ''),
            if (!hasLeftIcon) const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }

  // Thẻ truy cập nhanh
  Widget _buildQuickCard({
    required String emoji,
    required String title,
    required String sub,
    required Color border,
    required Color bg,
    required Color titleColor,
    required Color subColor,
    bool isLast = false,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.only(right: isLast ? 0 : 10),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            border: Border.all(color: border, width: 1),
            borderRadius: BorderRadius.circular(14),
            color: bg,
          ),
          child: Column(
            children: [
              Text(
                emoji,
                style: const TextStyle(color: Color(0xFF000000), fontSize: 22),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(sub, style: TextStyle(color: subColor, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (errorMessage != null) {
      return Center(child: Text(errorMessage!));
    }
    if (dashboardSummary == null) {
      return const Center(child: Text("Không có dữ liệu"));
    }
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFFF0F4F8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(
                    18,
                  ).copyWith(top: 25, bottom: 25),
                  decoration: const BoxDecoration(
                    color: _white,
                    boxShadow: _cardShadow,
                  ),
                  child: Row(
                    children: [
                      _buildAvatar(),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    "Xin chào!",
                                    style: TextStyle(
                                      color: Color(0xFF5A7A8A),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                widget.fullName.isEmpty
                                    ? "Quản trị viên"
                                    : widget.fullName,
                                style: TextStyle(
                                  color: _titleColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // InkWell(
                      //   key: const ValueKey('admin-home-notifications'),
                      //   borderRadius: BorderRadius.circular(20),
                      //   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ())),
                      //   child: _img(38, 'assets/images/bell1.png', radius: 20),
                      // ),
                    ],
                  ),
                ),

                // Thẻ thống kê
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 16,
                    left: 16,
                    right: 16,
                  ),
                  child: Row(
                    children: [
                      _buildStatCard(
                        value: dashboardSummary!.totalSchools.toString(),
                        label: "Trường học",
                        margin: const EdgeInsets.only(right: 12),
                        onTap: () => Navigator.pushNamed(
                          context,
                          AdminRouteNames.schools,
                        ),
                        imgPath: 'assets/images/school.png',
                      ),
                      _buildStatCard(
                        value: dashboardSummary!.totalAccounts
                            .toString(), //dấu ! khẳng định chỗ này k null được
                        label: "Tài khoản",
                        onTap: () => Navigator.pushNamed(
                          context,
                          AdminRouteNames.accounts,
                        ),
                        imgPath: 'assets/images/account.png',
                      ),
                    ],
                  ),
                ),
                // Truy cập nhanh
                _buildSectionTitle("Truy cập nhanh"),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 14,
                    left: 16,
                    right: 16,
                  ),
                  child: Row(
                    children: [
                      _buildQuickCard(
                        emoji: "📝",
                        title: "Câu hỏi",
                        sub: dashboardSummary!.totalQuestions.toString(),
                        border: const Color(0xFFF5E878),
                        bg: const Color(0xFFFDF7D6),
                        titleColor: const Color(0xFF8B7000),
                        subColor: const Color(0xFFB89A00),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CauHoi01DanhSachMonHoc(),
                            ),
                          );
                        },
                      ),
                      _buildQuickCard(
                        emoji: "📄",
                        title: "Đề thi",
                        sub: dashboardSummary!.totalExams.toString(),
                        border: const Color(0xFFDBA8DB),
                        bg: const Color(0xFFF6E4F6),
                        titleColor: const Color(0xFF6B1A6B),
                        subColor: const Color(0xFF8B2E8B),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => De01DanhSachDeThi(),
                            ),
                          );
                        },
                      ),
                      _buildQuickCard(
                        emoji: "📚",
                        title: "Tài liệu",
                        sub: dashboardSummary!.totalMaterials.toString(),
                        border: const Color(0xFF8ED4DF),
                        bg: const Color(0xFFD9F0F4),
                        titleColor: const Color(0xFF0B5A6B),
                        subColor: const Color(0xFF0E7A8F),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TaiLieu01DanhSachMon(),
                            ),
                          );
                        },
                      ),
                      _buildQuickCard(
                        emoji: "🔔",
                        title: "Thông báo",
                        sub: "Hệ thống",
                        border: const Color(0xFF8ED48B),
                        bg: const Color(0xFFDFF0DC),
                        titleColor: const Color(0xFF0B4D0B),
                        subColor: const Color(0xFF1A7A1A),
                        isLast: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ThongBaoHT01DanhSachDaGui(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // Hoạt động gần đây
                _buildSectionTitle("Hoạt động gần đây", bottom: 8),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(
                    bottom: 10,
                    left: 16,
                    right: 16,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 21,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0x4D000000),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    color: _white,
                  ),
                  child: Row(
                    children: [
                      _img(29, 'assets/images/notice.png'),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Cần kiểm tra và xử lý",
                            style: TextStyle(
                              color: Color(0xFF144497),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: const AdminBottomNavigation(currentIndex: 0),
      ),
    );
  }
}
