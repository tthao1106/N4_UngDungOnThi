import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT03ChonTruongNhan.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_draft.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/thongbao_widgets.dart';

class ThongBaoHT02SoanThongBao extends StatefulWidget {
  const ThongBaoHT02SoanThongBao({super.key});
  @override
  ThongBaoHT02SoanThongBaoState createState() =>
      ThongBaoHT02SoanThongBaoState();
}

class ThongBaoHT02SoanThongBaoState extends State<ThongBaoHT02SoanThongBao> {
  static const _roles = <String, String>{
    'STUDENT': 'Học sinh',
    'TEACHER': 'Giáo viên',
    'HEAD_OF_SUBJECT': 'Trưởng bộ môn',
    'ADMIN': 'Quản trị viên',
  };

  final _titleCtl = TextEditingController(text: ThongBaoDraft.title);
  final _contentCtl = TextEditingController(text: ThongBaoDraft.content);
  bool _savingDraft = false;

  @override
  void dispose() {
    _titleCtl.dispose();
    _contentCtl.dispose();
    super.dispose();
  }

  // Nhãn + nội dung của một ô trong form
  Widget _field(String label, Widget child) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              label,
              style: const TextStyle(color: kNavy, fontSize: 13),
            ),
          ),
          child,
        ],
      ),
    );
  }

  // Khung viền đen bo tròn
  Widget _box({required Widget child, EdgeInsetsGeometry? padding}) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: child,
    );
  }

  Widget _select(String value) {
    return _box(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: const TextStyle(color: Colors.black, fontSize: 14),
          ),
          const Text(
            '▾',
            style: TextStyle(color: Color(0xFF757575), fontSize: 14),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime value) {
    String twoDigits(int number) => number.toString().padLeft(2, '0');
    return '${twoDigits(value.day)}/${twoDigits(value.month)}/${value.year} '
        '${twoDigits(value.hour)}:${twoDigits(value.minute)}';
  }

  Future<void> _selectSendTime() async {
    final now = DateTime.now();
    final current = ThongBaoDraft.scheduledAt;
    final selectedMode = await showModalBottomSheet<bool>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.send),
              title: const Text('Gửi ngay'),
              onTap: () => Navigator.pop(context, false),
            ),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Chọn ngày và giờ gửi'),
              onTap: () => Navigator.pop(context, true),
            ),
          ],
        ),
      ),
    );
    if (!mounted || selectedMode == null) return;
    if (!selectedMode) {
      setState(() => ThongBaoDraft.scheduledAt = null);
      return;
    }

    final initial = current != null && current.isAfter(now)
        ? current
        : now.add(const Duration(hours: 1));
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 5),
    );
    if (!mounted || date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (!mounted || time == null) return;

    final scheduledAt = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (!scheduledAt.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thời gian gửi phải ở trong tương lai.')),
      );
      return;
    }
    setState(() => ThongBaoDraft.scheduledAt = scheduledAt);
  }

  void _toggleRole(String? roleName) {
    setState(() {
      if (roleName == null) {
        ThongBaoDraft.recipientRoleNames = null;
        return;
      }

      final selected = ThongBaoDraft.recipientRoleNames;
      if (selected == null || selected.isEmpty) {
        ThongBaoDraft.recipientRoleNames = [roleName];
      } else {
        final next = List<String>.from(selected);
        if (next.contains(roleName)) {
          next.remove(roleName);
        } else {
          next.add(roleName);
        }
        ThongBaoDraft.recipientRoleNames =
            next.isEmpty || next.length == _roles.length ? null : next;
      }
    });
  }

  void _openSchoolSelection() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ThongBaoHT03ChonTruongNhan(),
      ),
    ).then((_) => setState(() {})); // cập nhật lại tên trường đã chọn
  }

  void _review() {
    if (ThongBaoDraft.title.trim().isEmpty ||
        ThongBaoDraft.content.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tiêu đề và nội dung')),
      );
      return;
    }
    _openSchoolSelection();
  }

  Future<void> _saveDraft() async {
    if (ThongBaoDraft.title.trim().isEmpty ||
        ThongBaoDraft.content.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tiêu đề và nội dung')),
      );
      return;
    }

    setState(() => _savingDraft = true);
    try {
      final body = {
        'title': ThongBaoDraft.title.trim(),
        'content': ThongBaoDraft.content.trim(),
        'notificationType': 'OTHER',
        'schoolIds': ThongBaoDraft.schoolIds,
        'roleNames': ThongBaoDraft.recipientRoleNames,
        'isDraft': true,
      };
      final editingId = ThongBaoDraft.editingId;
      if (editingId == null) {
        await ApiService.post('/api/Admin/notifications/drafts', body);
      } else {
        await ApiService.put(
          '/api/Admin/notifications/${Uri.encodeComponent(editingId)}',
          body,
        );
      }

      if (!mounted) return;
      ThongBaoDraft.resetForm();
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Không thể lưu nháp: $error')));
    } finally {
      if (mounted) setState(() => _savingDraft = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ThongBaoPage(
      title: ThongBaoDraft.editingId == null
          ? 'Soạn thông báo'
          : 'Chỉnh sửa thông báo',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _field(
              'Tiêu đề',
              _box(
                child: TextField(
                  controller: _titleCtl,
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  onChanged: (v) => ThongBaoDraft.title = v,
                  decoration: const InputDecoration(
                    hintText: 'Nhập tiêu đề thông báo',
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 13,
                    ),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ),
            _field(
              'Nội dung',
              _box(
                padding: const EdgeInsets.only(top: 12, left: 15),
                child: TextField(
                  controller: _contentCtl,
                  minLines: 4,
                  maxLines: 8,
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  onChanged: (v) => ThongBaoDraft.content = v,
                  decoration: const InputDecoration(
                    hintText: 'Nhập nội dung gửi tới người dùng...',
                    isDense: true,
                    contentPadding: EdgeInsets.only(right: 15, bottom: 12),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ),
            _field(
              'Đối tượng nhận',
              Wrap(
                runSpacing: 6,
                children: [
                  ThongBaoChip(
                    label: 'Tất cả',
                    selected: ThongBaoDraft.recipientRoleNames == null,
                    onTap: () => _toggleRole(null),
                  ),
                  ..._roles.entries.map(
                    (role) => ThongBaoChip(
                      label: role.value,
                      selected:
                          ThongBaoDraft.recipientRoleNames?.contains(
                            role.key,
                          ) ??
                          false,
                      onTap: () => _toggleRole(role.key),
                    ),
                  ),
                ],
              ),
            ),
            _field(
              'Phạm vi trường',
              InkWell(
                onTap: _openSchoolSelection,
                child: _select(ThongBaoDraft.schoolName),
              ),
            ),
            _field(
              'Thời gian gửi',
              InkWell(
                onTap: _selectSendTime,
                child: _select(
                  ThongBaoDraft.scheduledAt == null
                      ? 'Gửi ngay'
                      : _formatDateTime(ThongBaoDraft.scheduledAt!),
                ),
              ),
            ),
            ThongBaoButton(
              text: ThongBaoDraft.editingId == null
                  ? 'Xem lại và gửi'
                  : 'Xem lại và cập nhật',
              onTap: _review,
            ),
            if (ThongBaoDraft.editingId == null || ThongBaoDraft.editingDraft)
              ThongBaoButton(
                text: _savingDraft
                    ? 'Đang lưu...'
                    : ThongBaoDraft.editingId == null
                    ? 'Lưu nháp'
                    : 'Cập nhật nháp',
                outlined: true,
                margin: const EdgeInsets.only(top: 10),
                onTap: _savingDraft ? null : _saveDraft,
              ),
          ],
        ),
      ),
    );
  }
}
