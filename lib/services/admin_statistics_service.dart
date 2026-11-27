
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AdminStatisticsService {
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

  // Headers
  static Future<Map<String, String>> _getHeaders() async {
    final token = await _getToken();

    return {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
  }

  // Xử lý lỗi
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
      case 401:
        return 'Phiên đăng nhập không hợp lệ';
      case 403:
        return 'Bạn không có quyền xem thống kê';
      default:
        return 'Lỗi máy chủ (${response.statusCode})';
    }
  }

  // ==========================================
  // 1. LẤY THỐNG KÊ TỔNG QUAN
  // ==========================================

  static Future<Map<String, dynamic>> getOverview() async {
    final uri = Uri.parse(
      '$baseUrl/api/admin/statistics/overview',
    );

    final response = await http.get(
      uri,
      headers: await _getHeaders(),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      return Map<String, dynamic>.from(decoded);
    }

    throw Exception(_getErrorMessage(response));
  }
}
