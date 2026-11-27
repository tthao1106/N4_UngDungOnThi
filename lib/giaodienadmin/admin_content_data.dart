import 'dart:typed_data';

import 'package:ungdungonthi/api/api_service.dart';

class AdminSubject {
  const AdminSubject({
    required this.id,
    required this.name,
    required this.status,
    required this.topicCount,
    required this.questionCount,
  });

  final String id;
  final String name;
  final int status;
  final int topicCount;
  final int questionCount;

  factory AdminSubject.fromJson(Map<String, dynamic> json) => AdminSubject(
    id: _string(json, 'subjectId', 'SubjectId'),
    name: _string(json, 'subjectName', 'SubjectName'),
    status: _integer(json, 'status', 'Status'),
    topicCount: _integer(json, 'topicCount', 'TopicCount'),
    questionCount: _integer(json, 'questionCount', 'QuestionCount'),
  );

  AdminSubject withCounts({
    required int topicCount,
    required int questionCount,
  }) => AdminSubject(
    id: id,
    name: name,
    status: status,
    topicCount: topicCount,
    questionCount: questionCount,
  );
}

class AdminSchoolOption {
  const AdminSchoolOption({
    required this.id,
    required this.name,
    required this.status,
  });

  final String id;
  final String name;
  final int status;

  factory AdminSchoolOption.fromJson(Map<String, dynamic> json) =>
      AdminSchoolOption(
        id: _string(json, 'schoolId', 'SchoolId'),
        name: _string(json, 'schoolName', 'SchoolName'),
        status: _integer(json, 'status', 'Status'),
      );
}

class AdminTopic {
  const AdminTopic({
    required this.id,
    required this.name,
    required this.subjectId,
    required this.subjectName,
    required this.description,
    required this.status,
    required this.questionCount,
  });

  final String id;
  final String name;
  final String subjectId;
  final String subjectName;
  final String description;
  final int status;
  final int questionCount;

  factory AdminTopic.fromJson(Map<String, dynamic> json) => AdminTopic(
    id: _string(json, 'topicId', 'TopicId'),
    name: _string(json, 'topicName', 'TopicName'),
    subjectId: _string(json, 'subjectId', 'SubjectId'),
    subjectName: _string(json, 'subjectName', 'SubjectName'),
    description: _string(json, 'description', 'Description'),
    status: _integer(json, 'status', 'Status'),
    questionCount: _integer(json, 'questionCount', 'QuestionCount'),
  );
}

class AdminAnswer {
  const AdminAnswer({
    required this.id,
    required this.content,
    required this.letter,
    required this.isCorrect,
  });

  final String id;
  final String content;
  final String letter;
  final bool isCorrect;

  factory AdminAnswer.fromJson(Map<String, dynamic> json) => AdminAnswer(
    id: _string(json, 'answerId', 'AnswerId'),
    content: _string(json, 'answerContent', 'AnswerContent'),
    letter: _string(json, 'answerLetter', 'AnswerLetter'),
    isCorrect: _boolean(json, 'isCorrect', 'IsCorrect'),
  );
}

class AdminQuestion {
  const AdminQuestion({
    required this.id,
    required this.content,
    required this.questionTypeCode,
    required this.difficulty,
    required this.scopeType,
    required this.explanation,
    required this.topicId,
    required this.topicName,
    required this.subjectId,
    required this.subjectName,
    required this.imageSource,
    required this.answers,
  });

  final String id;
  final String content;
  final String questionTypeCode;
  final String difficulty;
  final String scopeType;
  final String explanation;
  final String topicId;
  final String topicName;
  final String subjectId;
  final String subjectName;
  final String imageSource;
  final List<AdminAnswer> answers;

  bool get _isLiterature =>
      subjectId.trim().toUpperCase() == 'SUB_LIT' ||
      subjectName.toLowerCase().contains('ngữ văn') ||
      subjectName.trim().toLowerCase() == 'văn';

