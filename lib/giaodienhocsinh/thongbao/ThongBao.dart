import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'ThongBaoData.dart';
import 'CaiDatThongBao.dart';
import 'ChiTietThongBao.dart';

class ThongBao extends StatefulWidget {
  const ThongBao({super.key});

  @override
  ThongBaoState createState() => ThongBaoState();
}

class ThongBaoState extends State<ThongBao> {
  int _filter = 0;

  @override
  void initState() {
    super.initState();
    unawaited(TBStore.refresh());
  }

  Future<void> _open(TBItem item) async {
    try {
      await TBStore.markRead(item);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Không thể cập nhật trạng thái đã đọc: $error'),
          ),
        );
      }
    }

    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChiTietThongBao(item: item)),
    );
  }

  Future<void> _markAllRead() async {
    try {
      await TBStore.markAllRead();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Không thể đánh dấu đã đọc: $error')),
        );
      }
    }
  }

  Future<void> _delete(TBItem item) async {
    try {
      await TBStore.delete(item);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Không thể xóa thông báo: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: TBColors.bg),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Thông báo',
          style: TextStyle(fontWeight: FontWeight.w800, color: TBColors.ink),
        ),
        actions: [
          IconButton(
            tooltip: 'Cài đặt thông báo',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CaiDatThongBao()),
            ),
            icon: const Icon(Icons.tune_rounded, color: TBColors.teal),
          ),
        ],
      ),
      body: ValueListenableBuilder<int>(
        valueListenable: TBStore.revision,
        builder: (context, _, _) {
          if (TBStore.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (TBStore.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Không tải được thông báo: ${TBStore.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => unawaited(TBStore.refresh()),
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            );
          }

          final all = TBStore.items.where(TBStore.visible).toList();

          final shown = all.where((item) {
            return _filter == 0 ||
                (_filter == 1 && !item.read) ||
                (_filter == 2 && item.important);
          }).toList();

          final unread = all.where((item) => !item.read).length;

          return Column(
            children: [
              Container(
                margin: const EdgeInsets.fromLTRB(18, 10, 18, 18),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [TBColors.mint, TBColors.blue],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.notifications_active_rounded,
                      color: TBColors.teal,
                      size: 34,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$unread thông báo chưa đọc',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: TBColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Cập nhật hoạt động học tập của bạn',
                            style: TextStyle(color: TBColors.ink, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    _chip('Tất cả', 0, all.length),
                    const SizedBox(width: 7),
                    _chip('Chưa đọc', 1, unread),
                    const SizedBox(width: 7),
                    _chip(
                      'Quan trọng',
                      2,
                      all.where((e) => e.important).length,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 12, 4),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Danh sách thông báo',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: TBColors.ink,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: unread == 0 ? null : _markAllRead,
                      child: const Text('Đọc tất cả'),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: shown.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.notifications_off_outlined,
                              size: 55,
                              color: TBColors.muted,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Không có thông báo nào',
                              style: TextStyle(color: TBColors.muted),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(18, 4, 18, 26),
                        itemCount: shown.length,
                        itemBuilder: (context, index) {
                          final item = shown[index];

                          return Dismissible(
                            key: ValueKey(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.only(right: 25),
                              alignment: Alignment.centerRight,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFDDE0),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                Icons.delete_outline_rounded,
                                color: Colors.redAccent,
                              ),
                            ),
                            onDismissed: (_) => _delete(item),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: item.read
                                    ? Colors.white
                                    : const Color(0xFFF0F8FF),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFE9EEF4),
                                ),
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () => _open(item),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 49,
                                        height: 49,
                                        decoration: BoxDecoration(
                                          color: tbTint(item.type),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Icon(
                                          tbIcon(item.type),
                                          color: TBColors.ink,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    item.title,
                                                    style: const TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: TBColors.ink,
                                                    ),
                                                  ),
                                                ),
                                                if (item.important)
                                                  const Icon(
                                                    Icons.star_rounded,
                                                    color: Color(0xFFD9A94C),
                                                    size: 18,
                                                  ),
                                              ],
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              item.message,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: TBColors.muted,
                                                fontSize: 13,
                                                height: 1.4,
                                              ),
                                            ),
                                            const SizedBox(height: 9),
                                            Text(
                                              '${item.time} • ${item.date}',
                                              style: const TextStyle(
                                                color: TBColors.muted,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (!item.read)
                                        Container(
                                          margin: const EdgeInsets.only(
                                            left: 7,
                                            top: 4,
                                          ),
                                          width: 9,
                                          height: 9,
                                          decoration: const BoxDecoration(
                                            color: TBColors.teal,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _chip(String label, int value, int count) {
    final selected = _filter == value;

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _filter = value),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 3),
          decoration: BoxDecoration(
            color: selected ? TBColors.teal : Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected ? TBColors.teal : const Color(0xFFE9EEF4),
            ),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '$label ($count)',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: selected ? Colors.white : TBColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
