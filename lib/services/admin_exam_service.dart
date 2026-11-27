
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/admin/admin_exam.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';
import 'package:ungdungonthi/services/auth_service.dart';
import 'package:ungdungonthi/models/admin/exam_detail.dart';

class AdminExamService {
  final String baseUrl = "https://9pvnn53h-5270.asse.devtunnels.ms";

  Future<List<AdminExam>> getAllExams() async {
    final token = await AuthService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception("Vui lòng đăng nhập trước khi sử dụng ứng dụng");
    }

    final url = Uri.parse('$baseUrl/api/admin/Exam');

    final response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => AdminExam.fromJson(item)).toList();
    } else {
      throw Exception(
        "Không thể tải danh sách đề thi: ${response.statusCode}",
      );
    }
  }

  // Tạo đề thi chính thức
  
Future<Map<String, dynamic>> createExam(ExamDraft draft) async {
  final token = await AuthService.getToken();

  if (token == null || token.isEmpty) {
    throw Exception("Vui lòng đăng nhập trước khi sử dụng ứng dụng");
  }

  if (draft.examName.trim().isEmpty) {
    throw Exception("Vui lòng nhập tên đề thi");
  }

  if (draft.subjectId == null || draft.subjectId!.isEmpty) {
    throw Exception("Vui lòng chọn môn học");
  }

  if (draft.questions.isEmpty) {
    throw Exception("Đề thi chưa có câu hỏi");
  }

  final url = Uri.parse('$baseUrl/api/admin/Exam');

  final body = {
    "ExamName": draft.examName.trim(),
    "Description": draft.description,
    "Duration": draft.duration,
    "SubjectId": draft.subjectId,
    "ExamType": draft.examType,
    "Questions": draft.questions.asMap().entries.map((entry) {
      final question = entry.value;

      return {
        "QuestionId": question.questionId,
        "QuestionOrder": entry.key + 1,
        "PartNumber": question.partNumber,
      };
    }).toList(),
  };

  final response = await http.post(
    url,
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode(body),
  );

  final responseData = response.body.isNotEmpty
      ? jsonDecode(response.body)
      : <String, dynamic>{};

  if (response.statusCode == 201 || response.statusCode == 200) {
    return Map<String, dynamic>.from(responseData);
  }

  throw Exception(
    responseData['message']?.toString() ??
        "Không thể tạo đề thi: ${response.statusCode}\n${response.body}",
  );
}

Future<void> deleteExam(String examId) async {
  final token = await AuthService.getToken();

  if (token == null || token.isEmpty) {
    throw Exception("Vui lòng đăng nhập trước khi sử dụng ứng dụng");
  }

  final url = Uri.parse('$baseUrl/api/admin/Exam/$examId');

  final response = await http.delete(
    url,
    headers: {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
  );

  if (response.statusCode == 200) {
    return;
  }

  String errorMessage = response.body;

  try {
    final decoded = jsonDecode(response.body);

    if (decoded is Map<String, dynamic>) {
      errorMessage = decoded['message']?.toString() ??
          decoded['title']?.toString() ??
          response.body;
    }
  } catch (_) {
  }

  throw Exception(
    'HTTP ${response.statusCode}: $errorMessage',
  );
}

Future<ExamDetail> getExamById(String examId) async 
{
  final token = await AuthService.getToken();
  if(token == null || token.isEmpty)
  {
    throw Exception("Vui lòng đăng nhập trước khi sử dụng");
  }
  final url = Uri.parse(
    '$baseUrl/api/admin/Exam/${Uri.encodeComponent(examId)}',
  );
  final response = await http.get(
    url, headers: 
    {'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    }
  );
  if(response.statusCode == 200)
  {
    final Map<String, dynamic> data = jsonDecode(response.body);
    return ExamDetail.fromJson(data);
  }
  String errorMessage = response.body;
  try {
    final decoded = jsonDecode(response.body);

    if (decoded is Map<String, dynamic>) {
      errorMessage = decoded['message']?.toString() ??
          decoded['title']?.toString() ??
          response.body;
    }
  }
  catch(_){}
  throw Exception(
    'Không thể tải chi tiết đề thi: HTTP ${response.statusCode}: $errorMessage',
  );
}

}
