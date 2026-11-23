
class QuestionModel {
  final String questionId;
  final String questionContent;
  final String? questionType;
  final String? difficulty;
  final String? topicId;
  final String? topicName;
  final String? subjectId;
  final String? imageSource;
  final bool isUsed;

  QuestionModel({
    required this.questionId,
    required this.questionContent,
    this.questionType,
    this.difficulty,
    this.topicId,
    this.topicName,
    this.subjectId,
    this.imageSource,
    required this.isUsed,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      questionId: json['questionId'] ?? '',
      questionContent: json['questionContent'] ?? '',
      questionType: json['questionType'],
      difficulty: json['difficulty'],
      topicId: json['topicId'],
      topicName: json['topicName'],
      subjectId: json['subjectId'],
      imageSource: json['imageSource'],
      isUsed: json['isUsed'] ?? false,
    );
  }
}
