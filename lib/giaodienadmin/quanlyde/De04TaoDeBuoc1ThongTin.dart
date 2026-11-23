
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De05TaoDeBuoc2CauTrucToan.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';
import 'package:ungdungonthi/models/admin/subject_model.dart';
import 'package:ungdungonthi/services/admin_subject_service.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);
const _fieldBg = Color(0x40D9D9D9);

class De04TaoDeBuoc1ThongTin extends StatefulWidget {
  const De04TaoDeBuoc1ThongTin({super.key});

  @override
  State<De04TaoDeBuoc1ThongTin> createState() =>
      _De04TaoDeBuoc1ThongTinState();
}

class _De04TaoDeBuoc1ThongTinState
    extends State<De04TaoDeBuoc1ThongTin> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _durationController =
      TextEditingController(text: '90');
  final TextEditingController _descriptionController =
      TextEditingController();

  String _selectedType = 'EXAM';

  List<SubjectModel> _subjects = [];

  String? _selectedSubjectId;
  String? _selectedSubjectName;

  bool _isLoadingSubjects = true;
  bool _isNavigating = false;
  String? _subjectError;

  @override
  void initState() {
    super.initState();
    _loadSubjects();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _durationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _loadSubjects() async {
    if (mounted) {
      setState(() {
        _isLoadingSubjects = true;
        _subjectError = null;
      });
    }

    try {
      final result = await AdminSubjectService.getSubjects();

      if (!mounted) return;

      setState(() {
        _subjects = result;
        _isLoadingSubjects = false;

        if (_subjects.isNotEmpty) {
          final selected = _subjects.where(
            (s) => s.subjectId == _selectedSubjectId,
          );

          if (selected.isNotEmpty) {
            _selectedSubjectName = selected.first.subjectName;
          } else {
            _selectedSubjectId = _subjects.first.subjectId;
            _selectedSubjectName = _subjects.first.subjectName;
          }
        } else {
          _selectedSubjectId = null;
          _selectedSubjectName = null;
        }
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoadingSubjects = false;
        _subjectError = e.toString();
      });
    }
  }

  void _goBack() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const De01DanhSachDeThi(),
      ),
    );
  }

  void _continue() {
    FocusScope.of(context).unfocus();

    if (_isNavigating) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_isLoadingSubjects) {
      _showMessage('Đang tải danh sách môn học, vui lòng đợi.');
      return;
    }

    if (_subjectError != null || _subjects.isEmpty) {
      _showMessage('Không thể tải danh sách môn học.');
      return;
    }

    if (_selectedSubjectId == null ||
        _selectedSubjectName == null) {
      _showMessage('Vui lòng chọn môn học.');
      return;
    }

    final draft = ExamDraft(
      examName: _nameController.text.trim(),
      subjectName: _selectedSubjectName!,
      subjectId: _selectedSubjectId!,
      examType: _selectedType,
      duration: int.parse(_durationController.text),
      description: _descriptionController.text.trim(),
    );

    setState(() => _isNavigating = true);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => De05TaoDeBuoc2CauTrucToan(
          draft: draft,
        ),
      ),
    ).then((_) {
      if (mounted) {
        setState(() => _isNavigating = false);
      }
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildStep(int number, String label, bool active) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 9,
            vertical: 5,
          ),
          margin: const EdgeInsets.only(right: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            color: active ? _navy : Colors.white,
            border: active
                ? null
                : Border.all(color: const Color(0xFF9AA6BD)),
          ),
          child: Text(
            '$number',
            style: TextStyle(
              color: active ? Colors.white : const Color(0xFF9AA6BD),
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: active ? _navy : _grey,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF929292),
        fontSize: 13,
      ),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(10),
        color: _fieldBg,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        validator: validator,
        maxLines: maxLines,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
        ),
        decoration: _inputDecoration(hint),
      ),
    );
  }

  Widget _buildSubjectSelector() {
    if (_isLoadingSubjects) {
      return _subjectMessage(
        child: const Row(
          children: [
            SizedBox(
              width: 19,
              height: 19,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: _blue,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Đang tải danh sách môn học...',
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      );
    }

    if (_subjectError != null) {
      return _subjectMessage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Không thể tải môn học.\n$_subjectError',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
            TextButton.icon(
              onPressed: _loadSubjects,
              icon: const Icon(Icons.refresh),
              label: const Text('Thử tải lại'),
            ),
          ],
        ),
      );
    }

    if (_subjects.isEmpty) {
      return _subjectMessage(
        child: const Text(
          'Database chưa có môn học.',
          style: TextStyle(fontSize: 13),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        color: _fieldBg,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedSubjectId,
          isExpanded: true,
          hint: const Text('Chọn môn học'),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: _navy,
          ),
          items: _subjects.map((subject) {
            return DropdownMenuItem<String>(
              value: subject.subjectId,
              child: Text(
                subject.subjectName,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value == null) return;

            final selected = _subjects.firstWhere(
              (subject) => subject.subjectId == value,
            );

            setState(() {
              _selectedSubjectId = selected.subjectId;
              _selectedSubjectName = selected.subjectName;
            });
          },
        ),
      ),
    );
  }

  Widget _subjectMessage({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCBD5E1)),
        borderRadius: BorderRadius.circular(10),
        color: _fieldBg,
      ),
      child: child,
    );
  }

  Widget _buildExamTypeCard({
    required String value,
    required String title,
    required String description,
  }) {
    final selected = _selectedType == value;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          setState(() => _selectedType = value);
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 85),
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected ? _blue : const Color(0xFFCBD5E1),
              width: selected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(10),
            color: selected
                ? const Color(0xFFDBE6FB)
                : Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: selected ? _blue : _navy,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                description,
                style: const TextStyle(
                  color: _grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required int min,
    required int max,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        _buildTextField(
          controller: controller,
          hint: hint,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(4),
          ],
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Bắt buộc';
            }

            final number = int.tryParse(value);

            if (number == null || number < min || number > max) {
              return 'Từ $min đến $max';
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildInfoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFFE8EFFB),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: _blue,
            size: 18,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Bố cục đề tự động theo cấu trúc thi THPT quốc gia của môn đã chọn.',
              style: TextStyle(
                color: _blue,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      width: double.infinity,
      color: _background,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _goBack,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFEFD7D7),
                foregroundColor: const Color(0xFF3A1818),
                side: const BorderSide(color: Colors.black),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Hủy',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: _isNavigating ? null : _continue,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16843A),
                disabledBackgroundColor: Colors.grey,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isNavigating ? 'Đang chuyển...' : 'Tiếp tục',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;

            return Column(
              children: [
                Container(
                  width: double.infinity,
                  color: _background,
                  padding: EdgeInsets.symmetric(
                    horizontal: isWide ? 32 : 16,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: _goBack,
                        icon: const Icon(
                          Icons.arrow_back,
                          color: _navy,
                          size: 25,
                        ),
                        tooltip: 'Quay lại',
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Tạo đề mới',
                        style: TextStyle(
                          color: _navy,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isWide ? 850 : 600,
                      ),
                      child: Form(
                        key: _formKey,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.symmetric(
                            horizontal: isWide ? 32 : 20,
                            vertical: 22,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 6,
                                  right: 6,
                                  bottom: 22,
                                ),
                                child: Wrap(
                                  spacing: 14,
                                  runSpacing: 12,
                                  children: [
                                    _buildStep(1, 'Thông tin', true),
                                    _buildStep(2, 'Cấu trúc', false),
                                    _buildStep(3, 'Chọn câu', false),
                                    _buildStep(4, 'Xem lại', false),
                                  ],
                                ),
                              ),

                              _buildLabel('Tên đề'),
                              _buildTextField(
                                controller: _nameController,
                                hint: 'Đề thi thử THPT 2026 – Toán (Đề 01)',
                                validator: (value) {
                                  if (value == null ||
                                      value.trim().isEmpty) {
                                    return 'Vui lòng nhập tên đề';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 18),

                              _buildLabel('Môn học'),
                              _buildSubjectSelector(),

                              const SizedBox(height: 12),
                              _buildInfoBox(),

                              const SizedBox(height: 18),

                              _buildLabel('Loại đề'),
                              Row(
                                children: [
                                  _buildExamTypeCard(
                                    value: 'EXAM',
                                    title: 'Đề thi',
                                    description:
                                        'Thi thử theo bố cục chuẩn',
                                  ),
                                  const SizedBox(width: 12),
                                  _buildExamTypeCard(
                                    value: 'PRACTICE',
                                    title: 'Đề ôn',
                                    description:
                                        'Luyện tập theo chuyên đề',
                                  ),
                                ],
                              ),

                              const SizedBox(height: 18),

                              SizedBox(
                                width: isWide ? 300 : double.infinity,
                                child: _buildNumberField(
                                  label: 'Thời gian (phút)',
                                  controller: _durationController,
                                  hint: '90',
                                  min: 1,
                                  max: 600,
                                ),
                              ),

                              const SizedBox(height: 18),

                              _buildLabel('Mô tả (không bắt buộc)'),
                              _buildTextField(
                                controller: _descriptionController,
                                hint: 'Nhập mô tả ngắn về đề',
                                maxLines: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                _buildBottomButtons(),
              ],
            );
          },
        ),
      ),
    );
  }
}
