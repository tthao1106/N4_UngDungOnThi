
class Exam {
  final String examId;
  final String examName;
  final String? description;
  final int duration;
  final int totalQuestions;
  final String? scopeType;
  final String? schoolId;
  final String? accountId;
  final String? examType;
  final DateTime? createdDate;
  final int? status;
  final String? subjectId;

  Exam({
    required this.examId,
    required this.examName,
    this.description,
    required this.duration,
    required this.totalQuestions,
    this.scopeType,
    this.schoolId,
    this.accountId,
    this.examType,
    this.createdDate,
    this.status,
    this.subjectId,
  });

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      examId: json['examId'] ?? '',
      examName: json['examName'] ?? '',
      description: json['description'],
      duration: json['duration'] ?? 0,
      totalQuestions: json['totalQuestions'] ?? 0,
      scopeType: json['scopeType'],
      schoolId: json['schoolId'],
      accountId: json['accountId'],
      examType: json['examType'],
      createdDate: json['createdDate'] != null
          ? DateTime.parse(json['createdDate'])
          : null,
      status: json['status'],
      subjectId: json['subjectId'],
    );
  }
}
