import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/DuLieuLoTrinh.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/ThiepLapMucTieu.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class LoTrinhHocTap extends StatefulWidget {
  const LoTrinhHocTap({super.key});

  @override
  State<LoTrinhHocTap> createState() => _LoTrinhHocTapState();
}

class _LoTrinhHocTapState extends State<LoTrinhHocTap> {
  static const Color blue = Color(0xFF3159C9);
  static const Color background = Color(0xFFEEF1F7);

  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadGoals();
  }

  Future<void> _loadGoals() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      await DuLieuLoTrinh.load();
      if (!mounted) return;
      setState(() => _isLoading = false);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = error;
      });
    }
  }

  Future<void> _openForm([MucTieuOnTap? goal]) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => ThiepLapMucTieu(goal: goal)),
    );
  }

  Future<void> _deleteGoal(MucTieuOnTap goal) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Xóa mục tiêu?'),
        content: Text('Bạn có chắc muốn xóa "${goal.tenMucTieu}" không?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await DuLieuLoTrinh.xoa(goal.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không xóa được mục tiêu: $error')),
      );
    }
  }

  String _countdownLabel(MucTieuOnTap goal) {
    if (goal.soNgayConLai > 0) return 'D-${goal.soNgayConLai}';
    if (goal.soNgayConLai == 0) return 'Hôm nay';
    return 'Đã qua ${-goal.soNgayConLai} ngày';
  }

  Widget _goalCard(MucTieuOnTap goal) {
    final isPast = goal.soNgayConLai < 0;
    final color = isPast ? Colors.grey : blue;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: StudentTheme.surface(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: StudentTheme.border(context, light: const Color(0xFFE2E7F0)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  goal.tenMucTieu,
                  style: TextStyle(
                    color: StudentTheme.textColor(const Color(0xFF202124)),
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _countdownLabel(goal),
                  style: TextStyle(color: color, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Ngày mục tiêu: ${goal.ngayThiText}',
            style: TextStyle(
              color: StudentTheme.mutedTextColor(const Color(0xFF70758A)),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () => _openForm(goal),
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Sửa'),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () => _deleteGoal(goal),
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                icon: const Icon(Icons.delete_outline, size: 18),
                label: const Text('Xóa'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.flag_outlined,
              size: 58,
              color: blue.withValues(alpha: .7),
            ),
            const SizedBox(height: 14),
            const Text(
              'Bạn chưa có mục tiêu ôn tập',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Thêm mục tiêu và ngày cần hoàn thành để theo dõi thời gian còn lại.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _openForm,
              icon: const Icon(Icons.add),
              label: const Text('Tạo mục tiêu'),
              style: FilledButton.styleFrom(backgroundColor: blue),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Không tải được mục tiêu ôn tập.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _loadError.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: _loadGoals, child: const Text('Thử lại')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Lộ trình ôn tập',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Thêm mục tiêu',
            onPressed: _isLoading || _loadError != null ? null : _openForm,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _errorState()
          : ValueListenableBuilder<List<MucTieuOnTap>>(
              valueListenable: DuLieuLoTrinh.mucTieu,
              builder: (context, goals, _) {
                if (goals.isEmpty) return _emptyState();

                return ListView(
                  padding: const EdgeInsets.all(18),
                  children: [
                    Text(
                      '${goals.length} mục tiêu ôn tập',
                      style: TextStyle(
                        color: StudentTheme.textColor(const Color(0xFF202124)),
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (final goal in goals) _goalCard(goal),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _openForm,
                      icon: const Icon(Icons.add),
                      label: const Text('Thêm mục tiêu'),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
