
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'package:ungdungonthi/models/admin/topic_model.dart';

class AdminTopicService {
  static const String baseUrl =
      'https://9pvnn53h-5270.asse.devtunnels.ms';

  static const FlutterSecureStorage _storage =
      FlutterSecureStorage();

  static Future<List<TopicModel>> getTopics({
    required String subjectId,
  }) async {
    final token = await _storage.read(key: 'jwt_token');

    if (token == null || token.isEmpty) {
      throw Exception(
        'Bạn chưa đăng nhập hoặc phiên đăng nhập đã hết hạn',
      );
    }

    final uri = Uri.parse('$baseUrl/api/admin/Topic').replace(
      queryParameters: {
        'subjectId': subjectId,
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      // API hiện tại trả về trực tiếp một danh sách JSON.
      final List<dynamic> data =
          decoded is List ? decoded : decoded['data'];

      return data
          .map((item) => TopicModel.fromJson(item))
          .toList();
    } else if (response.statusCode == 401) {
      throw Exception('Phiên đăng nhập không hợp lệ');
    } else if (response.statusCode == 403) {
      throw Exception('Bạn không có quyền xem danh sách chuyên đề');
    } else {
      throw Exception(
        'Không thể lấy danh sách chuyên đề: '
        '${response.statusCode}\n${response.body}',
      );
    }
  }
}
