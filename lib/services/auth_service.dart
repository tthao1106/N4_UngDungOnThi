import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ungdungonthi/api/api_config.dart';
import 'package:ungdungonthi/services/google_auth_service.dart';
import 'package:ungdungonthi/services/push_notification_service.dart';

class AuthService {
  static String get baseUrl => ApiConfig.host;

  static const _tokenKey = 'jwt_token';
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  // Xử lý response dùng chung
  static Future<Map<String, dynamic>> _sendAuthRequest({
    required String endpoint,
    required Map<String, dynamic> body,
    required List<int> successCodes,
  }) async {
    final http.Response response;

    try {
      response = await http
          .post(
            Uri.parse('$baseUrl/api/admin/Auth/$endpoint'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw Exception(
        'Máy chủ API không phản hồi sau 15 giây. '
        'Kiểm tra API đang chạy và API_BASE_URL có thể truy cập từ trình duyệt.',
      );
    } on http.ClientException catch (error) {
      throw Exception(
        'Không kết nối được API. Kiểm tra địa chỉ máy chủ và cấu hình CORS: $error',
      );
    }

    dynamic data;

    if (response.body.trim().isNotEmpty) {
      try {
        data = jsonDecode(response.body);
      } catch (_) {
        throw Exception(
          'Server trả dữ liệu không phải JSON '
          '(mã ${response.statusCode})',
        );
      }
    }

    if (successCodes.contains(response.statusCode) && data is Map) {
      final result = Map<String, dynamic>.from(data);

      // Lưu JWT riêng của ứng dụng, không phải Firebase ID Token
      final token = result['token'];

      if (token != null && token.toString().isNotEmpty) {
        await _storage.write(key: _tokenKey, value: token.toString());
      }

      return result;
    }

    final tunnelChallenge = response.headers['www-authenticate'];
    if (response.statusCode == 401 &&
        tunnelChallenge?.toLowerCase().contains('tunnel') == true) {
      throw Exception(
        'Dev Tunnel của API đang yêu cầu xác thực tunnel nên ứng dụng '
        'không thể đăng nhập. Hãy bật quyền truy cập Anonymous/Public cho '
        'tunnel hoặc dùng địa chỉ API đã triển khai công khai.',
      );
    }

    final message = data is Map ? data['message']?.toString() : null;

    throw Exception(message ?? 'Yêu cầu thất bại (mã ${response.statusCode})');
  }

  // Đăng nhập Email/Password qua Firebase
  // Backend chỉ nhận Firebase ID Token
  static Future<Map<String, dynamic>> login({required String idToken}) async {
    return _sendAuthRequest(
      endpoint: 'login',
      body: {'idToken': idToken},
      successCodes: [200],
    );
  }

  // Đăng nhập Google qua Firebase
  static Future<Map<String, dynamic>> googleSignIn({
    required String idToken,
  }) async {
    return _sendAuthRequest(
      endpoint: 'google-login',
      body: {'idToken': idToken},
      successCodes: [200],
    );
  }

  // Đăng ký học sinh tự do
  // Firebase tạo tài khoản trước, Backend tạo ACCOUNT trong SQLite
  static Future<Map<String, dynamic>> registerFreeStudent({
    required String fullName,
    required String idToken,
  }) async {
    return _sendAuthRequest(
      endpoint: 'register-free-student',
      body: {'fullName': fullName.trim(), 'idToken': idToken},
      successCodes: [200, 201],
    );
  }

  static Future<String?> getToken() async {
    return _storage.read(key: _tokenKey);
  }

  static Future<Map<String, dynamic>> getProfile() async {
    final token = await getToken();
    if (token == null || token.isEmpty) {
      throw Exception('Vui lòng đăng nhập trước');
    }

    final response = await http
        .get(
          Uri.parse('$baseUrl/api/admin/profile'),
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        )
        .timeout(const Duration(seconds: 15));

    dynamic data;
    if (response.bodyBytes.isNotEmpty) {
      try {
        data = jsonDecode(utf8.decode(response.bodyBytes));
      } on FormatException {
        throw Exception('Server trả dữ liệu hồ sơ không hợp lệ');
      }
    }

    if (response.statusCode == 200 && data is Map) {
      return Map<String, dynamic>.from(data);
    }

    final message = data is Map ? data['message']?.toString() : null;
    throw Exception(
      message ?? 'Không thể tải hồ sơ cá nhân (mã ${response.statusCode})',
    );
  }

  static Future<String?> logout() async {
    final warnings = <String>[];
    final token = await getToken();
    if (token != null && token.isNotEmpty) {
      try {
        await PushNotificationService.instance.unregisterDevice(token);
      } catch (error) {
        warnings.add('Không thể hủy đăng ký thông báo trên thiết bị: $error');
      }
    }
    try {
      await GoogleAuthService.signOut();
    } catch (error) {
      warnings.add('Không thể kết thúc phiên Firebase: $error');
    }
    await _storage.delete(key: _tokenKey);
    return warnings.isEmpty ? null : warnings.join(' ');
  }
}
