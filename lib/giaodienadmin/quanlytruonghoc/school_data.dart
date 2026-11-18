import 'package:ungdungonthi/api/api_service.dart';

class SchoolRecord {
  const SchoolRecord({
    required this.id,
    required this.name,
    required this.address,
    required this.email,
    required this.phoneNumber,
    required this.status,
    required this.accountCount,
    required this.teacherCount,
    required this.studentCount,
  });

  final String id;
  final String name;
  final String address;
  final String email;
  final String phoneNumber;
  final int status;
  final int accountCount;
  final int teacherCount;
  final int studentCount;

  bool get isActive => status == 1;
  String get statusLabel => isActive ? 'Hoạt động' : 'Đã khóa';

  factory SchoolRecord.fromJson(Map<String, dynamic> json) {
    return SchoolRecord(
      id: _stringValue(json, 'schoolId', 'SchoolId'),
      name: _stringValue(json, 'schoolName', 'SchoolName'),
      address: _stringValue(json, 'address', 'Address'),
      email: _stringValue(json, 'email', 'Email'),
      phoneNumber: _stringValue(json, 'phoneNumber', 'PhoneNumber'),
      status: _intValue(json, 'status', 'Status'),
      accountCount: _intValue(json, 'accountCount', 'AccountCount'),
      teacherCount: _intValue(json, 'teacherCount', 'TeacherCount'),
      studentCount: _intValue(json, 'studentCount', 'StudentCount'),
    );
  }
}

class SchoolAccount {
  const SchoolAccount({
    required this.id,
    required this.fullName,
    required this.email,
    required this.status,
    required this.roleName,
    required this.subjectName,
  });

  final String id;
  final String fullName;
  final String email;
  final int status;
  final String roleName;
  final String subjectName;

  String get roleLabel {
    switch (roleName.toUpperCase()) {
      case 'TEACHER':
        return 'Giáo viên';
      case 'HEAD_OF_SUBJECT':
        return 'Trưởng bộ môn';
      case 'STUDENT':
        return 'Học sinh';
      case 'ADMIN':
        return 'Quản trị viên';
      default:
        return roleName;
    }
  }

  String get badge {
    switch (roleName.toUpperCase()) {
      case 'TEACHER':
        return 'GV';
      case 'HEAD_OF_SUBJECT':
        return 'TBM';
      case 'STUDENT':
        return 'HS';
      default:
        return 'QT';
    }
  }

  factory SchoolAccount.fromJson(Map<String, dynamic> json) {
    return SchoolAccount(
      id: _stringValue(json, 'accountId', 'AccountId'),
      fullName: _stringValue(json, 'fullName', 'FullName'),
      email: _stringValue(json, 'email', 'Email'),
      status: _intValue(json, 'status', 'Status'),
      roleName: _stringValue(json, 'roleName', 'RoleName'),
      subjectName: _stringValue(json, 'subjectName', 'SubjectName'),
    );
  }
}

