import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_data.dart';
import 'package:ungdungonthi/giaodienadmin/admin_content_widgets.dart';

class TaiLieu04ThemTaiLieu extends StatefulWidget {
  const TaiLieu04ThemTaiLieu({super.key});

  @override
  State<TaiLieu04ThemTaiLieu> createState() => _TaiLieu04ThemTaiLieuState();
}

class _TaiLieu04ThemTaiLieuState extends State<TaiLieu04ThemTaiLieu> {
  static const _maximumFileSize = 25 * 1024 * 1024;
  static const _allowedExtensions = [
    'pdf',
    'doc',
    'docx',
    'ppt',
    'pptx',
    'xls',
    'xlsx',
    'txt',
    'png',
    'jpg',
    'jpeg',
  ];

  final _name = TextEditingController();
  final _description = TextEditingController();
  final _filePath = TextEditingController();
  Future<List<AdminSchoolOption>>? _schools;
  String? _selectedFileName;
  Uint8List? _selectedFileBytes;
  String _scope = 'SYSTEM';
  String? _schoolId;
  bool _saving = false;
  AdminMaterial? get _material => AdminContentDraft.material;

  @override
  void initState() {
    super.initState();
    final material = _material;
    _name.text = material?.name ?? '';
    _description.text = material?.description ?? '';
    _filePath.text = material?.filePath ?? '';
    _scope = material?.scopeType == 'SCHOOL' ? 'SCHOOL' : 'SYSTEM';
    _schoolId = material?.schoolId.isEmpty == true ? null : material?.schoolId;
    if (_scope == 'SCHOOL') {
      _schools = AdminContentRepository.schools();
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _filePath.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: _allowedExtensions,
      );
      if (files.isEmpty || !mounted) return;
      final file = files.first;
      final size = await file.length();
      if (size == null) {
        _showMessage('Không xác định được dung lượng tệp.');
        return;
      }
      if (size == 0) {
        _showMessage('Tệp đã chọn đang trống.');
        return;
      }
      if (size > _maximumFileSize) {
        _showMessage('Tệp không được vượt quá 25 MB.');
        return;
      }
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.length > _maximumFileSize) {
        _showMessage('Tệp không được vượt quá 25 MB.');
        return;
      }
      if (bytes.isEmpty) {
        _showMessage('Tệp đã chọn đang trống.');
        return;
      }
      setState(() {
        _selectedFileName = file.name;
        _selectedFileBytes = bytes;
        _filePath.clear();
      });
    } catch (error) {
      if (mounted) showAdminError(context, error);
    }
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      _showMessage('Vui lòng nhập tiêu đề tài liệu.');
      return;
    }
    if (_selectedFileBytes == null && _filePath.text.trim().isEmpty) {
      _showMessage('Vui lòng chọn tệp tài liệu.');
      return;
    }
    if (_scope == 'SCHOOL' && (_schoolId == null || _schoolId!.isEmpty)) {
      _showMessage('Vui lòng chọn trường nhận tài liệu.');
      return;
    }

    setState(() => _saving = true);
    try {
      var filePath = _filePath.text.trim();
      final selectedFileBytes = _selectedFileBytes;
      final selectedFileName = _selectedFileName;
      if (selectedFileBytes != null) {
        if (selectedFileName == null) {
          throw StateError('Tên tệp đã chọn không tồn tại.');
        }
        filePath = await AdminContentRepository.uploadMaterialFile(
          selectedFileBytes,
          selectedFileName,
        );
      }
      final payload = {
        'materialName': _name.text.trim(),
        'description': _description.text.trim(),
        'filePath': filePath,
        'scopeType': _scope,
        'schoolId': _scope == 'SCHOOL' ? _schoolId : null,
      };
      if (_material == null) {
        await AdminContentRepository.createMaterial(payload);
      } else {
        await AdminContentRepository.updateMaterial(_material!.id, payload);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (error) {
      if (mounted) showAdminError(context, error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  InputDecoration _decoration(String label, {String? hint}) => InputDecoration(
    labelText: label,
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.black87),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.black87),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: adminBlue, width: 1.5),
    ),
  );

  Widget _uploadArea() {
    final fileName = _selectedFileName ?? _filePath.text;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: adminBlue, width: 1.2),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        children: [
          const Icon(Icons.cloud_upload_outlined, color: adminBlue, size: 38),
          const SizedBox(height: 8),
          Text(
            fileName.isEmpty ? 'Chưa chọn tệp' : fileName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF072C56),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _saving ? null : _pickFile,
            icon: const Icon(Icons.attach_file),
            label: Text(fileName.isEmpty ? 'Chọn tệp từ thiết bị' : 'Đổi tệp'),
          ),
          const Text(
            'PDF, Word, PowerPoint, Excel, TXT hoặc ảnh • tối đa 25 MB',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F4F0),
        centerTitle: false,
        title: Text(_material == null ? 'Thêm tài liệu' : 'Sửa tài liệu'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
        children: [
          TextField(
            controller: _name,
            enabled: !_saving,
            textCapitalization: TextCapitalization.sentences,
            decoration: _decoration('Tiêu đề tài liệu'),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _description,
            enabled: !_saving,
            decoration: _decoration('Mô tả', hint: 'Không bắt buộc'),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          const Text(
            'Tệp tài liệu',
            style: TextStyle(
              color: Color(0xFF072C56),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          _uploadArea(),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _scope,
            decoration: _decoration('Phạm vi hiển thị'),
            items: const [
              DropdownMenuItem(value: 'SYSTEM', child: Text('Dùng chung')),
              DropdownMenuItem(value: 'SCHOOL', child: Text('Theo trường')),
            ],
            onChanged: _saving
                ? null
                : (value) => setState(() {
                    _scope = value ?? 'SYSTEM';
                    if (_scope == 'SYSTEM') _schoolId = null;
                    if (_scope == 'SCHOOL') {
                      _schools ??= AdminContentRepository.schools();
                    }
                  }),
          ),
          if (_scope == 'SCHOOL') ...[
            const SizedBox(height: 12),
            FutureBuilder<List<AdminSchoolOption>>(
              future: _schools!,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return adminLoading();
                }
                if (snapshot.hasError) {
                  return adminLoadError(
                    'Không tải được danh sách trường: ${snapshot.error}',
                    () => setState(
                      () => _schools = AdminContentRepository.schools(),
                    ),
                  );
                }
                final schools = (snapshot.data ?? [])
                    .where((school) => school.status == 1)
                    .toList();
                if (schools.isEmpty) {
                  return adminEmpty(
                    'Chưa có trường hoạt động để gán tài liệu.',
                  );
                }
                final value = schools.any((school) => school.id == _schoolId)
                    ? _schoolId
                    : null;
                return DropdownButtonFormField<String>(
                  initialValue: value,
                  decoration: _decoration('Trường nhận tài liệu'),
                  items: schools
                      .map(
                        (school) => DropdownMenuItem(
                          value: school.id,
                          child: Text(
                            school.name,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: _saving
                      ? null
                      : (value) => setState(() => _schoolId = value),
                );
              },
            ),
          ],
          const SizedBox(height: 22),
          FilledButton(
            onPressed: _saving ? null : _save,
            style: FilledButton.styleFrom(
              backgroundColor: adminBlue,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(_material == null ? 'Lưu tài liệu' : 'Lưu thay đổi'),
          ),
        ],
      ),
    );
  }
}
