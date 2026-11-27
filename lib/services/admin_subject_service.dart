import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ungdungonthi/models/admin/subject_model.dart';
import 'package:ungdungonthi/services/auth_service.dart';

class AdminSubjectService {
  static const String baseUrl =
      "https://9pvnn53h-5270.asse.devtunnels.ms";

  static Future<List<SubjectModel>> getSubjects() async {
    final token = await AuthService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception("Vui lòng đăng nhập trước");
    }

    final url = Uri.parse('$baseUrl/api/admin/Subject');

    final response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));

      final List<dynamic> data =
          decoded is List ? decoded : decoded['data'];

      return data
          .map((item) => SubjectModel.fromJson(item))
          .where((subject) =>
              subject.subjectId.isNotEmpty &&
              subject.subjectName.isNotEmpty)
          .toList();
    }

    throw Exception(
      'Không thể tải danh sách môn học: ${response.statusCode}\n${response.body}',
    );
  }
}