class SchoolRepository {
  static Future<List<SchoolRecord>> loadSchools() async {
    final response = await ApiService.get('/api/Admin/schools');
    if (response is! List) {
      throw const FormatException(
        'API trường học trả về dữ liệu không hợp lệ.',
      );
    }
    return response.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Thông tin trường học không hợp lệ.');
      }
      return SchoolRecord.fromJson(item);
    }).toList();
  }

  static bool hasDuplicateSchool(
    Iterable<SchoolRecord> schools, {
    required String name,
    required String address,
  }) {
    final normalizedName = _normalizeSchoolValue(name);
    final normalizedAddress = _normalizeSchoolValue(address);
    return schools.any(
      (school) =>
          _normalizeSchoolValue(school.name) == normalizedName &&
          _normalizeSchoolValue(school.address) == normalizedAddress,
    );
  }

  static Future<String> nextSchoolId() async {
    final response = await ApiService.get('/api/Admin/schools/next-id');
    if (response is! Map<String, dynamic> || response['schoolId'] is! String) {
      throw const FormatException('API không trả về mã trường kế tiếp.');
    }
    return response['schoolId'] as String;
  }

  static Future<List<SchoolAccount>> loadAccounts(String schoolId) async {
    final response = await ApiService.get(
      '/api/Admin/schools/${Uri.encodeComponent(schoolId)}/accounts',
    );
    if (response is! List) {
      throw const FormatException('API tài khoản trả về dữ liệu không hợp lệ.');
    }
    return response.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Thông tin tài khoản không hợp lệ.');
      }
      return SchoolAccount.fromJson(item);
    }).toList();
  }

  static Future<SchoolRecord> createSchool(Map<String, dynamic> payload) async {
    final schools = await loadSchools();
    if (hasDuplicateSchool(
      schools,
      name: '${payload['schoolName'] ?? ''}',
      address: '${payload['address'] ?? ''}',
    )) {
      throw ApiException('Trường có cùng tên và địa chỉ đã tồn tại.');
    }

    final response = await ApiService.post('/api/Admin/schools', payload);
    if (response is! Map<String, dynamic>) {
      throw const FormatException('API không trả về thông tin trường vừa tạo.');
    }
    return SchoolRecord.fromJson(response);
  }

  static Future<void> updateSchool(
    String schoolId,
    Map<String, dynamic> payload,
  ) async {
    await ApiService.put(
      '/api/Admin/schools/${Uri.encodeComponent(schoolId)}',
      payload,
    );
  }

  static Future<void> deactivateSchool(SchoolRecord school) async {
    await updateSchool(school.id, {
      'schoolName': school.name,
      'address': school.address,
      'email': school.email,
      'phoneNumber': school.phoneNumber,
      'status': 0,
    });
  }

  static Future<void> deleteSchool(String schoolId) async {
    await ApiService.delete(
      '/api/Admin/schools/${Uri.encodeComponent(schoolId)}/permanent',
    );
  }
}

String _normalizeSchoolValue(String value) =>
    value.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

String? validateSchoolEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Vui lòng nhập email.';
  if (!_schoolEmailPattern.hasMatch(email)) {
    return 'Email chưa đúng định dạng.';
  }
  return null;
}

String? validateSchoolPhoneNumber(String? value) {
  final phoneNumber = value?.trim() ?? '';
  if (phoneNumber.isEmpty) return 'Vui lòng nhập số điện thoại.';
  if (!_schoolPhonePattern.hasMatch(phoneNumber)) {
    return 'Số điện thoại phải gồm đúng 10 chữ số.';
  }
  return null;
}

final _schoolEmailPattern = RegExp(
  r"^[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?\.)+[A-Za-z]{2,63}$",
);
final _schoolPhonePattern = RegExp(r'^[0-9]{10}$');

class SchoolDraft {
  static SchoolRecord? selectedSchool;
  static String lastStatusMessage = '';
  static String name = '';
  static String address = '';
  static String email = '';
  static String phoneNumber = '';

  static void beginCreate() {
    selectedSchool = null;
    name = '';
    address = '';
    email = '';
    phoneNumber = '';
  }

  static void beginEdit(SchoolRecord school) {
    selectedSchool = school;
    name = school.name;
    address = school.address;
    email = school.email;
    phoneNumber = school.phoneNumber;
  }

  static Map<String, dynamic> toPayload() => {
    'schoolName': name.trim(),
    'address': address.trim(),
    'email': email.trim(),
    'phoneNumber': phoneNumber.trim(),
    'status': selectedSchool?.status ?? 1,
  };
}

String _stringValue(Map<String, dynamic> json, String camel, String pascal) {
  final value = json[camel] ?? json[pascal];
  return value == null ? '' : value.toString();
}

int _intValue(Map<String, dynamic> json, String camel, String pascal) {
  final value = json[camel] ?? json[pascal];
  return value is num ? value.toInt() : int.tryParse('$value') ?? 0;
}
