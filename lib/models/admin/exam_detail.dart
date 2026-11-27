class ExamDetail {
  final String examId;
  final String examName;
  final String? description;
  final int duration;
  final int totalQuestion;
  final String? subjectId;
  final List<ExamQuestionDetail> questions;

  ExamDetail({
    required this.examId,
    required this.examName,
    this.description,
    required this.duration,
    required this.totalQuestion,
    this.subjectId,
    required this.questions,
  });

  factory ExamDetail.fromJson(Map<String, dynamic> json) {
    return ExamDetail(
      examId: json['examId'] ?? '',
      examName: json['examName'] ?? '',
      description: json['description'],
      duration: json['duration'] ?? 0,
      totalQuestion: json['totalQuestion'] ?? 0,
      subjectId: json['subjectId'],
      questions: (json['questions'] as List? ?? [])
          .map((e) => ExamQuestionDetail.fromJson(e))
          .toList(),
    );
  }
}

class ExamQuestionDetail {
  final String questionId;
  final int questionOrder;
  final int? partNumber;
  final String questionContent;
  final String? questionType;
  final String? difficulty;
  final String? explanation;
  final String? imageSource;
  final String? imageAnswer;
  final List<AnswerDetail> answers;

  ExamQuestionDetail({
    required this.questionId,
    required this.questionOrder,
    this.partNumber,
    required this.questionContent,
    this.questionType,
    this.difficulty,
    this.explanation,
    this.imageSource,
    this.imageAnswer,
    required this.answers,
  });

  factory ExamQuestionDetail.fromJson(Map<String, dynamic> json) {
    return ExamQuestionDetail(
      questionId: json['questionId'] ?? '',
      questionOrder: json['questionOrder'] ?? 0,
      partNumber: json['partNumber'],
      questionContent: json['questionContent'] ?? '',
      questionType: json['questionType'],
      difficulty: json['difficulty'],
      explanation: json['explanation'],
      imageSource: json['imageSource'],
      imageAnswer: json['imageAnswer'],
      answers: (json['answers'] as List? ?? [])
          .map((e) => AnswerDetail.fromJson(e))
          .toList(),
    );
  }
}

class AnswerDetail {
  final String answerId;
  final String answerContent;
  final String answerLetter;
  final int? isCorrect;

  AnswerDetail({
    required this.answerId,
    required this.answerContent,
    required this.answerLetter,
    this.isCorrect,
  });

  factory AnswerDetail.fromJson(Map<String, dynamic> json) {
    return AnswerDetail(
      answerId: json['answerId'] ?? '',
      answerContent: json['answerContent'] ?? '',
      answerLetter: json['answerLetter'] ?? '',
      isCorrect: json['isCorrect'],
    );
  }
}