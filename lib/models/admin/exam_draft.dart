
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi.dart';

class ExamDraft {
  String examName;
  String subjectName;
  String? subjectId;
  String examType;
  int duration;
  String description;

  // Cấu trúc đề Toán
  int multipleChoiceCount;
  int trueFalseCount;
  int shortAnswerCount;

  // Danh sách câu hỏi đã chọn
  final List<ExamDraftQuestion> questions;

  ExamDraft({
    this.examName = '',
    this.subjectName = 'Toán',
    this.subjectId,
    this.examType = 'SYSTEM',
    this.duration = 90,
    this.description = '',
    this.multipleChoiceCount = 12,
    this.trueFalseCount = 4,
    this.shortAnswerCount = 6,
    List<ExamDraftQuestion>? questions,
  }) : questions = questions ?? [];

  // =========================
  // CẤU TRÚC ĐỀ TOÁN
  // =========================

  int get totalQuestions =>
      multipleChoiceCount + trueFalseCount + shortAnswerCount;

  int get selectedMultipleChoice =>
      questions.where((q) => q.partNumber == 1).length;

  int get selectedTrueFalse =>
      questions.where((q) => q.partNumber == 2).length;

  int get selectedShortAnswer =>
      questions.where((q) => q.partNumber == 3).length;

  bool get isMathComplete =>
      selectedMultipleChoice == multipleChoiceCount &&
      selectedTrueFalse == trueFalseCount &&
      selectedShortAnswer == shortAnswerCount;

  // =========================
  // CẤU TRÚC ĐỀ NGỮ VĂN
  // =========================

  // Phần I: 1 bài Đọc hiểu
  int get selectedReading =>
      questions.where((q) => q.partNumber == 1).length;

  // Phần II: 1 câu Nghị luận xã hội
  int get selectedSocialEssay =>
      questions.where((q) => q.partNumber == 2).length;

  // Phần II: 1 câu Nghị luận văn học
  int get selectedLiteratureEssay =>
      questions.where((q) => q.partNumber == 3).length;

  int get literatureTotalQuestions =>
      selectedReading + selectedSocialEssay + selectedLiteratureEssay;

  bool get isLiteratureComplete =>
      selectedReading == 1 &&
      selectedSocialEssay == 1 &&
      selectedLiteratureEssay == 1;

  // Nhận diện đề Ngữ văn theo tên môn
  bool get isLiterature =>
      subjectName.trim().toLowerCase() == 'ngữ văn';

  // =========================
  // THAO TÁC VỚI DANH SÁCH CÂU HỎI
  // =========================

  void replacePartQuestions(
    int partNumber,
    List<ExamDraftQuestion> selectedQuestions,
  ) {
    questions.removeWhere((q) => q.partNumber == partNumber);
    questions.addAll(selectedQuestions);
  }

  void clearPartQuestions(int partNumber) {
    questions.removeWhere((q) => q.partNumber == partNumber);
  }
}

class ExamDraftQuestion {
  final String questionId;
  final int partNumber;
  int questionOrder;

  ExamDraftQuestion({
    required this.questionId,
    required this.partNumber,
    required this.questionOrder,
  });
}
