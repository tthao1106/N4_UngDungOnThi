
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'package:ungdungonthi/giaodienhocsinh/lichhoc/LichHoc.dart';
import 'ThongBaoData.dart';

class ChiTietThongBao extends StatefulWidget {
  final TBItem? item;

  const ChiTietThongBao({
    super.key,
    this.item,
  });

  @override
  ChiTietThongBaoState createState() =>
      ChiTietThongBaoState();
}

class ChiTietThongBaoState
    extends State<ChiTietThongBao> {
  TBItem get item =>
      widget.item ??
      TBStore.items.firstWhere(
        (e) => e.id == 1,
        orElse: () => TBItem(
          id: -1,
          type: 'Nhắc lịch học',
          title: 'Nhắc lịch học',
          message: 'Bạn có lịch học Toán sau 30 phút.',
          time: '10:00',
          date: '24/10/2026',
          subject: 'Toán',
          detail: 'Thời gian: 10:30 - 12:00\n'
              'Nội dung: Ôn tập đạo hàm và làm bài tập.',
        ),
      );

  @override
  void initState() {
    super.initState();

    if (widget.item != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          TBStore.markRead(widget.item!);
        }
      });
    }
  }

  void _openSchedule() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LichHoc(),
      ),
    );
  }

  Future<void> _delete() async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Xóa thông báo?'),
        content: const Text(
          'Thông báo này sẽ bị xóa khỏi danh sách.',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, false),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, true),
            child: const Text(
              'Xóa',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (yes == true && mounted) {
      TBStore.delete(item);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = item;

    return Scaffold(backgroundColor: StudentTheme.background(context, light: TBColors.bg),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Chi tiết thông báo',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: TBColors.ink,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _delete,
            tooltip: 'Xóa thông báo',
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: TBColors.muted,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          20, 16, 20, 30,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFFE9EEF4),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 86,
                  height: 86,
                  decoration: BoxDecoration(
                    color: tbTint(data.type),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Icon(
                    tbIcon(data.type),
                    size: 45,
                    color: TBColors.ink,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                    color: TBColors.ink,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  '${data.time} • ${data.date}',
                  style: const TextStyle(
                    color: TBColors.muted,
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: tbTint(data.type),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Text(
                    data.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: TBColors.ink,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Thông tin chi tiết',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: TBColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(21),
              border: Border.all(
                color: const Color(0xFFE9EEF4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _info(
                  Icons.category_outlined,
                  'Loại thông báo',
                  data.type,
                ),
                if (data.subject.isNotEmpty) ...[
                  const Divider(height: 28),
                  _info(
                    Icons.menu_book_rounded,
                    'Môn học',
                    data.subject,
                  ),
                ],
                if (data.detail.isNotEmpty) ...[
                  const Divider(height: 28),
                  _info(
                    Icons.info_outline_rounded,
                    'Nội dung',
                    data.detail,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 25),

          if (data.type == 'Nhắc lịch học')
            SizedBox(
              height: 55,
              child: FilledButton.icon(
                onPressed: _openSchedule,
                style: FilledButton.styleFrom(
                  backgroundColor: TBColors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                ),
                icon: const Icon(
                  Icons.calendar_month_rounded,
                ),
                label: const Text(
                  'Xem lịch học',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

          const SizedBox(height: 12),

          SizedBox(
            height: 53,
            child: OutlinedButton.icon(
              onPressed: data.read
                  ? null
                  : () {
                      TBStore.markRead(data);
                      setState(() {});
                    },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),
              ),
              icon: Icon(
                data.read
                    ? Icons.check_circle_rounded
                    : Icons.done_all_rounded,
              ),
              label: Text(
                data.read
                    ? 'Đã đọc'
                    : 'Đánh dấu đã đọc',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: TBColors.teal,
          size: 25,
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: TBColors.muted,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  color: TBColors.ink,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