  String get questionType {
    final typeCode = questionTypeCode.trim().toUpperCase();
    if (_isLiterature) {
      if (typeCode == 'LITERATURE_READING') return 'Đọc hiểu';
      if (typeCode == 'LITERATURE_WRITING') return 'Viết';

      final normalizedContent = content.trimLeft().toLowerCase();
      if (normalizedContent.startsWith('viết') ||
          normalizedContent.startsWith('ii. làm văn') ||
          normalizedContent.startsWith('làm văn')) {
        return 'Viết';
      }
      if (normalizedContent.startsWith('đọc hiểu') ||
          normalizedContent.startsWith('i. đọc hiểu')) {
        return 'Đọc hiểu';
      }
      if (typeCode.isEmpty ||
          typeCode == 'MULTIPLE_CHOICE' ||
          typeCode == 'TRUE_FALSE' ||
          typeCode == 'SHORT_ANSWER') {
        return 'Đọc hiểu';
      }
      return 'Chưa phân loại';
    }

    switch (typeCode) {
      case 'MULTIPLE_CHOICE':
        return 'Nhiều lựa chọn';
      case 'TRUE_FALSE':
        return 'Đúng sai';
      case 'SHORT_ANSWER':
        return 'Trả lời ngắn';
      case 'LITERATURE_READING':
        return 'Đọc hiểu';
      case 'LITERATURE_WRITING':
        return 'Viết';
    }
    if (typeCode.isNotEmpty) return 'Chưa phân loại';
    if (content.startsWith('Đọc hiểu\n')) return 'Đọc hiểu';
    if (content.startsWith('Viết\n')) return 'Viết';
    if (answers.length == 1) return 'Trả lời ngắn';
    final correctCount = answers.where((answer) => answer.isCorrect).length;
    if (answers.length >= 2 && correctCount == 1) {
      return 'Nhiều lựa chọn';
    }
    if (answers.length == 4) return 'Đúng sai';
    return 'Chưa phân loại';
  }

  factory AdminQuestion.fromJson(Map<String, dynamic> json) {
    final rawAnswers = _value(json, 'answers', 'Answers');
    final answers = rawAnswers is List
        ? rawAnswers
              .whereType<Map<String, dynamic>>()
              .map(AdminAnswer.fromJson)
              .toList()
        : <AdminAnswer>[];
    return AdminQuestion(
      id: _string(json, 'questionId', 'QuestionId'),
      content: _string(json, 'questionContent', 'QuestionContent'),
      questionTypeCode: _string(json, 'questionType', 'QuestionType'),
      difficulty: _string(json, 'difficulty', 'Difficulty'),
      scopeType: _string(json, 'scopeType', 'ScopeType'),
      explanation: _string(json, 'explanation', 'Explanation'),
      topicId: _string(json, 'topicId', 'TopicId'),
      topicName: _string(json, 'topicName', 'TopicName'),
      subjectId: _string(json, 'subjectId', 'SubjectId'),
      subjectName: _string(json, 'subjectName', 'SubjectName'),
      imageSource: _string(json, 'imageSource', 'ImageSource'),
      answers: answers,
    );
  }
}

class AdminMaterial {
  const AdminMaterial({
    required this.id,
    required this.name,
    required this.description,
    required this.filePath,
    required this.updatedDate,
    required this.schoolId,
    required this.schoolName,
    required this.scopeType,
  });

  final String id;
  final String name;
  final String description;
  final String filePath;
  final DateTime? updatedDate;
  final String schoolId;
  final String schoolName;
  final String scopeType;

  String get fileExtension {
    final path = filePath.toLowerCase().split('?').first.replaceAll('\\', '/');
    final name = path.split('/').last;
    final dotIndex = name.lastIndexOf('.');
    return dotIndex < 0 ? '' : name.substring(dotIndex + 1);
  }

  String get fileType {
    return switch (fileExtension) {
      'pdf' => 'PDF',
      'mp4' || 'mov' => 'Video',
      'doc' || 'docx' || 'txt' => 'Tài liệu',
      _ => fileExtension.isEmpty ? 'Tài liệu' : fileExtension.toUpperCase(),
    };
  }

  factory AdminMaterial.fromJson(Map<String, dynamic> json) {
    final dateValue = _value(json, 'updatedDate', 'UpdatedDate');
    return AdminMaterial(
      id: _string(json, 'materialId', 'MaterialId'),
      name: _string(json, 'materialName', 'MaterialName'),
      description: _string(json, 'description', 'Description'),
      filePath: _string(json, 'filePath', 'FilePath'),
      updatedDate: dateValue == null ? null : DateTime.tryParse('$dateValue'),
      schoolId: _string(json, 'schoolId', 'SchoolId'),
      schoolName: _string(json, 'schoolName', 'SchoolName'),
      scopeType: _string(json, 'scopeType', 'ScopeType'),
    );
  }
}

