import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/ChinhSuaThongTinCaNhan.dart';

class StudentMaterial {
  const StudentMaterial({
    required this.id,
    required this.name,
    required this.description,
    required this.filePath,
    required this.updatedDate,
    required this.schoolId,
    required this.schoolName,
    required this.scopeType,
  });

  final String id;
  final String name;
  final String description;
  final String filePath;
  final DateTime? updatedDate;
  final String schoolId;
  final String schoolName;
  final String scopeType;

  String get fileType {
    final path = filePath.toLowerCase().split('?').first.replaceAll('\\', '/');
    final fileName = path.split('/').last;
    final dotIndex = fileName.lastIndexOf('.');
    final extension = dotIndex < 0 ? '' : fileName.substring(dotIndex + 1);
    return switch (extension) {
      'pdf' => 'PDF',
      'mp4' || 'mov' => 'Video',
      'doc' || 'docx' || 'txt' => 'Tài liệu',
      _ => extension.isEmpty ? 'Tài liệu' : extension.toUpperCase(),
    };
  }

  factory StudentMaterial.fromJson(Map<String, dynamic> json) {
    final date = _value(json, 'updatedDate', 'UpdatedDate');
    return StudentMaterial(
      id: _string(json, 'materialId', 'MaterialId'),
      name: _string(json, 'materialName', 'MaterialName'),
      description: _string(json, 'description', 'Description'),
      filePath: _string(json, 'filePath', 'FilePath'),
      updatedDate: date == null ? null : DateTime.tryParse('$date'),
      schoolId: _string(json, 'schoolId', 'SchoolId'),
      schoolName: _string(json, 'schoolName', 'SchoolName'),
      scopeType: _string(json, 'scopeType', 'ScopeType'),
    );
  }

  factory StudentMaterial.fromStoredJson(Map<String, dynamic> json) =>
      StudentMaterial(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String,
        filePath: json['filePath'] as String,
        updatedDate: json['updatedDate'] == null
            ? null
            : DateTime.parse(json['updatedDate'] as String),
        schoolId: json['schoolId'] as String,
        schoolName: json['schoolName'] as String,
        scopeType: json['scopeType'] as String,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'filePath': filePath,
    'updatedDate': updatedDate?.toIso8601String(),
    'schoolId': schoolId,
    'schoolName': schoolName,
    'scopeType': scopeType,
  };
}

class StudentMaterialStore {
  StudentMaterialStore._();

  static final SharedPreferencesAsync _storage = SharedPreferencesAsync();
  static const String _savedKeyPrefix = 'student_saved_materials_';
  static final ValueNotifier<List<StudentMaterial>> documents =
      ValueNotifier<List<StudentMaterial>>([]);
  static final ValueNotifier<List<StudentMaterial>> savedDocuments =
      ValueNotifier<List<StudentMaterial>>([]);
  static String? _savedKey;

  static Future<void> loadDocuments() async {
    await StudentProfile.load();
    final key = _keyForCurrentStudent();
    await _loadSaved(key);

    final response = await ApiService.get('/api/Admin/materials');
    if (response is! List) {
      throw const FormatException('API trả về danh sách tài liệu không hợp lệ.');
    }

    final schoolId = StudentProfile.data.value['schoolId'] ?? '';
    final parsed = response.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Một tài liệu từ API không hợp lệ.');
      }
      return StudentMaterial.fromJson(item);
    }).where((material) {
      final scope = material.scopeType.toUpperCase();
      return scope == 'SYSTEM' ||
          (scope == 'SCHOOL' &&
              schoolId.isNotEmpty &&
              material.schoolId == schoolId);
    }).toList();

    documents.value = parsed;
  }

  static Future<void> loadSavedDocuments() async {
    await _ensureStudentIdentity();
    await _loadSaved(_keyForCurrentStudent());
  }

  static bool isSaved(String id) =>
      savedDocuments.value.any((material) => material.id == id);

  static Future<bool> toggleSaved(StudentMaterial material) async {
    await _ensureStudentIdentity();
    final key = _keyForCurrentStudent();
    await _loadSaved(key);

    final updated = [...savedDocuments.value];
    final index = updated.indexWhere((item) => item.id == material.id);
    final isSaved = index >= 0;
    if (isSaved) {
      updated.removeAt(index);
    } else {
      updated.add(material);
    }

    await _storage.setString(
      key,
      jsonEncode(updated.map((item) => item.toJson()).toList()),
    );
    savedDocuments.value = updated;
    return !isSaved;
  }

  static Future<void> _loadSaved(String key) async {
    if (_savedKey == key) return;

    savedDocuments.value = [];
    documents.value = [];
    final stored = await _storage.getString(key);
    if (stored == null) {
      savedDocuments.value = [];
    } else {
      final decoded = jsonDecode(stored);
      if (decoded is! List) {
        throw const FormatException('Danh sách tài liệu đã lưu không hợp lệ.');
      }
      savedDocuments.value = decoded.map((item) {
        if (item is! Map) {
          throw const FormatException('Tài liệu đã lưu không hợp lệ.');
        }
        return StudentMaterial.fromStoredJson(
          Map<String, dynamic>.from(item),
        );
      }).toList();
    }
    _savedKey = key;
  }

  static String _keyForCurrentStudent() {
    final profile = StudentProfile.data.value;
    final accountId = profile['studentId']?.trim() ?? '';
    final email = profile['email']?.trim().toLowerCase() ?? '';
    final identity = accountId.isNotEmpty ? accountId : email;
    if (identity.isEmpty) {
      throw StateError('Không xác định được tài khoản học sinh.');
    }

    final encoded = base64Url.encode(utf8.encode(identity)).replaceAll('=', '');
    return '$_savedKeyPrefix$encoded';
  }

  static Future<void> _ensureStudentIdentity() async {
    final profile = StudentProfile.data.value;
    final hasIdentity =
        (profile['studentId']?.trim().isNotEmpty ?? false) ||
        (profile['email']?.trim().isNotEmpty ?? false);
    if (!hasIdentity) await StudentProfile.load();
  }
}

Object? _value(Map<String, dynamic> json, String camel, String pascal) =>
    json[camel] ?? json[pascal];

String _string(Map<String, dynamic> json, String camel, String pascal) {
  final value = _value(json, camel, pascal);
  return value == null ? '' : '$value';
}
