
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';

const Color _navy = Color(0xFF072C56);
const Color _blue = Color(0xFF144497);
const Color _grey = Color(0xFF4A5B6B);
const Color _muted = Color(0xFF7A8A96);
const Color _background = Color(0xFFF6F4F0);

class DanhMuc01TongQuan extends StatefulWidget {
  const DanhMuc01TongQuan({super.key});

  @override
  State<DanhMuc01TongQuan> createState() => DanhMuc01TongQuanState();
}

class DanhMuc01TongQuanState extends State<DanhMuc01TongQuan> {
  void _openCategory(String category) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Bạn đã chọn danh mục: $category'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AdminDashboardBack(
      child: Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(15, 4, 15, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildIntroduction(),
                    const SizedBox(height: 5),

                    _buildCategoryCard(
                      title: 'Môn học',
                      subtitle: '10 môn • 9 đang hoạt động, 1 tạm ẩn',
                      description:
                          'Danh sách môn học làm gốc phân loại câu hỏi và đề thi',
                      icon: Icons.menu_book_rounded,
                      background: const Color(0xFFF8EDED),
                      borderColor: const Color(0xFFE8B4B4),
                      iconColor: const Color(0xFFB45353),
                    ),

                    _buildCategoryCard(
                      title: 'Chuyên đề',
                      subtitle: '62 chuyên đề thuộc 10 môn',
                      description:
                          'Phân nhóm nội dung học tập — dùng khi gán nhãn câu hỏi và lọc đề',
                      icon: Icons.account_tree_rounded,
                      background: const Color(0xFFDFF0DC),
                      borderColor: const Color(0xFFA8D4A5),
                      iconColor: const Color(0xFF39834A),
                    ),

                    _buildCategoryCard(
                      title: 'Mức độ khó',
                      subtitle:
                          '4 mức: Nhận biết → Thông hiểu → Vận dụng → Vận dụng cao',
                      description:
                          'Thang đo độ khó chuẩn hóa — áp dụng khi soạn và duyệt câu hỏi',
                      icon: Icons.stacked_bar_chart_rounded,
                      background: const Color(0xFFFDF7D6),
                      borderColor: const Color(0xFFE0D87A),
                      iconColor: const Color(0xFF9B861C),
                    ),

                    _buildCategoryCard(
                      title: 'Loại câu hỏi & Cấu trúc đề',
                      subtitle:
                          'Nhiều lựa chọn, đúng/sai, trả lời ngắn, tự luận',
                      description:
                          'Định nghĩa loại câu và mẫu cấu trúc đề thi dùng chung toàn hệ thống',
                      icon: Icons.quiz_rounded,
                      background: const Color(0xFFF6E4F6),
                      borderColor: const Color(0xFFD4A8D4),
                      iconColor: const Color(0xFF945A94),
                    ),

                    _buildCategoryCard(
                      title: 'Năm học & Kỳ thi',
                      subtitle: 'Năm học 2026 – 2027 đang hoạt động',
                      description:
                          'Quản lý mốc thời gian học kỳ và các kỳ thi quan trọng trong năm',
                      icon: Icons.calendar_month_rounded,
                      background: const Color(0xFFEEF1F7),
                      borderColor: const Color(0xFFB0BAD4),
                      iconColor: const Color(0xFF53668E),
                    ),

                    const SizedBox(height: 3),
                    _buildFooterNote(),
                  ],
                ),
              ),
            ),
            AdminBottomNavigation(currentIndex: 3),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 17),
      color: _background,
      child: Row(
        children: [
          IconButton(
            onPressed: () => returnToAdminDashboard(context),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: _navy,
              size: 21,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 35,
              minHeight: 35,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Danh mục hệ thống',
              style: TextStyle(
                color: _navy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntroduction() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFA8D4EE)),
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFFE8F4FD),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cấu hình dùng chung toàn hệ thống',
            style: TextStyle(
              color: _navy,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Quản trị viên thiết lập các danh mục nền tảng — môn học, chuyên đề, mức độ, loại câu hỏi, cấu trúc đề — áp dụng cho tất cả trường và người dùng. Thay đổi ở đây ảnh hưởng toàn bộ hệ thống.',
            style: TextStyle(
              color: _grey,
              fontSize: 12,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required String subtitle,
    required String description,
    required IconData icon,
    required Color background,
    required Color borderColor,
    required Color iconColor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: () => _openCategory(title),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 39,
                  height: 39,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: _navy,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: _grey,
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: const TextStyle(
                          color: _muted,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),
                
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooterNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'Danh mục dùng chung cho toàn hệ thống. Hãy kiểm tra nội dung liên quan trước khi lưu thay đổi.',
        style: TextStyle(
          color: _muted,
          fontSize: 11,
          height: 1.4,
        ),
      ),
    );
  }
}
