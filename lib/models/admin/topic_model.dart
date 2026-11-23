
class TopicModel {
  final String topicId;
  final String topicName;
  final String subjectId;
  final String? description;
  final int questionCount;

  TopicModel({
    required this.topicId,
    required this.topicName,
    required this.subjectId,
    this.description,
    this.questionCount = 0,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      topicId: json['topicId']?.toString() ?? '',
      topicName: json['topicName']?.toString() ?? '',
      subjectId: json['subjectId']?.toString() ?? '',
      description: json['description']?.toString(),
      questionCount: json['questionCount'] is int
          ? json['questionCount']
          : int.tryParse(json['questionCount']?.toString() ?? '') ?? 0,
    );
  }
}
