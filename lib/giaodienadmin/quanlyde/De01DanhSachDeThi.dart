import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De02BoLocDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De04TaoDeBuoc1ThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan01HoSo.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);

class _Exam {
  final String subject;
  final String type;
  final String status;
  final String title;
  final String info;
  final String date;
  final Color subjectBackground;
  final Color subjectForeground;

  const _Exam({
    required this.subject,
    required this.type,
    required this.status,
    required this.title,
    required this.info,
    required this.date,
    required this.subjectBackground,
    required this.subjectForeground,
  });
}

const _exams = [
  _Exam(
    subject: 'Toán',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Toán (Đề 01)',
    info: '22 câu · 90 phút · 10,0 điểm',
    date: '05/10/2026',
    subjectBackground: Color(0xFFF8D7D3),
    subjectForeground: Color(0xFFB42318),
  ),
  _Exam(
    subject: 'Ngữ văn',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Ngữ văn (Đề 01)',
    info: '2 phần · 120 phút · 10,0 điểm',
    date: '03/10/2026',
    subjectBackground: Color(0xFFD4E8D1),
    subjectForeground: _green,
  ),
  _Exam(
    subject: 'Vật lí',
    type: 'Đề ôn',
    status: 'Bản nháp',
    title: 'Đề ôn Vật lí – Dao động cơ',
    info: 'Đã chọn 19/28 câu · 50 phút',
    date: '02/10/2026',
    subjectBackground: Color(0xFFF1DDF2),
    subjectForeground: Color(0xFF86198F),
  ),
  _Exam(
    subject: 'Tiếng Anh',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Tiếng Anh (Đề 02)',
    info: '40 câu · 50 phút · 10,0 điểm',
    date: '28/09/2026',
    subjectBackground: Color(0xFFFDE8CF),
    subjectForeground: Color(0xFFB45309),
  ),
];

const _filters = ['Tất cả', 'Đề thi', 'Đề ôn', 'Bản nháp'];

class De01DanhSachDeThi extends StatefulWidget {
  const De01DanhSachDeThi({super.key});

  @override
  State<De01DanhSachDeThi> createState() => _De01DanhSachDeThiState();
}

class _De01DanhSachDeThiState extends State<De01DanhSachDeThi> {
  final _searchController = TextEditingController();
  String _query = '';
  String _selectedFilter = 'Tất cả';

  List<_Exam> get _visibleExams {
    final query = _query.trim().toLowerCase();
    return _exams.where((exam) {
      final matchesFilter =
          _selectedFilter == 'Tất cả' ||
          exam.type == _selectedFilter ||
          exam.status == _selectedFilter;
      final matchesQuery =
          query.isEmpty ||
          exam.title.toLowerCase().contains(query) ||
          exam.subject.toLowerCase().contains(query);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final exams = _visibleExams;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _navy,
        elevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          key: const ValueKey('admin-exam-back'),
          tooltip: 'Quay lại',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>const DashboardIPhone13145())),
        ),
        title: const Text(
          'Quản lý đề thi',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Bộ lọc nâng cao',
            icon: const Icon(Icons.tune),
            onPressed: () => _openPage(const De02BoLocDeThi()),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '42 đề · 7 môn học',
                  style: TextStyle(
                    color: _blue,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Tìm theo tên đề hoặc môn học',
                    prefixIcon: const Icon(Icons.search, color: _grey),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Xóa tìm kiếm',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final selected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => _selectedFilter = filter),
                          showCheckmark: false,
                          selectedColor: _blue,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: selected ? _blue : const Color(0xFFD5DCE5),
                          ),
                          labelStyle: TextStyle(
                            color: selected ? Colors.white : _navy,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: exams.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 2, 20, 20),
                    itemCount: exams.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        _ExamCard(exam: exams[index]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openPage(const De04TaoDeBuoc1ThongTin()),
        backgroundColor: _blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tạo đề'),
      ),
      
        
      
    );
  }

  Widget _buildEmptyState() => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off, size: 42, color: _grey),
          const SizedBox(height: 12),
          Text(
            _query.isEmpty
                ? 'Không có đề thi phù hợp'
                : 'Không tìm thấy đề thi',
            style: const TextStyle(
              color: _navy,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          if (_query.isNotEmpty) ...[
            const SizedBox(height: 4),
            const Text(
              'Thử tên đề hoặc môn học khác.',
              style: TextStyle(color: _grey),
            ),
          ],
        ],
      ),
    ),
  );
}

class _ExamCard extends StatelessWidget {
  const _ExamCard({required this.exam});

  final _Exam exam;

  @override
  Widget build(BuildContext context) {
    final isDraft = exam.status == 'Bản nháp';

    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE9E7E2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Tag(
                  label: exam.subject,
                  background: exam.subjectBackground,
                  foreground: exam.subjectForeground,
                ),
                const SizedBox(width: 7),
                _Tag(
                  label: exam.type,
                  background: const Color(0xFFEAF0FA),
                  foreground: _blue,
                ),
                const Spacer(),
                Icon(Icons.circle, size: 8, color: isDraft ? _grey : _green),
                const SizedBox(width: 5),
                Text(
                  exam.status,
                  style: TextStyle(
                    color: isDraft ? _grey : _green,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 11),
            Text(
              exam.title,
              style: const TextStyle(
                color: _navy,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            Text(exam.info, style: const TextStyle(color: _navy, fontSize: 12)),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.schedule, size: 14, color: _grey),
                const SizedBox(width: 5),
                Text(
                  'Cập nhật ${exam.date}',
                  style: const TextStyle(color: _grey, fontSize: 11),
                ),
                const Spacer(),
                Icon(
                  Icons.more_horiz,
                  size: 20,
                  color: Colors.blueGrey.shade600,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
