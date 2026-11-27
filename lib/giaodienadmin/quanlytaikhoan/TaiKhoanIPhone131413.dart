
import 'package:flutter/material.dart';
import 'package:ungdungonthi/services/admin_account_service.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131412.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _background = Color(0xFFF6F4F0);

class TaiKhoanIPhone131413 extends StatefulWidget {
  final String initialRoleId;

  const TaiKhoanIPhone131413({
    super.key,
    this.initialRoleId = 'R02',
  });

  @override
  State<TaiKhoanIPhone131413> createState() =>
      TaiKhoanIPhone131413State();
}

class TaiKhoanIPhone131413State
    extends State<TaiKhoanIPhone131413> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  late bool _isHeadOfSubject;

  List<Map<String, dynamic>> _schools = [];
  List<Map<String, dynamic>> _subjects = [];

  String? _schoolId;
  String? _subjectId;

  bool _loading = true;
  bool _isNavigating = false;

  bool get _isTBM => widget.initialRoleId == 'R03';

  String get _roleId => _isTBM ? 'R03' : 'R02';

  @override
  void initState() {
    super.initState();

    // Nếu mở từ lựa chọn TBM thì tự động bật checkbox.
    _isHeadOfSubject = _isTBM;

    _loadData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        AdminAccountService.getSchools(),
        AdminAccountService.getSubjects(),
      ]);

      if (!mounted) return;

      setState(() {
        _schools = results[0];
        _subjects = results[1];
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Không thể tải dữ liệu: $e'),
        ),
      );
    }
  }

  Future<void> _nextStep() async {
    if (_isNavigating) return;

    if (_nameController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _schoolId == null ||
        _subjectId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập đầy đủ thông tin'),
        ),
      );
      return;
    }

    final email = _emailController.text.trim();

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email không hợp lệ'),
        ),
      );
      return;
    }

    final selectedSchool = _schools.firstWhere(
      (e) => e['schoolId'].toString() == _schoolId,
    );

    final selectedSubject = _subjects.firstWhere(
      (e) => e['subjectId'].toString() == _subjectId,
    );

    setState(() {
      _isNavigating = true;
    });

    try {
      final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => TaiKhoanIPhone131412(
            fullName: _nameController.text.trim(),
            email: email,
            schoolId: _schoolId!,
            schoolName: selectedSchool['schoolName'].toString(),
            subjectId: _subjectId!,
            subjectName: selectedSubject['subjectName'].toString(),
            roleId: _roleId,
          ),
        ),
      );

      if (result == true && mounted) {
        Navigator.pop(context, true);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isNavigating = false;
        });
      }
    }
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: _navy,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 18),
      ],
    );
  }

  Widget _dropdown({
    required String label,
    required String hint,
    required String? value,
    required List<Map<String, dynamic>> items,
    required String idKey,
    required String nameKey,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: _navy,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 5,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
          hint: Text(hint),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item[idKey].toString(),
              child: Text(
                item[nameKey].toString(),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
        const SizedBox(height: 18),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        foregroundColor: _navy,
        title: Text(
          _isTBM
              ? 'Thêm tài khoản trưởng bộ môn'
              : 'Thêm tài khoản giáo viên',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _StepHeader(activeStep: 1),

                  const SizedBox(height: 28),

                  Center(
                    child: Text(
                      _isTBM
                          ? 'Điền thông tin trưởng bộ môn'
                          : 'Điền thông tin giáo viên',
                      style: const TextStyle(
                        color: Color(0xFF096D26),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 25),

                  _field(
                    'Họ và tên',
                    _nameController,
                  ),

                  _field(
                    'Email',
                    _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  _dropdown(
                    label: 'Trường học',
                    hint: 'Chọn trường',
                    value: _schoolId,
                    items: _schools,
                    idKey: 'schoolId',
                    nameKey: 'schoolName',
                    onChanged: (value) {
                      setState(() {
                        _schoolId = value;
                      });
                    },
                  ),

                  _dropdown(
                    label: 'Môn giảng dạy',
                    hint: 'Chọn môn học',
                    value: _subjectId,
                    items: _subjects,
                    idKey: 'subjectId',
                    nameKey: 'subjectName',
                    onChanged: (value) {
                      setState(() {
                        _subjectId = value;
                      });
                    },
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: CheckboxListTile(
                      value: _isHeadOfSubject,
                      activeColor: _blue,
                      title: const Text(
                        'Trưởng bộ môn',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        _isTBM
                            ? 'Tài khoản đang được tạo với quyền trưởng bộ môn'
                            : 'Đánh dấu nếu giáo viên là trưởng bộ môn',
                      ),
                      onChanged: _isTBM
                          ? null
                          : (value) {
                              setState(() {
                                _isHeadOfSubject = value ?? false;
                              });
                            },
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isNavigating ? null : _nextStep,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA6E5B8),
                        foregroundColor: Colors.black,
                        disabledBackgroundColor:
                            const Color(0xFFD9E8DC),
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isNavigating
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'Tiếp theo',
                              style: TextStyle(fontSize: 16),
                            ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}


class _StepHeader extends StatelessWidget {
  final int activeStep;

  const _StepHeader({
    required this.activeStep,
  });

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF5DDA76);

    return Column(
      children: [
        SizedBox(
          height: 32,
          child: LayoutBuilder(
            builder: (context, constraints) {
              const radius = 16.0;
              final width = constraints.maxWidth;
              final center1 = radius;
              final center2 = width / 2;
              final center3 = width - radius;

              return Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: center1,
                    right: width - center3,
                    child: Container(
                      height: 2,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  Positioned(
                    left: center1,
                    width: center2 - center1,
                    child: Container(
                      height: 2,
                      color: activeStep >= 2
                          ? activeColor
                          : Colors.grey.shade300,
                    ),
                  ),
                  Positioned(
                    left: center2,
                    width: center3 - center2,
                    child: Container(
                      height: 2,
                      color: activeStep >= 3
                          ? activeColor
                          : Colors.grey.shade300,
                    ),
                  ),
                  Positioned(
                    left: center1 - radius,
                    child: _buildCircle(1, activeStep),
                  ),
                  Positioned(
                    left: center2 - radius,
                    child: _buildCircle(2, activeStep),
                  ),
                  Positioned(
                    left: center3 - radius,
                    child: _buildCircle(3, activeStep),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        
      ],
    );
  }

  Widget _buildCircle(int step, int activeStep) {
    final active = step <= activeStep;

    return CircleAvatar(
      radius: 16,
      backgroundColor: active
          ? const Color(0xFF5DDA76)
          : Colors.grey.shade300,
      child: Text(
        '$step',
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
