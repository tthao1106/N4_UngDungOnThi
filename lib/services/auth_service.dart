import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static String baseUrl = 'http://10.0.2.2:5270';
  
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response  = await http.post(
        Uri.parse('$baseUrl/api/Auth/login'),
        headers: {'Content-Type': 'application/json',
        'Accept': 'application/json'},
        body: jsonEncode({'email': email.trim(), 'password': password}),
      ).timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body);
      if(response.statusCode == 200) {
        final token = data['token'];
        if(token==null || token.toString().isEmpty)
        {
          throw Exception('API không trả về JWT Token');
        }
        await _storage.write(key: 'jwt_token', value: token.toString());
        return Map<String, dynamic>.from(data);
      } 
      final message = data is Map?data['message']?.toString(): null;  
      throw Exception(message ?? 'Đăng nhập thất bại');
    }
    catch(e)
    {
      if(e is Exception) rethrow;
        throw Exception('Đăng nhập thất bại: ${e.toString()}');
    }
  }
  static Future<String?> getToken() async {
    return await _storage.read(key: 'access_token');
  }

  static Future<void> logout() async {
    await _storage.delete(key: 'access_token');
  }
}