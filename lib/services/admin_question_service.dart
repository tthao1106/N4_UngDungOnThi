import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'package:ungdungonthi/models/admin/question_model.dart';

class AdminQuestionService {
  // Dùng cùng địa chỉ backend với AuthService
  static const String baseUrl = 'https://9pvnn53h-5270.asse.devtunnels.ms';

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  // Lấy danh sách câu hỏi

  static Future<List<QuestionModel>> getQuestions({
    String? subjectId,
    String? topicId,
    int? partNumber,
    String? difficulty,
    String? search,
    String? questionType,
    bool onlyUnused = false,
  }) async {
    final token = await _storage.read(key: 'jwt_token');

    if (token == null || token.isEmpty) {
      throw Exception('Bạn chưa đăng nhập hoặc phiên đăng nhập đã hết hạn');
    }

    final queryParameters = <String, String>{};
    if (questionType != null && questionType.isNotEmpty) {
      queryParameters['questionType'] = questionType;
    }

    if (subjectId != null && subjectId.isNotEmpty) {
      queryParameters['subjectId'] = subjectId;
    }

    if (topicId != null && topicId.isNotEmpty) {
      queryParameters['topicId'] = topicId;
    }

    if (partNumber != null) {
      queryParameters['partNumber'] = partNumber.toString();
    }

    if (difficulty != null && difficulty != 'Tất cả') {
      queryParameters['difficulty'] = difficulty;
    }

    if (search != null && search.trim().isNotEmpty) {
      queryParameters['search'] = search.trim();
    }

    // Lọc theo loại câu hỏi
    if (questionType != null && questionType.isNotEmpty) {
      queryParameters['questionType'] = questionType;
    }

    queryParameters['onlyUnused'] = onlyUnused.toString();

    final uri = Uri.parse(
      '$baseUrl/api/admin/Question',
    ).replace(queryParameters: queryParameters);

    final response = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));

      final List<dynamic> data = decoded['data'];

      return data.map((item) => QuestionModel.fromJson(item)).toList();
    } else if (response.statusCode == 401) {
      throw Exception('Phiên đăng nhập không hợp lệ');
    } else if (response.statusCode == 403) {
      throw Exception('Bạn không có quyền truy cập danh sách câu hỏi');
    } else {
      throw Exception(
        'Không thể lấy danh sách câu hỏi: ${response.statusCode}\n'
        '${response.body}',
      );
    }
  }
}