class AdminProfile {
  const AdminProfile({
    required this.accountId,
    required this.fullName,
    required this.email,
    required this.avatar,
    required this.roleName,
    required this.schoolName,
    required this.subjectName,
  });

  final String accountId;
  final String fullName;
  final String email;
  final String avatar;
  final String roleName;
  final String schoolName;
  final String subjectName;

  String get roleLabel => switch (roleName.toUpperCase()) {
    'ADMIN' => 'Quản trị viên',
    'TEACHER' => 'Giáo viên',
    'HEAD_OF_SUBJECT' => 'Trưởng bộ môn',
    'STUDENT' => 'Học sinh',
    _ => roleName,
  };

  factory AdminProfile.fromJson(Map<String, dynamic> json) => AdminProfile(
    accountId: _string(json, 'accountId', 'AccountId'),
    fullName: _string(json, 'fullName', 'FullName'),
    email: _string(json, 'email', 'Email'),
    avatar: _string(json, 'avatar', 'Avatar'),
    roleName: _string(json, 'roleName', 'RoleName'),
    schoolName: _string(json, 'schoolName', 'SchoolName'),
    subjectName: _string(json, 'subjectName', 'SubjectName'),
  );
}

class AdminActivity {
  const AdminActivity({
    required this.id,
    required this.action,
    required this.table,
    required this.time,
  });

  final String id;
  final String action;
  final String table;
  final DateTime? time;

  factory AdminActivity.fromJson(Map<String, dynamic> json) {
    final time = _value(json, 'actionTime', 'ActionTime');
    return AdminActivity(
      id: _string(json, 'logId', 'LogId'),
      action: _string(json, 'action', 'Action'),
      table: _string(json, 'affectedTable', 'AffectedTable'),
      time: _parseApiDateTime(time),
    );
  }
}

class AdminContentRepository {
  static Future<List<AdminSubject>> subjects() async {
    final subjects = await _list('/api/Admin/subjects', AdminSubject.fromJson);
    final topics = await AdminContentRepository.topics();
    return subjects.map((subject) {
      final subjectTopics = topics
          .where((topic) => topic.subjectId == subject.id)
          .toList();
      return subject.withCounts(
        topicCount: subjectTopics.length,
        questionCount: subjectTopics.fold(
          0,
          (total, topic) => total + topic.questionCount,
        ),
      );
    }).toList();
  }

  static Future<List<AdminTopic>> topics({String? subjectId}) async => _list(
    '/api/Admin/topics',
    AdminTopic.fromJson,
    query: {'subjectId': subjectId},
  );

  static Future<List<AdminSchoolOption>> schools() async =>
      _list('/api/Admin/schools', AdminSchoolOption.fromJson);

  static Future<List<AdminQuestion>> questions({
    String? topicId,
    String? subjectId,
    String? difficulty,
    String? search,
  }) async => _list(
    '/api/Admin/questions',
    AdminQuestion.fromJson,
    query: {
      'topicId': topicId,
      'subjectId': subjectId,
      'difficulty': difficulty,
      'search': search,
    },
  );

  static Future<void> createTopic(Map<String, dynamic> body) async {
    await ApiService.post('/api/Admin/topics', body);
  }

  static Future<void> updateTopic(String id, Map<String, dynamic> body) async {
    await ApiService.put('/api/Admin/topics/${Uri.encodeComponent(id)}', body);
  }

  static Future<void> deleteTopic(String id) async {
    await ApiService.delete(
      '/api/Admin/topics/${Uri.encodeComponent(id)}/permanent',
    );
  }

  static Future<String> createQuestion(Map<String, dynamic> body) async {
    final response = await ApiService.post('/api/Admin/questions', body);
    if (response is! Map<String, dynamic>) {
      throw const FormatException('API không trả về mã câu hỏi mới.');
    }
    final id = response['questionId'] ?? response['QuestionId'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('API không trả về mã câu hỏi hợp lệ.');
    }
    return id;
  }

  static Future<void> updateQuestion(
    String id,
    Map<String, dynamic> body,
  ) async {
    await ApiService.put(
      '/api/Admin/questions/${Uri.encodeComponent(id)}',
      body,
    );
  }

  static Future<void> deleteQuestion(String id) async {
    await ApiService.delete('/api/Admin/questions/${Uri.encodeComponent(id)}');
  }

