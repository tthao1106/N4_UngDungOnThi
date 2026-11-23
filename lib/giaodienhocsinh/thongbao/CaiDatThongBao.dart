
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'ThongBaoData.dart';

class CaiDatThongBao extends StatefulWidget {
  const CaiDatThongBao({super.key});

  @override
  CaiDatThongBaoState createState() =>
      CaiDatThongBaoState();
}

class CaiDatThongBaoState
    extends State<CaiDatThongBao> {
  final Map<String, String> descriptions = const {
    'Nhắc lịch học': 'Nhắc nhở khi sắp đến giờ học',
    'Bài tập mới': 'Cập nhật bài tập được giao',
    'Kết quả làm bài': 'Thông báo điểm số và kết quả',
    'Nhắc ôn tập': 'Nhắc xem lại các câu trả lời sai',
    'Tài liệu mới': 'Cập nhật tài liệu ôn tập mới',
    'Tập trung học':
        'Nhắc nhở duy trì thói quen tập trung',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: TBColors.bg),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Cài đặt thông báo',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: TBColors.ink,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          20, 14, 20, 30,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  TBColors.blue,
                  TBColors.lavender,
                ],
              ),
              borderRadius: BorderRadius.circular(23),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.notifications_active_outlined,
                  size: 37,
                  color: TBColors.teal,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quản lý thông báo',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: TBColors.ink,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Chọn những loại thông báo '
                        'bạn muốn xem trong ứng dụng.',
                        style: TextStyle(
                          color: TBColors.ink,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Bật / tắt thông báo',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: TBColors.ink,
            ),
          ),
          const SizedBox(height: 12),

          _tile(
            title: 'Cho phép thông báo',
            description:
                'Hiển thị các thông báo trong ứng dụng',
            icon: Icons.notifications_rounded,
            tint: TBColors.mint,
            value: TBStore.enabled,
            onChanged: (value) {
              setState(() {
                TBStore.enabled = value;
              });
              TBStore.notify();
            },
          ),

          const SizedBox(height: 24),
          const Text(
            'Loại thông báo',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: TBColors.ink,
            ),
          ),
          const SizedBox(height: 12),

          ...TBStore.categories.keys.map(
            (type) => Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: _tile(
                title: type,
                description: descriptions[type] ?? '',
                icon: tbIcon(type),
                tint: tbTint(type),
                value: TBStore.categories[type] ?? true,
                onChanged: TBStore.enabled
                    ? (value) {
                        setState(() {
                          TBStore.categories[type] = value;
                        });
                        TBStore.notify();
                      }
                    : null,
              ),
            ),
          ),

          const SizedBox(height: 14),
          const Text(
            'Các lựa chọn này áp dụng cho danh sách '
            'thông báo trong ứng dụng. Để nhận thông '
            'báo đẩy khi ứng dụng đóng, cần tích hợp '
            'dịch vụ thông báo và quyền của thiết bị.',
            style: TextStyle(
              color: TBColors.muted,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile({
    required String title,
    required String description,
    required IconData icon,
    required Color tint,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        13, 13, 8, 13,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFE9EEF4),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: TBColors.ink,
              size: 23,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: TBColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: TBColors.muted,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            activeTrackColor: TBColors.mint,
            activeColor: TBColors.teal,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
