import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/main/QuanLyData.dart';


String two(int n) => n.toString().padLeft(2, '0');

String fmtGio(DateTime? t) {
  if (t == null) return '';
  return '${two(t.day)}/${two(t.month)}/${t.year} ${two(t.hour)}:${two(t.minute)}';
}

String fmtGioNgan(DateTime? t) {
  if (t == null) return '';
  return '${two(t.day)}/${two(t.month)} ${two(t.hour)}:${two(t.minute)}';
}

double? _num(dynamic v) => v == null ? null : (v as num).toDouble();

class BaiGiao {
  final String id;
  final String title;
  final String examId;
  final int duration;
  final int totalQuestions;
  final String className;
  final DateTime start;
  final DateTime due;
  final String note;
  final String state;
  final int submittedCount;
  final int gradedCount;
  final int studentCount;

  BaiGiao.fromJson(Map<String, dynamic> j)
    : id = '${j['id']}',
      title = DeThi.tenDep('${j['title']}'),
      examId = '${j['examId']}',
      duration = (j['duration'] as num?)?.toInt() ?? 0,
      totalQuestions = (j['totalQuestions'] as num?)?.toInt() ?? 0,
      className = '${j['className']}',
      start = parseUtc(j['startTime']) ?? DateTime.now(),
      due = parseUtc(j['dueTime']) ?? DateTime.now(),
      note = '${j['note'] ?? ''}',
      state = '${j['state']}',
      submittedCount = (j['submittedCount'] as num?)?.toInt() ?? 0,
      gradedCount = (j['gradedCount'] as num?)?.toInt() ?? 0,
      studentCount = (j['studentCount'] as num?)?.toInt() ?? 0;

  bool get dong => state == 'CLOSED';

  String get trangThai => switch (state) {
    'UPCOMING' => 'Sắp mở',
    'OPEN' => 'Đang mở',
    _ => 'Đã đóng',
  };
}

class BaiNop {
  final String id;
  final String assignmentId;
  final String assignmentTitle;
  final String className;
  final String studentName;
  final String content;
  final DateTime submittedAt;
  final double? score;
  final String comment;
  final String status; 

  BaiNop.fromJson(Map<String, dynamic> j)
    : id = '${j['id']}',
      assignmentId = '${j['assignmentId']}',
      assignmentTitle = DeThi.tenDep('${j['assignmentTitle']}'),
      className = '${j['className']}',
      studentName = '${j['studentName']}',
      content = '${j['content']}',
      submittedAt = parseUtc(j['submittedAt']) ?? DateTime.now(),
      score = _num(j['score']),
      comment = '${j['comment'] ?? ''}',
      status = '${j['status']}';

  bool get daCham => status == 'RETURNED';
}

class HocSinhKq {
  final String name;
  final bool submitted;
  final DateTime? submittedAt;
  final double? score;
  HocSinhKq.fromJson(Map<String, dynamic> j)
    : name = '${j['name']}',
      submitted = j['submitted'] == true,
      submittedAt = parseUtc(j['submittedAt']),
      score = _num(j['score']);
}

class KetQuaBai {
  final String title;
  final String className;
  final DateTime due;
  final String state;
  final int submittedCount;
  final int studentCount;
  final double? avgScore;
  final double? maxScore;
  final List<int> distribution; 
  final List<HocSinhKq> students;

  KetQuaBai.fromJson(Map<String, dynamic> j)
    : title = DeThi.tenDep('${j['title']}'),
      className = '${j['className']}',
      due = parseUtc(j['dueTime']) ?? DateTime.now(),
      state = '${j['state']}',
      submittedCount = (j['submittedCount'] as num?)?.toInt() ?? 0,
      studentCount = (j['studentCount'] as num?)?.toInt() ?? 0,
      avgScore = _num(j['avgScore']),
      maxScore = _num(j['maxScore']),
      distribution = [
        for (final d in (j['distribution'] as List? ?? [])) (d as num).toInt(),
      ],
      students = [
        for (final s in (j['students'] as List? ?? []))
          HocSinhKq.fromJson(Map<String, dynamic>.from(s as Map)),
      ];
}

class DiemChuyenDe {
  final String topic;
  final double score;
  DiemChuyenDe(this.topic, this.score);
}

class CauKho {
  final String content;
  final int rate;
  CauKho(this.content, this.rate);
}

class ThongKeGv {
  final int questionsCreated;
  final int approvedRate;
  final int approvedPercent;
  final int pendingPercent;
  final int rejectedPercent;
  final int assignmentCount;
  final double? avgScore;
  final List<DiemChuyenDe> topicScores;
  final List<CauKho> hardest;

