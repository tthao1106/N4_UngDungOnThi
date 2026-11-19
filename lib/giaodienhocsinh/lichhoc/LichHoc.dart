import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

import 'StudentCalendar.dart';
import 'ChiTietLichHoc.dart';
import 'ThemLichHoc.dart';
import 'LichHocData.dart';
import 'GoogleCalendarIntegration.dart';

class LichHoc extends StatefulWidget {
  const LichHoc({super.key});

  @override
  State<LichHoc> createState() => LichHocState();
}

class LichHocState extends State<LichHoc> {
  DateTime selectedDate = DateTime.now();
  late Future<void> _scheduleLoad;

  static const Color blue = Color(0xFF4587E0);
  static const Color pink = Color(0xFFFC8888);

  @override
  void initState() {
    super.initState();
    _scheduleLoad = LichHocData.load();
  }

  void _retryLoad() {
    setState(() => _scheduleLoad = LichHocData.load());
  }

  // MỞ CHI TIẾT LỊCH HỌC
  Future<void> _openDetails(DateTime date) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChiTietLichHoc(selectedDate: date),
      ),
    );
  }

  // MỞ TRANG THÊM LỊCH HỌC
  Future<void> _openAdd() async {
    final result = await Navigator.push<Object?>(
      context,
      MaterialPageRoute(
        builder: (context) => ThemLichHoc(initialDate: selectedDate),
      ),
    );
    if (result is HocSchedule && mounted) {
      await openGoogleCalendar(context, result);
    }
  }

  // ICON TƯƠNG ỨNG VỚI MÔN HỌC
  IconData _subjectIcon(String subject) {
    switch (subject) {
      case 'Toán':
        return Icons.calculate_outlined;
      case 'Vật lý':
        return Icons.science_outlined;
      case 'Hóa học':
        return Icons.biotech_outlined;
      case 'Tiếng Anh':
        return Icons.translate;
      case 'Ngữ văn':
        return Icons.menu_book_outlined;
      default:
        return Icons.school_outlined;
    }
  }

  // THẺ HIỂN THỊ TỪNG LỊCH HỌC
  Widget _scheduleCard(HocSchedule item) {
    return InkWell(
      onTap: () => _openDetails(item.date),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: StudentTheme.tint(context, const Color(0xFFF1F7F8)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE0E0),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(_subjectIcon(item.subject), color: pink, size: 26),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      decoration: item.completed
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '${item.subject} • '
                    '${LichHocData.relativeDate(item.date)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF5B6472),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '${LichHocData.timeText(item.startTime)} - '
                    '${LichHocData.timeText(item.endTime)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF5B6472),
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              item.completed ? Icons.check_circle : Icons.chevron_right,
              color: item.completed ? Colors.green : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  // MỘT NÚT TRONG THANH ĐIỀU HƯỚNG
  Widget _navigationItem(
    IconData icon,
    String label,
    StudentSection section, {
    bool selected = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          navigateToStudentSection(
            context,
            section,
            currentSection: StudentSection.schedule,
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 32,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFFFFE0E0)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: selected ? pink : const Color(0xFF49454F),
                  size: 24,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: selected ? pink : const Color(0xFF49454F),
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // THANH ĐIỀU HƯỚNG ĐẦY ĐỦ 5 MỤC
  Widget _buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E7F0), width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // 1. TRANG CHỦ
            _navigationItem(
              Icons.home_outlined,
              'Trang chủ',
              StudentSection.home,
            ),

            // 2. ĐỀ THI
            _navigationItem(
              Icons.assignment_outlined,
              'Đề thi',
              StudentSection.exams,
            ),

            // 3. LỊCH HỌC
            _navigationItem(
              Icons.calendar_month_outlined,
              'Lịch học',
              StudentSection.schedule,
              selected: true,
            ),

            // 4. TÀI LIỆU
            _navigationItem(
              Icons.menu_book_outlined,
              'Tài liệu',
              StudentSection.documents,
            ),

            // 5. CÁ NHÂN
            _navigationItem(
              Icons.person_outline,
              'Cá nhân',
              StudentSection.profile,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: Colors.white),

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<void>(
                future: _scheduleLoad,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Không tải được dữ liệu lịch học.'),
                            const SizedBox(height: 8),
                            Text(
                              '${snapshot.error}',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _retryLoad,
                              child: const Text('Thử lại'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView(
                    children: [
                      // HEADER
                      Container(
                        padding: const EdgeInsets.fromLTRB(12, 18, 12, 20),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.white, Color(0xB0F3EBEB)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.maybePop(context);
                              },
                              icon: const Icon(
                                Icons.arrow_back,
                                color: Color(0xFF16202E),
                              ),
                            ),

                            const Expanded(
                              child: Text(
                                'Lịch học',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF16202E),
                                ),
                              ),
                            ),

                            ElevatedButton.icon(
                              onPressed: _openAdd,
                              icon: const Icon(Icons.add, size: 19),
                              label: const Text('Thêm lịch học'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: pink,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // LỊCH THÁNG
                      StudentMonthCalendar(
                        selectedDate: selectedDate,
                        onDateSelected: (date) {
                          setState(() {
                            selectedDate = date;
                          });

                          _openDetails(date);
                        },
                      ),

                      const SizedBox(height: 20),

                      // DANH SÁCH LỊCH HỌC SẮP TỚI
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE2E7F0)),
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                        ),
                        child: ValueListenableBuilder<List<HocSchedule>>(
                          valueListenable: LichHocData.schedules,
                          builder: (context, schedules, child) {
                            final upcoming = LichHocData.upcoming();

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Lịch học sắp tới',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 16),

                                if (upcoming.isEmpty)
                                  const Padding(
                                    padding: EdgeInsets.all(20),
                                    child: Center(
                                      child: Text(
                                        'Chưa có lịch học sắp tới.\n'
                                        'Nhấn "Thêm lịch học" '
                                        'để tạo lịch mới.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ),
                                  )
                                else
                                  ...upcoming.take(10).map(_scheduleCard),
                              ],
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // THANH ĐIỀU HƯỚNG 5 NÚT
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }
}