  static Future<List<AdminMaterial>> materials({String? search}) async => _list(
    '/api/Admin/materials',
    AdminMaterial.fromJson,
    query: {'search': search},
  );

  static Uri materialUri(String filePath) => ApiService.resolveUri(filePath);

  static Future<Uint8List> materialBytes(AdminMaterial material) =>
      ApiService.getBytes(material.filePath);

  static Future<void> createMaterial(Map<String, dynamic> body) async {
    await ApiService.post('/api/Admin/materials', body);
  }

  static Future<String> uploadMaterialFile(
    Uint8List bytes,
    String filename,
  ) async {
    final response = await ApiService.uploadFile(
      '/api/Admin/materials/upload',
      bytes,
      filename,
    );
    if (response is! Map<String, dynamic> ||
        response['filePath'] is! String ||
        (response['filePath'] as String).isEmpty) {
      throw const FormatException('API không trả về đường dẫn tệp hợp lệ.');
    }
    return response['filePath'] as String;
  }

  static Future<void> updateMaterial(
    String id,
    Map<String, dynamic> body,
  ) async {
    await ApiService.put(
      '/api/Admin/materials/${Uri.encodeComponent(id)}',
      body,
    );
  }

  static Future<void> deleteMaterial(String id) async {
    await ApiService.delete('/api/Admin/materials/${Uri.encodeComponent(id)}');
  }

  static Future<AdminProfile> profile() async =>
      AdminProfile.fromJson(await _map('/api/Admin/profile'));

  static Future<AdminProfile> updateProfile(Map<String, dynamic> body) async =>
      AdminProfile.fromJson(
        await _map('/api/Admin/profile', method: 'PUT', body: body),
      );

  static Future<void> changePassword(Map<String, dynamic> body) async {
    await ApiService.post('/api/Admin/profile/password', body);
  }

  static Future<List<AdminActivity>> activity() async {
    final activities = await _list(
      '/api/Admin/profile/activity',
      AdminActivity.fromJson,
    );
    activities.sort((a, b) {
      if (a.time == null) return b.time == null ? 0 : 1;
      if (b.time == null) return -1;
      return b.time!.compareTo(a.time!);
    });
    return activities;
  }

  static Future<List<T>> _list<T>(
    String path,
    T Function(Map<String, dynamic>) parse, {
    Map<String, String?>? query,
  }) async {
    final response = await ApiService.get(path, query: query);
    if (response is! List) {
      throw const FormatException('API trả về danh sách không hợp lệ.');
    }
    return response.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Một mục dữ liệu API không hợp lệ.');
      }
      return parse(item);
    }).toList();
  }

  static Future<Map<String, dynamic>> _map(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
  }) async {
    final dynamic response = switch (method) {
      'PUT' => await ApiService.put(path, body ?? const {}),
      _ => await ApiService.get(path),
    };
    if (response is! Map<String, dynamic>) {
      throw const FormatException('API trả về thông tin không hợp lệ.');
    }
    return response;
  }
}

class AdminContentDraft {
  static AdminSubject? subject;
  static AdminTopic? topic;
  static AdminQuestion? question;
  static AdminMaterial? material;
  static String? difficulty;
}

Object? _value(Map<String, dynamic> json, String camel, String pascal) =>
    json[camel] ?? json[pascal];

DateTime? _parseApiDateTime(Object? value) {
  if (value == null) return null;
  final raw = value.toString().trim();
  final parsed = DateTime.tryParse(raw);
  if (parsed == null) return null;

  final hasTimeZone = RegExp(r'(?:[zZ]|[+-]\d{2}:?\d{2})$').hasMatch(raw);
  if (hasTimeZone) return parsed;

  // API timestamps without an offset are UTC; DateTime.parse treats them as local.
  return DateTime.utc(
    parsed.year,
    parsed.month,
    parsed.day,
    parsed.hour,
    parsed.minute,
    parsed.second,
    parsed.millisecond,
    parsed.microsecond,
  );
}

String _string(Map<String, dynamic> json, String camel, String pascal) {
  final value = _value(json, camel, pascal);
  return value == null ? '' : '$value';
}

int _integer(Map<String, dynamic> json, String camel, String pascal) {
  final value = _value(json, camel, pascal);
  return value is num ? value.toInt() : int.tryParse('$value') ?? 0;
}

bool _boolean(Map<String, dynamic> json, String camel, String pascal) {
  final value = _value(json, camel, pascal);
  return value == true || value == 1 || value == '1';
}
