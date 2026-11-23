
import 'package:flutter/material.dart';

import 'package:ungdungonthi/models/admin/account_model.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';

const Color _blue = Color(0xFF144497);
const Color _navy = Color(0xFF072C56);
const Color _background = Color(0xFFF6F4F0);

class TaiKhoanIPhone131422 extends StatefulWidget {
  final AccountModel account;

  const TaiKhoanIPhone131422({
    super.key,
    required this.account,
  });

  @override
  State<TaiKhoanIPhone131422> createState() =>
      _TaiKhoanIPhone131422State();
}

class _TaiKhoanIPhone131422State
    extends State<TaiKhoanIPhone131422> {
  late int _status;

  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _status = widget.account.status;
  }

  bool get _isActive => _status == 1;

  String get _roleLabel {
    switch (widget.account.roleId) {
      case 'R01':
        return widget.account.schoolId == null
            ? 'Thí sinh tự do'
            : 'Học sinh';

      case 'R02':
        return 'Giáo viên';

      case 'R03':
        return 'Trưởng bộ môn';

      case 'R04':
        return 'Quản trị viên';

      default:
        return widget.account.roleName;
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Chưa có thông tin';

    final localDate = date.toLocal();

    return '${localDate.day.toString().padLeft(2, '0')}/'
        '${localDate.month.toString().padLeft(2, '0')}/'
        '${localDate.year}';
  }

  Future<void> _confirmUpdateStatus() async {
    if (_isUpdating) return;

    final newStatus = _isActive ? 0 : 1;

    final action = newStatus == 0 ? 'khóa' : 'mở khóa';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            newStatus == 0
                ? 'Khóa tài khoản?'
                : 'Mở khóa tài khoản?',
            style: const TextStyle(
              color: _navy,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Text(
            newStatus == 0
                ? 'Bạn có chắc chắn muốn khóa tài khoản '
                    '${widget.account.fullName} không?'
                : 'Bạn có chắc chắn muốn mở khóa tài khoản '
                    '${widget.account.fullName} không?',
            style: const TextStyle(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Hủy',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    newStatus == 0 ? Colors.red : Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                newStatus == 0 ? 'Khóa tài khoản' : 'Mở khóa',
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _isUpdating = true;
    });

    try {
      await AdminAccountService.updateAccountStatus(
        accountId: widget.account.accountId,
        status: newStatus,
      );

      if (!mounted) return;

      setState(() {
        _status = newStatus;
        _isUpdating = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newStatus == 0
                ? 'Đã khóa tài khoản thành công!'
                : 'Đã mở khóa tài khoản thành công!',
          ),
          backgroundColor:
              newStatus == 0 ? Colors.red : Colors.green,
        ),
      );

      // Trả true về màn hình danh sách để tải lại dữ liệu.
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isUpdating = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Không thể $action tài khoản: ${e.toString()}',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final account = widget.account;

    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
                children: [
                  _buildProfileCard(),

                  const SizedBox(height: 18),

                  _buildSectionTitle('Thông tin tài khoản'),

                  const SizedBox(height: 10),

                  _buildInfoCard([
                    _buildInfoRow(
                      Icons.badge_outlined,
                      'Mã tài khoản',
                      account.accountId,
                    ),
                    _buildInfoRow(
                      Icons.email_outlined,
                      'Email',
                      account.email,
                    ),
                    _buildInfoRow(
                      Icons.person_outline,
                      'Vai trò',
                      _roleLabel,
                    ),
                    _buildInfoRow(
                      Icons.calendar_today_outlined,
                      'Ngày tạo',
                      _formatDate(account.createdDate),
                    ),
                  ]),

                  const SizedBox(height: 18),

                  _buildSectionTitle('Thông tin bổ sung'),

                  const SizedBox(height: 10),

                  _buildInfoCard([
                    if (account.schoolName != null &&
                        account.schoolName!.isNotEmpty)
                      _buildInfoRow(
                        Icons.school_outlined,
                        'Trường học',
                        account.schoolName!,
                      ),

                    if ((account.roleId == 'R02' ||
                            account.roleId == 'R03') &&
                        account.subjectName != null &&
                        account.subjectName!.isNotEmpty)
                      _buildInfoRow(
                        Icons.menu_book_outlined,
                        'Môn giảng dạy',
                        account.subjectName!,
                      ),

                    if (account.appointmentDate != null &&
                        account.appointmentDate!.isNotEmpty)
                      _buildInfoRow(
                        Icons.event_outlined,
                        'Ngày bổ nhiệm',
                        account.appointmentDate!,
                      ),

                    if (account.schoolName == null &&
                        account.subjectName == null &&
                        account.appointmentDate == null)
                      const Padding(
                        padding: EdgeInsets.all(15),
                        child: Text(
                          'Không có thông tin bổ sung.',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                  ]),

                  const SizedBox(height: 18),

                  _buildStatusCard(),

                  const SizedBox(height: 25),

                  _buildActionButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () => Navigator.pop(context),
            child: const Padding(
              padding: EdgeInsets.all(5),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: _navy,
                size: 22,
              ),
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Text(
              'Chi tiết tài khoản',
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

  Widget _buildProfileCard() {
    final account = widget.account;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          _buildAvatar(),

          const SizedBox(height: 12),

          Text(
            account.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _navy,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            account.accountId,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: _isActive
                  ? const Color(0xFFE2F5E9)
                  : const Color(0xFFFFE5E5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _isActive ? 'Đang hoạt động' : 'Đã khóa',
              style: TextStyle(
                color: _isActive
                    ? Colors.green.shade700
                    : Colors.red.shade700,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final avatar = widget.account.avatar;

    if (avatar != null && avatar.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(45),
        child: Image.network(
          avatar,
          width: 85,
          height: 85,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _defaultAvatar();
          },
        ),
      );
    }

    return _defaultAvatar();
  }

  Widget _defaultAvatar() {
    final name = widget.account.fullName;

    return Container(
      width: 85,
      height: 85,
      decoration: const BoxDecoration(
        color: Color(0xFFDCE5F5),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : '?',
        style: const TextStyle(
          color: _navy,
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: _navy,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: _blue,
            size: 20,
          ),

          const SizedBox(width: 12),

          SizedBox(
            width: 105,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: _navy,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Icon(
            _isActive
                ? Icons.check_circle_outline
                : Icons.lock_outline,
            color: _isActive ? Colors.green : Colors.red,
            size: 23,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Trạng thái tài khoản',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  _isActive
                      ? 'Tài khoản hiện có thể sử dụng.'
                      : 'Tài khoản hiện đang bị khóa.',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    return SizedBox(
      height: 50,
      child: ElevatedButton.icon(
        onPressed: _isUpdating ? null : _confirmUpdateStatus,
        icon: _isUpdating
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Icon(
                _isActive ? Icons.lock_outline : Icons.lock_open,
              ),
        label: Text(
          _isUpdating
              ? 'Đang cập nhật...'
              : _isActive
                  ? 'Khóa tài khoản'
                  : 'Mở khóa tài khoản',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _isActive ? Colors.red : Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
