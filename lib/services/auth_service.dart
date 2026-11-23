import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static String baseUrl = 'https://bjn18zg9-5270.asse.devtunnels.ms';

  static const _tokenKey = 'jwt_token';

  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final http.Response response;
    try {
      response = await http
          .post(
            Uri.parse('$baseUrl/api/admin/Auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'email': email.trim(), 'password': password}),
          )
          .timeout(const Duration(seconds: 15));
    } catch (e) {
      throw Exception('Không kết nối được máy chủ: $e');
    }

    debugPrint('LOGIN ${response.statusCode}: "${response.body}"');

    dynamic data;
    if (response.body.trim().isNotEmpty) {
      try {
        data = jsonDecode(response.body);
      } catch (_) {
        throw Exception(
          'Server trả dữ liệu không phải JSON (mã ${response.statusCode})',
        );
      }
    }

    if (response.statusCode == 200 && data is Map) {
      final token = data['token'];
      if (token == null || token.toString().isEmpty) {
        throw Exception('API không trả về JWT Token');
      }
      await _storage.write(key: _tokenKey, value: token.toString());
      return Map<String, dynamic>.from(data);
    }

    final message = data is Map ? data['message']?.toString() : null;
    throw Exception(
      message ?? 'Đăng nhập thất bại (mã ${response.statusCode})',
    );
  }

  static Future<Map<String, dynamic>> registerFreeStudent({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
  }) async
  {
    final http.Response response;
    try
    {
      response = await http.post(Uri.parse('$baseUrl/api/admin/Auth/register-free-student'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'fullName': fullName.trim(),
        'email': email.trim(),
        'password': password,
        'confirmPassword': confirmPassword,
      }),
      ).timeout(const Duration(seconds: 15));
    }
    catch(e)
    {
      throw Exception("Không kết nối được với máy chủ: $e");
    }
     debugPrint(
      'REGISTER ${response.statusCode}: "${response.body}"',
    );
    dynamic data;
    if(response.body.trim().isNotEmpty)
    {
      try 
      {
        data = jsonDecode(response.body);
      }
      catch(_)
      {
        throw Exception("Server trả về dữ liệu không phải JSON, vui lòng liên hệ quản trị viên" '(mã ${response.statusCode})');
      }
    }

    if(response.statusCode == 201 && data is Map)
    {
      return Map<String, dynamic>.from(data);
    }
    final message = data is Map?data['message']?.toString():null;
    throw Exception(message ?? 'Đăng ký thất bại (mã ${response.statusCode})');
  }

  static Future<Map<String,dynamic>> googleSignIn({
    required String idToken,
  }) async 
  {
    final response = await http.post(Uri.parse('$baseUrl/api/admin/Auth/google-login'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'idToken': idToken,
    }));

    final data = jsonDecode(response.body);
    if(response.statusCode==200)
    {
      final token = data['token'];
      if(token== null || token.toString().isEmpty)
      {
        throw Exception('API không trả về JWT');
      }
      await _storage.write(key: _tokenKey, value: token.toString());
      return data;
    }
    throw Exception(
      data['message']??'Đăng nhập Google thất bại',
    );
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  static Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
  }


}
