
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';

import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe02TheoTruong.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe03TheoMon.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe04TaiKhoan.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe05NoiDung.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe06HeThong.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKeBaoCaoSanSang.dart';

import 'package:ungdungonthi/services/admin_statistics_service.dart';
import 'package:ungdungonthi/models/admin/admin_statistics_model.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);

class ThongKe01TongQuan extends StatefulWidget {
  const ThongKe01TongQuan({super.key});

  @override
  State<ThongKe01TongQuan> createState() =>
      ThongKe01TongQuanState();
}

class ThongKe01TongQuanState extends State<ThongKe01TongQuan> {
  AdminStatisticsModel? _statistics;

  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  // ==========================================
  // TẢI THỐNG KÊ TỪ API
  // ==========================================

  Future<void> _loadStatistics() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final data = await AdminStatisticsService.getOverview();

      final result = AdminStatisticsModel.fromJson(data);

      if (!mounted) return;

      setState(() {
        _statistics = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  // ==========================================
  // FORMAT SỐ
  // ==========================================

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  // ==========================================
  // ĐIỀU HƯỚNG
  // ==========================================

  void _openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // ==========================================
  // THẺ THỐNG KÊ
  // ==========================================

  Widget _statCard({
    required String value,
    required String label,
    required Color color,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: _navy,
              size: 23,
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF0E4974),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF4A5B6B),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // TAB ĐIỀU HƯỚNG
  // ==========================================

  Widget _tab(String title, Widget page, {bool selected = false}) {
    return Expanded(
      child: InkWell(
        onTap: () => _openPage(page),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: selected ? const Color(0xFF0D99FF) : Colors.white,
            border: selected
                ? null
                : Border.all(color: Colors.black26),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : _navy,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // THÔNG TIN TÀI KHOẢN
  // ==========================================

  Widget _accountSummary() {
    final s = _statistics!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Phân loại tài khoản',
            style: TextStyle(
              color: _navy,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),

          _accountRow(
            'Học sinh / Thí sinh tự do',
            s.totalStudents,
            const Color(0xFF0D99FF),
          ),
          _accountRow(
            'Giáo viên',
            s.totalTeachers,
            const Color(0xFF20A67A),
          ),
          _accountRow(
            'Trưởng bộ môn',
            s.totalHeadOfSubjects,
            const Color(0xFFDAA520),
          ),
          _accountRow(
            'Quản trị viên',
            s.totalAdmins,
            const Color(0xFF9B59B6),
          ),
        ],
      ),
    );
  }

  Widget _accountRow(String label, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF4A5B6B),
                fontSize: 13,
              ),
            ),
          ),
          Text(
            _formatNumber(value),
            style: const TextStyle(
              color: _navy,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // TRẠNG THÁI TÀI KHOẢN
  // ==========================================

  Widget _statusSummary() {
    final s = _statistics!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFDFF0DC),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trạng thái tài khoản',
            style: TextStyle(
              color: _navy,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.check_circle,
                color: Color(0xFF168763),
                size: 20,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Đang hoạt động',
                  style: TextStyle(fontSize: 13),
                ),
              ),
              Text(
                _formatNumber(s.activeAccounts),
                style: const TextStyle(
                  color: Color(0xFF168763),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.lock_outline,
                color: Color(0xFFC0392B),
                size: 20,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Đã khóa',
                  style: TextStyle(fontSize: 13),
                ),
              ),
              Text(
                _formatNumber(s.lockedAccounts),
                style: const TextStyle(
                  color: Color(0xFFC0392B),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // GIAO DIỆN CHÍNH
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadStatistics,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(
                    top: 30,
                    left: 15,
                    right: 15,
                    bottom: 30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tiêu đề
                      Row(
                        children: [
                          InkWell(
                            onTap: () => _openPage(
                              DashboardIPhone13145(),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.only(
                                right: 15,
                                left: 10,
                              ),
                              child: Icon(
                                Icons.arrow_back,
                                color: _navy,
                                size: 26,
                              ),
                            ),
                          ),
                          const Text(
                            'Thống kê hệ thống',
                            style: TextStyle(
                              color: _navy,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // Các tab
                      // Row(
                      //   children: [
                      //     _tab(
                      //       'Tổng quan',
                      //       const ThongKe01TongQuan(),
                      //       selected: true,
                      //     ),
                          
                      //   ],
                      // ),

                      

                      const SizedBox(height: 20),

                      // Tiêu đề thống kê
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Tổng quan hệ thống',
                            style: TextStyle(
                              color: _navy,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: _loadStatistics,
                            icon: const Icon(
                              Icons.refresh,
                              color: _blue,
                            ),
                            tooltip: 'Làm mới dữ liệu',
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Loading
                      if (_isLoading)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 60),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: _blue,
                            ),
                          ),
                        )

                      // Lỗi
                      else if (_errorMessage != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 40,
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Không thể tải thống kê',
                                style: TextStyle(
                                  color: _navy,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _errorMessage!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 15),
                              ElevatedButton.icon(
                                onPressed: _loadStatistics,
                                icon: const Icon(Icons.refresh),
                                label: const Text('Thử lại'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _blue,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        )

                      // Dữ liệu thật
                      else if (_statistics != null) ...[
                        Row(
                          children: [
                            _statCard(
                              value: _formatNumber(
                                _statistics!.totalSchools,
                              ),
                              label: 'Trường học',
                              color: const Color(0xFFD4E8D1),
                              icon: Icons.school_outlined,
                            ),
                            const SizedBox(width: 10),
                            _statCard(
                              value: _formatNumber(
                                _statistics!.totalAccounts,
                              ),
                              label: 'Tài khoản',
                              color: const Color(0xFFFDF7D6),
                              icon: Icons.people_outline,
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            _statCard(
                              value: _formatNumber(
                                _statistics!.totalAttempts,
                              ),
                              label: 'Lượt làm bài',
                              color: const Color(0xFFF6E4F6),
                              icon: Icons.assignment_outlined,
                            ),
                            const SizedBox(width: 10),
                            _statCard(
                              value: _formatNumber(
                                _statistics!.totalExams,
                              ),
                              label: 'Đề thi',
                              color: const Color(0xFFD9F0F4),
                              icon: Icons.description_outlined,
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        _accountSummary(),

                        const SizedBox(height: 10),

                        _statusSummary(),

                        const SizedBox(height: 20),

                        // Xuất báo cáo
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => _openPage(
                              ThongKeBaoCaoSanSang(),
                            ),
                            icon: const Icon(Icons.download),
                            label: const Text('Xuất báo cáo'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFD9F0F4),
                              foregroundColor: _navy,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                vertical: 13,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
           AdminBottomNavigation(currentIndex: 4),

          ],
        ),
      ),
    );
  }
}
