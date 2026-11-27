
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'package:ungdungonthi/models/admin/account_model.dart';

class AdminAccountService {
  static const String baseUrl =
      'https://9pvnn53h-5270.asse.devtunnels.ms';

  static const FlutterSecureStorage _storage =
      FlutterSecureStorage();

  // Lấy JWT
  static Future<String> _getToken() async {
    final token = await _storage.read(key: 'jwt_token');

    if (token == null || token.isEmpty) {
      throw Exception(
        'Bạn chưa đăng nhập hoặc phiên đăng nhập đã hết hạn',
      );
    }

    return token;
  }

  // Headers dùng chung
  static Future<Map<String, String>> _getHeaders() async {
    final token = await _getToken();

    return {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
  }

  // Đọc thông báo lỗi từ API
  static String _getErrorMessage(http.Response response) {
    try {
      final decoded = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      if (decoded is Map && decoded['message'] != null) {
        return decoded['message'].toString();
      }
    } catch (_) {}

    switch (response.statusCode) {
      case 400:
        return 'Thông tin gửi lên không hợp lệ';
      case 401:
        return 'Phiên đăng nhập không hợp lệ';
      case 403:
        return 'Bạn không có quyền thực hiện chức năng này';
      case 409:
        return 'Email đã được sử dụng';
      default:
        return 'Lỗi máy chủ (${response.statusCode})';
    }
  }

  // ==========================================
  // 1. LẤY DANH SÁCH TÀI KHOẢN
  // ==========================================

  static Future<List<AccountModel>> getAccounts({
    String? roleId,
    String? keyword,
    bool? hasSchool,
    int? status,
  }) async {
    final queryParameters = <String, String>{};

    if (roleId != null && roleId.isNotEmpty) {
      queryParameters['roleId'] = roleId;
    }

    if (keyword != null && keyword.trim().isNotEmpty) {
      queryParameters['keyword'] = keyword.trim();
    }

    if (hasSchool != null) {
      queryParameters['hasSchool'] = hasSchool.toString();
    }

    if (status != null) {
      queryParameters['status'] = status.toString();
    }

    final uri = Uri.parse(
      '$baseUrl/api/admin/accounts',
    ).replace(queryParameters: queryParameters);

    final response = await http.get(
      uri,
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      final List<dynamic> data = decoded;

      return data
          .map((item) => AccountModel.fromJson(item))
          .toList();
    }

    throw Exception(_getErrorMessage(response));
  }

  // ==========================================
  // 2. LẤY DANH SÁCH TRƯỜNG
  // ==========================================

  static Future<List<Map<String, dynamic>>> getSchools() async {
    final uri = Uri.parse(
      '$baseUrl/api/admin/accounts/schools',
    );

    final response = await http.get(
      uri,
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      return data
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

    throw Exception(_getErrorMessage(response));
  }

  // ==========================================
  // 3. LẤY DANH SÁCH MÔN HỌC
  // ==========================================

  static Future<List<Map<String, dynamic>>> getSubjects() async {
    final uri = Uri.parse(
      '$baseUrl/api/admin/accounts/subjects',
    );

    final response = await http.get(
      uri,
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      return data
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

    throw Exception(_getErrorMessage(response));
  }

  // ==========================================
  // 4. TẠO TÀI KHOẢN
  // ==========================================

  static Future<Map<String, dynamic>> createAccount({
    required String fullName,
    required String email,
    required String password,
    required String roleId,
    String? schoolId,
    String? subjectId,
  }) async {
    final uri = Uri.parse(
      '$baseUrl/api/admin/accounts',
    );

    final body = {
      'fullName': fullName.trim(),
      'email': email.trim(),
      'password': password,
      'roleId': roleId,
      'schoolId': schoolId,
      'subjectId': subjectId,
    };

    final response = await http.post(
      uri,
      headers: await _getHeaders(),
      body: jsonEncode(body),
    );

    if (response.statusCode == 201) {
      final decoded = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      return Map<String, dynamic>.from(decoded);
    }

    throw Exception(_getErrorMessage(response));
  }

  // ==========================================
// 5. KHÓA / MỞ KHÓA TÀI KHOẢN
// ==========================================

static Future<void> updateAccountStatus({
  required String accountId,
  required int status,
}) async {
  final uri = Uri.parse(
    '$baseUrl/api/admin/accounts/$accountId/status',
  );

  final response = await http.put(
    uri,
    headers: await _getHeaders(),
    body: jsonEncode({
      'status': status,
    }),
  );

  if (response.statusCode == 200) {
    return;
  }

  throw Exception(_getErrorMessage(response));
}
}
