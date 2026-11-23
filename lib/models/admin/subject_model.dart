class SubjectModel {
  final String subjectId;
  final String subjectName;

  SubjectModel({
    required this.subjectId,
    required this.subjectName,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      subjectId: json['subjectId']?.toString() ?? '',
      subjectName: json['subjectName']?.toString() ?? '',
    );
  }
}