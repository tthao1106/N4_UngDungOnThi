import 'package:ungdungonthi/main/QuanLyData.dart';

/// Bản nháp đề thi đang soạn, dùng chung cho 3 bước: Thông tin -> Chọn câu hỏi (thủ công/tự động) -> Xem lại.
class ExamDraft {
  static String? examId; // != null khi đang sửa 1 đề đã có (Nháp / Từ chối)
  static String name = '';
  static String description = '';
  static int duration = 45;
  static String examType = 'Luyện tập';
  static int target = 20; // số câu dự kiến
  static final Map<String, CauHoi> questions = {}; // giữ thứ tự chọn

  static void reset() {
    examId = null;
    name = '';
    description = '';
    duration = 45;
    examType = 'Luyện tập';
    target = 20;
    questions.clear();
  }

  static void nap(DeThi d) {
    reset();
    examId = d.id;
    name = d.name;
    description = d.description;
    duration = d.duration;
    examType = d.examType;
    target = d.questionIds.length;
    for (final q in QuanLyStore.cauHoiCuaDe(d)) {
      questions[q.id] = q;
    }
  }

  static Future<void> luu(NguoiDung me, {required bool guiDuyet}) => QuanLyStore.luuDe(me,
      id: examId, name: name, description: description, duration: duration, examType: examType,
      questionIds: questions.keys.toList(), guiDuyet: guiDuyet);
}
