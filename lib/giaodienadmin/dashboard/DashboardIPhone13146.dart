
import 'package:flutter/material.dart';

const _navy = Color(0xFF072C56);
const _blue = Color(0xFF144497);
const _cream = Color(0xFFF6F4F0);
const _white = Color(0xFFFFFFFF);
const _muted = Color(0xFF6B7280);
const _green = Color(0xFF0A8118);

class DashboardIPhone13146 extends StatefulWidget {
  const DashboardIPhone13146({super.key});

  @override
  State<DashboardIPhone13146> createState() =>
      _DashboardIPhone13146State();
}

class _DashboardIPhone13146State
    extends State<DashboardIPhone13146> {
  int _selectedFilter = 0;

  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Có 12 tài khoản chờ duyệt',
      'subtitle': 'Cần kiểm tra và xử lý',
      'time': '10:34',
      'icon': Icons.person_add_alt_1,
      'color': _blue,
      'unread': true,
    },
    {
      'title': 'Đề mẫu “Thi thử môn Toán”',
      'subtitle': 'đã được duyệt',
      'time': '09:15',
      'icon': Icons.assignment_turned_in_outlined,
      'color': _green,
      'unread': true,
    },
    {
      'title': 'Hệ thống bảo trì lúc 22:00',
      'subtitle': 'ngày 30/9',
      'time': '18:00',
      'icon': Icons.build_outlined,
      'color': _blue,
      'unread': false,
    },
    {
      'title': 'Xuất hiện câu hỏi trùng lặp',
      'subtitle': 'Cần kiểm tra',
      'time': 'Hôm qua',
      'icon': Icons.content_copy,
      'color': _blue,
      'unread': false,
    },
    {
      'title': 'THPT Nguyễn Du',
      'subtitle': 'Đã thêm 2 tài khoản mới',
      'time': '28/09',
      'icon': Icons.school_outlined,
      'color': _blue,
      'unread': false,
    },
  ];

  List<Map<String, dynamic>> get _visibleNotifications {
    if (_selectedFilter == 1) {
      return _notifications
          .where((item) => item['unread'] == true)
          .toList();
    }
    return _notifications;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Column(
                  children: [
                    _header(),
                    _filters(),
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          isWide ? 24 : 15,
                          8,
                          isWide ? 24 : 15,
                          28,
                        ),
                        itemCount: _visibleNotifications.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          return _notificationCard(
                            _visibleNotifications[index],
                            isWide,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
      child: const Row(
        children: [
          Icon(
            Icons.notifications_none,
            color: _navy,
            size: 34,
          ),
          SizedBox(width: 18),
          Text(
            'Thông báo',
            style: TextStyle(
              color: _navy,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _filters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
      child: Row(
        children: [
          Expanded(
            child: _filterButton('Tất cả', 0),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _filterButton('Chưa đọc', 1),
          ),
        ],
      ),
    );
  }

  Widget _filterButton(String label, int index) {
    final selected = _selectedFilter == index;

    return Material(
      color: selected ? const Color(0xFF0E4974) : _white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          setState(() => _selectedFilter = index);
        },
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected
                  ? Colors.transparent
                  : const Color(0x33000000),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? _white : _green,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _notificationCard(
    Map<String, dynamic> item,
    bool isWide,
  ) {
    return Material(
      color: _white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          // TODO: Mở chi tiết thông báo.
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 20 : 13,
            vertical: 20,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0x33000000),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                item['icon'] as IconData,
                color: item['color'] as Color,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] as String,
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item['subtitle'] as String,
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(child: Text(
                item['time'] as String,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),)
            ],
          ),
        ),
      ),
    );
  }
}
