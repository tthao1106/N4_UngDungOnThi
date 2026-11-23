class AdminExam{
  final String examId;
  final String examName;
  final String? description;
  final int duration;
  final int totalQuestion;
  final String scopeType;
  final String? schoolId;
  final String? accountId;
  final String examType;
  final DateTime? createdDate;
  final int status;
  final String? subjectId;

  AdminExam({
    required this.examId,
    required this.examName,
    this.description,
    required this.duration,
    required this.totalQuestion,
    required this.scopeType,
    this.schoolId,
    this.accountId,
    required this.examType,
    this.createdDate,
    required this.status,
    this.subjectId
  });

  factory AdminExam.fromJson(Map<String,dynamic> json)
  {
    return AdminExam(examId: json['examId'],
     examName: json['examName'],
     description: json['description'],
     duration: json['duration'],
     totalQuestion: json['totalQuestion'],
     scopeType: json['scopeType'],
     schoolId: json['schoolId'],
     accountId: json['accountId'],
     examType: json['examType'],
     createdDate: json['createdDate'] != null?
      DateTime.parse(json['createdDate'].toString()):null,
     status: json['status'],
     subjectId: json['subjectId']
     );
  }
}