  ThongKeGv.fromJson(Map<String, dynamic> j)
    : questionsCreated = (j['questionsCreated'] as num?)?.toInt() ?? 0,
      approvedRate = (j['approvedRate'] as num?)?.toInt() ?? 0,
      approvedPercent = (j['approvedPercent'] as num?)?.toInt() ?? 0,
      pendingPercent = (j['pendingPercent'] as num?)?.toInt() ?? 0,
      rejectedPercent = (j['rejectedPercent'] as num?)?.toInt() ?? 0,
      assignmentCount = (j['assignmentCount'] as num?)?.toInt() ?? 0,
      avgScore = _num(j['avgScore']),
      topicScores = [
        for (final t in (j['topicScores'] as List? ?? []))
          DiemChuyenDe('${t['topic']}', (t['score'] as num).toDouble()),
      ],
      hardest = [
        for (final h in (j['hardestQuestions'] as List? ?? []))
          CauKho('${h['content']}', (h['correctRate'] as num).toInt()),
      ];
}


class GiaoBaiApi {
  GiaoBaiApi._();

  static Future<T> _chay<T>(Future<T> Function() f) async {
    try {
      return await f();
    } on ApiException catch (e) {
      throw LoiNghiepVu(e.message);
    }
  }

  static Future<List<BaiGiao>> dsBaiGiao() => _chay(() async {
    final j = await ApiService.get('/api/assignments') as List;
    return [
      for (final e in j) BaiGiao.fromJson(Map<String, dynamic>.from(e as Map)),
    ];
  });

  static String? kiemTraGiaoBai({
    required DeThi? de,
    required String lop,
    required DateTime start,
    required DateTime due,
  }) {
    if (de == null) return 'Hãy chọn đề thi cần giao.';
    final l = lop.trim();
    if (l.isEmpty) return 'Hãy nhập tên lớp.';
    if (l.length > 20) return 'Tên lớp tối đa 20 ký tự.';
    final now = DateTime.now();
    if (start.isBefore(now.subtract(const Duration(minutes: 5)))) {
      return 'Thời gian giao bài không được nằm trong quá khứ.';
    }
    if (!due.isAfter(start)) return 'Hạn nộp phải sau thời gian giao bài.';
    if (!due.isAfter(now)) return 'Hạn nộp đã qua.';
    if (due.difference(start).inMinutes < de.duration) {
      return 'Từ lúc giao đến hạn nộp phải tối thiểu ${de.duration} phút (thời gian làm bài).';
    }
    if (due.difference(start).inDays > 90) {
      return 'Hạn nộp không được cách thời gian giao quá 90 ngày.';
    }
    return null;
  }

  static Future<void> giaoBai({
    required DeThi de,
    required String lop,
    required DateTime start,
    required DateTime due,
    String note = '',
  }) async {
    final loi = kiemTraGiaoBai(de: de, lop: lop, start: start, due: due);
    if (loi != null) throw LoiNghiepVu(loi);
    await _chay(
      () => ApiService.post('/api/assignments', {
        'examId': de.id,
        'className': lop.trim(),
        'startTime': start.toUtc().toIso8601String(),
        'dueTime': due.toUtc().toIso8601String(),
        'note': note.trim(),
      }),
    );
  }

  static Future<void> xoaBaiGiao(String id) =>
      _chay(() => ApiService.delete('/api/assignments/$id'));

  static Future<KetQuaBai> ketQua(String id) => _chay(() async {
    final j = await ApiService.get('/api/assignments/$id/results');
    return KetQuaBai.fromJson(Map<String, dynamic>.from(j as Map));
  });

  static Future<List<BaiNop>> dsBaiNop() => _chay(() async {
    final j = await ApiService.get('/api/assignments/grading') as List;
    return [
      for (final e in j) BaiNop.fromJson(Map<String, dynamic>.from(e as Map)),
    ];
  });

  static Future<void> cham(
    String submissionId, {
    required double diem,
    required String nhanXet,
    required bool traKetQua,
  }) async {
    if (diem.isNaN || diem < 0 || diem > 10) {
      throw LoiNghiepVu('Điểm phải nằm trong khoảng 0 - 10.');
    }
    await _chay(
      () => ApiService.put('/api/assignments/submissions/$submissionId/grade', {
        'score': diem,
        'comment': nhanXet.trim(),
        'returnResult': traKetQua,
      }),
    );
  }

  static Future<ThongKeGv> thongKe(String range) => _chay(() async {
    final j = await ApiService.get('/api/content/stats', query: {'range': range});
    return ThongKeGv.fromJson(Map<String, dynamic>.from(j as Map));
  });
}
