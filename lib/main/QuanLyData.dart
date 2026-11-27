import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';

// Trạng thái
class TT {
  static const nhap = 'DRAFT';
  static const choDuyet = 'PENDING';
  static const daDuyet = 'APPROVED';
  static const tuChoi = 'REJECTED';
  static const daGo = 'HIDDEN';
}

const List<String> kMucDo = [
  'Nhận biết',
  'Thông hiểu',
  'Vận dụng',
  'Vận dụng cao',
];

DateTime? parseUtc(dynamic v) {
  if (v == null) return null;
  final s = '$v'.trim();
  if (s.isEmpty) return null;
  final coMuiGio = s.endsWith('Z') || RegExp(r'[+-]\d{2}:\d{2}$').hasMatch(s);
  return DateTime.tryParse(coMuiGio ? s : '${s}Z')?.toLocal();
}

class LoiNghiepVu implements Exception {
  final String message;
  LoiNghiepVu(this.message);
  @override
  String toString() => message;
}

//Model
class NguoiDung {
  final String id;
  final String ten;
  final String email;
  final String truong;
  final String schoolId;
  final String subjectId;
  final String mon;
  final String vaiTro; // 'GV' | 'TBM'
  const NguoiDung(
    this.id,
    this.ten,
    this.email,
    this.truong,
    this.schoolId,
    this.subjectId,
    this.mon,
    this.vaiTro,
  );
}

class DapAn {
  final String letter;
  final String content;
  final bool isCorrect;
  const DapAn(this.letter, this.content, this.isCorrect);

  factory DapAn.fromJson(Map<String, dynamic> j) => DapAn(
    '${j['letter'] ?? ''}',
    '${j['content'] ?? ''}',
    j['isCorrect'] == true,
  );
}

class CauHoi {
  final String id;
  String content;
  String? difficulty;
  String topicName;
  String subjectName;
  String explanation;
  List<DapAn> answers;
  String status;
  String? rejectReason;
  final String authorId;
  final String authorName;
  final DateTime createdDate;
  final String scope; // 'SYSTEM' | 'SCHOOL'
  int? correctRate; // % học sinh làm đúng (null = chưa có dữ liệu)
  String? imageUrl; // ảnh minh hoạ trong đề
  String? imageAnswerUrl;
  String? deNguon; // tên đề mà câu hỏi thuộc về (từ dataset)
  String? questionType; // MULTIPLE_CHOICE | TRUE_FALSE | SHORT_ANSWER | LITERATURE_*
  bool tuApi; // true = câu hỏi hệ thống (do Admin / dataset), false = câu của trường
  int thuTu = 0; // thứ tự hiển thị (câu tự soạn < 0 nên nằm trên cùng)

  CauHoi({
    required this.id,
    required this.content,
    this.difficulty,
    required this.topicName,
    this.subjectName = 'Toán',
    this.explanation = '',
    required this.answers,
    this.status = TT.nhap,
    this.rejectReason,
    required this.authorId,
    required this.authorName,
    DateTime? createdDate,
    this.scope = 'SCHOOL',
    this.correctRate,
    this.imageUrl,
    this.imageAnswerUrl,
    this.deNguon,
    this.questionType,
    this.tuApi = false,
  }) : createdDate = createdDate ?? DateTime.now();

  String get loaiText {
    if (isEssay) return 'Tự luận';
    switch (questionType) {
      case 'TRUE_FALSE':
        return 'Đúng/Sai';
      case 'SHORT_ANSWER':
        return 'Trả lời ngắn';
      default:
        return 'Trắc nghiệm';
    }
  }

  bool get isEssay => answers.length == 1 && answers.first.letter == 'T';

  factory CauHoi.fromJson(Map<String, dynamic> j) {
    final scope = '${j['scope'] ?? 'SYSTEM'}';
    final explanation = '${j['explanation'] ?? ''}';
    var answers = [
      for (final a in (j['answers'] as List? ?? []))
        DapAn.fromJson(Map<String, dynamic>.from(a as Map)),
    ];

    if (j['isEssay'] == true && answers.isEmpty) {
      answers = [DapAn('T', explanation, true)];
    }
    return CauHoi(
      id: '${j['id']}',
      content: '${j['content'] ?? ''}',
      difficulty: j['difficulty'] as String?,
      topicName: (j['topicName'] as String?) ?? 'Tổng hợp đề thi',
      subjectName: ApiService.subjectName ?? 'Toán',
      explanation: explanation,
      answers: answers,
      status: '${j['status'] ?? TT.daDuyet}',
      rejectReason: j['rejectReason'] as String?,
      authorId: '${j['authorId'] ?? 'ADMIN'}',
      authorName:
          '${j['authorName'] ?? (scope == 'SYSTEM' ? 'Hệ thống' : 'Giáo viên')}',
      createdDate: parseUtc(j['createdDate']),
      scope: scope,
      correctRate: (j['correctRate'] as num?)?.toInt(),
      imageUrl: j['imageUrl'] as String?,
      imageAnswerUrl: j['imageAnswerUrl'] as String?,
      questionType: j['questionType'] as String?,
      tuApi: scope == 'SYSTEM',
    );
  }
}

class DeThi {
  final String id;
  String name;
  String description;
  int duration;
  String examType;
  List<String> questionIds;
  String status;
  String? rejectReason;
  final String authorId;
  final String authorName;
  final DateTime createdDate;
  final String scope;
  bool tuApi;

  DeThi({
    required this.id,
    required this.name,
    this.description = '',
    this.duration = 45,
    this.examType = 'Luyện tập',
    required this.questionIds,
    this.status = TT.nhap,
    this.rejectReason,
    required this.authorId,
    required this.authorName,
    DateTime? createdDate,
    this.scope = 'SCHOOL',
    this.tuApi = false,
  }) : createdDate = createdDate ?? DateTime.now();

  static String tenDep(String raw) {
    final m = RegExp(r'^Math_(\d+)$').firstMatch(raw);
    if (m != null) return 'Toán – Đề ${m[1]}';
    final e = RegExp(r'^Eng_(\d+)$').firstMatch(raw);
    if (e != null) return 'Tiếng Anh – Đề ${e[1]}';
    final l = RegExp(r'^MET_Lit_(\w+)_(\d{4})$').firstMatch(raw);
    if (l != null) return 'Ngữ văn ${l[2]} (${l[1]})';
    return raw;
  }

  factory DeThi.fromJson(Map<String, dynamic> j) {
    final scope = '${j['scope'] ?? 'SYSTEM'}';
    return DeThi(
      id: '${j['id']}',
      name: tenDep('${j['name']}'),
      description: '${j['description'] ?? ''}',
      duration: (j['duration'] as num?)?.toInt() ?? 45,
      examType: '${j['examType'] ?? ''}' == 'DATASET'
          ? 'Đề dataset'
          : '${j['examType'] ?? 'Luyện tập'}',
      questionIds: [for (final q in (j['questionIds'] as List? ?? [])) '$q'],
      status: '${j['status'] ?? TT.daDuyet}',
      rejectReason: j['rejectReason'] as String?,
      authorId: '${j['authorId'] ?? 'ADMIN'}',
      authorName:
          '${j['authorName'] ?? (scope == 'SYSTEM' ? 'Hệ thống' : 'Giáo viên')}',
      createdDate: parseUtc(j['createdDate']),
      scope: scope,
      tuApi: scope == 'SYSTEM',
    );
  }
}

class ThongBaoQL {
  final String id;
  final String toId;
  final String title;
  final String content;
  final String type; // 'UPDATE' (được duyệt) | 'CORRECTION' (từ chối) | 'OTHER'
  final DateTime time;
  bool isRead;
  ThongBaoQL({
    required this.id,
    required this.toId,
    required this.title,
    required this.content,
    this.type = 'OTHER',
    DateTime? time,
    this.isRead = false,
  }) : time = time ?? DateTime.now();
}

enum TrangThaiTai { chuaTai, dangTai, xong, loi }

class QuanLyStore {
  QuanLyStore._();

  static final ValueNotifier<int> revision = ValueNotifier<int>(0);
  static void _changed() => revision.value++;

  static NguoiDung _nguoi(String vaiTro) => NguoiDung(
    ApiService.accountId ?? '',
    ApiService.fullName ?? '',
    ApiService.email ?? '',
    ApiService.schoolName ?? ApiService.schoolId ?? '',
    ApiService.schoolId ?? '',
    ApiService.subjectId ?? '',
    ApiService.subjectName ?? '',
    vaiTro,
  );
  static NguoiDung get gv => _nguoi('GV');
  static NguoiDung get tbm => _nguoi('TBM');
  static String get monId => ApiService.subjectId ?? '';

  static List<NguoiDung> giaoVien = [];
  static List<String> chuyenDe = [];

  static final List<CauHoi> _cauHoi = [];
  static final List<DeThi> _deThi = [];
  static final List<ThongBaoQL> _thongBao = [];

  static TrangThaiTai trangThaiTai = TrangThaiTai.chuaTai;
  static String? loiTai;
  static String? _nguoiDaTai;

  static void lamMoi() => _changed();

  static void reset() {
    _cauHoi.clear();
    _deThi.clear();
    _thongBao.clear();
    giaoVien = [];
    chuyenDe = [];
    trangThaiTai = TrangThaiTai.chuaTai;
    loiTai = null;
    _nguoiDaTai = null;
    _changed();
  }

  static Future<void> taiDuLieu({bool ep = false, bool imLang = false}) async {
    if (trangThaiTai == TrangThaiTai.dangTai) return;
    final nguoi = ApiService.accountId;
    if (!ep && trangThaiTai == TrangThaiTai.xong && _nguoiDaTai == nguoi) return;
    if (!imLang) {
      trangThaiTai = TrangThaiTai.dangTai;
      loiTai = null;
      _changed();
    }
    try {
      final j = Map<String, dynamic>.from(
        await ApiService.get('/api/content/mine') as Map,
      );
      final gvJson = await ApiService.get('/api/content/mine/teachers') as List;
      final tbJson = await ApiService.get('/api/notifications') as List;

      final cauMoi = [
        for (final q in (j['questions'] as List))
          CauHoi.fromJson(Map<String, dynamic>.from(q as Map)),
      ];
      final deMoi = [
        for (final e in (j['exams'] as List))
          DeThi.fromJson(Map<String, dynamic>.from(e as Map)),
      ];
      final theoId = {for (final q in cauMoi) q.id: q};
      var n = 0;
      final thuTuMap = <String, int>{};
      for (final d in deMoi) {
        if (d.scope != 'SYSTEM') continue; 
        for (final qid in d.questionIds) {
          theoId[qid]?.deNguon ??= d.name;
          thuTuMap.putIfAbsent(qid, () => n++);
        }
      }
      for (final q in cauMoi) {
        q.thuTu = q.scope == 'SYSTEM'
            ? (thuTuMap[q.id] ?? n++)
            : -(q.createdDate.millisecondsSinceEpoch ~/ 1000);
      }

      _cauHoi
        ..clear()
        ..addAll(cauMoi);
      _deThi
        ..clear()
        ..addAll(deMoi);
      chuyenDe = [for (final t in (j['topics'] as List)) '$t'];
      giaoVien = [
        for (final t in gvJson)
          NguoiDung(
            '${t['id']}',
            '${t['name']}',
            '${t['email']}',
            ApiService.schoolName ?? '',
            ApiService.schoolId ?? '',
            monId,
            ApiService.subjectName ?? '',
            'GV',
          ),
      ];
      _thongBao
        ..clear()
        ..addAll([
          for (final t in tbJson)
            () {
              final m = Map<String, dynamic>.from(t as Map);
              return ThongBaoQL(
                id: '${m['notificationId']}',
                toId: nguoi ?? '',
                title: '${m['title'] ?? ''}',
                content: '${m['content'] ?? ''}',
                type: '${m['notificationType'] ?? 'OTHER'}',
                time: parseUtc(m['receivedDate'] ?? m['sentDate']),
                isRead: m['isRead'] == true,
              );
            }(),
        ]);
      _nguoiDaTai = nguoi;
      trangThaiTai = TrangThaiTai.xong;
    } catch (e) {
      if (!imLang) {
        loiTai = e.toString().replaceFirst('Exception: ', '');
        trangThaiTai = TrangThaiTai.loi;
      }
    }
    _changed();
  }

  /// Giáo viên của môn (cùng trường, cùng môn)
  static List<NguoiDung> get dsGiaoVien => giaoVien;

  static bool get coMucDo => _cauHoi.any((q) => q.difficulty != null);
  static bool get coNhieuChuyenDe =>
      _cauHoi.map((q) => q.topicName).toSet().length > 1;
  static List<String> get dsDeNguon =>
      (_deThi.where((d) => d.tuApi).toList()
            ..sort((a, b) => a.name.compareTo(b.name)))
          .map((d) => d.name)
          .toList();
  static bool get monTuLuan => _cauHoi.any((q) => q.isEssay);

  //CÂU HỎI
  static CauHoi? layCauHoi(String id) {
    for (final q in _cauHoi) {
      if (q.id == id) return q;
    }
    return null;
  }

  static bool _thayDuoc(CauHoi q, NguoiDung me) {
    if (q.authorId == me.id) return true;
    if (me.vaiTro == 'TBM')
      return q.status == TT.daDuyet ||
          q.status == TT.choDuyet ||
          q.status == TT.tuChoi;
    return q.status == TT.daDuyet;
  }


  static List<CauHoi> cauHoi(
    NguoiDung me, {
    bool chiCuaToi = false,
    String? status,
    String? topic,
    String? difficulty,
    String? tuKhoa,
    String? tacGiaId,
    String? deNguon,
    String? loai,
  }) {
    final kw = (tuKhoa ?? '').toLowerCase();
    final r = _cauHoi.where((q) {
      if (!_thayDuoc(q, me)) return false;
      if (chiCuaToi && q.authorId != me.id) return false;
      if (status != null && q.status != status) return false;
      if (topic != null && q.topicName != topic) return false;
      if (difficulty != null && q.difficulty != difficulty) return false;
      if (tacGiaId != null && q.authorId != tacGiaId) return false;
      if (deNguon != null && q.deNguon != deNguon) return false;
      if (loai == 'ESSAY' && !q.isEssay) return false;
      if (loai == 'MCQ' && q.isEssay) return false;
      if (kw.isNotEmpty && !q.content.toLowerCase().contains(kw)) return false;
      return true;
    }).toList();
    r.sort((a, b) => a.thuTu.compareTo(b.thuTu));
    return r;
  }

  static List<CauHoi> choDuyet({
    String? tacGiaId,
    String? difficulty,
    String? tuKhoa,
  }) {
    final kw = (tuKhoa ?? '').toLowerCase();
    return _cauHoi
        .where(
          (q) =>
              q.status == TT.choDuyet &&
              (tacGiaId == null || q.authorId == tacGiaId) &&
              (difficulty == null || q.difficulty == difficulty) &&
              (kw.isEmpty || q.content.toLowerCase().contains(kw)),
        )
        .toList()
      ..sort((a, b) => a.createdDate.compareTo(b.createdDate));
  }

  static String? _kiemTraCauHoi(
    String content,
    String topic,
    List<DapAn> answers,
    bool tuLuan,
  ) {
    if (content.trim().isEmpty) return 'Nội dung câu hỏi không được để trống.';
    if (topic.isEmpty) return 'Hãy chọn chuyên đề.';
    if (tuLuan)
      return answers.any((a) => a.content.trim().isNotEmpty)
          ? null
          : 'Nhập gợi ý trả lời cho câu tự luận.';
    final co = answers.where((a) => a.content.trim().isNotEmpty).toList();
    if (co.length < 2) return 'Cần ít nhất 2 đáp án.';
    if (co.where((a) => a.isCorrect).length != 1)
      return 'Phải chọn đúng 1 đáp án đúng (và đáp án đó không được để trống).';
    return null;
  }

  static Future<void> _ghi(Future<dynamic> Function() f) async {
    try {
      await f();
    } on ApiException catch (e) {
      throw LoiNghiepVu(e.message);
    }
    await taiDuLieu(ep: true, imLang: true); 
  }

  static Future<void> luuCauHoi(
    NguoiDung me, {
    String? id,
    required String content,
    String? difficulty,
    required String topic,
    String explanation = '',
    required List<DapAn> answers,
    required bool guiDuyet,
    bool tuLuan = false,
  }) async {
    final loi = _kiemTraCauHoi(content, topic, answers, tuLuan);
    if (loi != null) throw LoiNghiepVu(loi);
    final dapAn = tuLuan
        ? [
            DapAn(
              'T',
              answers
                  .firstWhere((a) => a.content.trim().isNotEmpty)
                  .content
                  .trim(),
              true,
            ),
          ]
        : answers.where((a) => a.content.trim().isNotEmpty).toList();
    final body = <String, dynamic>{
      'content': content.trim(),
      'difficulty': difficulty,
      'topicName': topic,
      'explanation': explanation,
      'isEssay': tuLuan,
      'submit': guiDuyet,
      'answers': [
        for (final a in dapAn)
          {'letter': a.letter, 'content': a.content, 'isCorrect': a.isCorrect},
      ],
    };
    if (id == null) {
      await _ghi(() => ApiService.post('/api/content/questions', body));
    } else {
      final q = layCauHoi(id);
      if (q == null || q.authorId != me.id) {
        throw LoiNghiepVu('Bạn không sửa được câu hỏi của người khác.');
      }
      if (q.status != TT.nhap && q.status != TT.tuChoi) {
        throw LoiNghiepVu(
          'Chỉ sửa được câu hỏi ở trạng thái Nháp hoặc Từ chối.',
        );
      }
      await _ghi(() => ApiService.put('/api/content/questions/$id', body));
    }
  }

  static Future<void> guiDuyetCauHoi(NguoiDung me, String id) async {
    final q = layCauHoi(id);
    if (q == null || q.authorId != me.id) {
      throw LoiNghiepVu('Không tìm thấy câu hỏi của bạn.');
    }
    if (q.status != TT.nhap && q.status != TT.tuChoi) {
      throw LoiNghiepVu('Câu hỏi không ở trạng thái có thể gửi duyệt.');
    }
    await _ghi(() => ApiService.post('/api/content/questions/$id/submit', {}));
  }

  static Future<void> xoaCauHoi(NguoiDung me, String id) async {
    final q = layCauHoi(id);
    if (q == null || q.authorId != me.id) {
      throw LoiNghiepVu('Không tìm thấy câu hỏi của bạn.');
    }
    if (_deThi.any((d) => d.questionIds.contains(id))) {
      throw LoiNghiepVu('Câu hỏi đang nằm trong đề thi, không thể xoá.');
    }
    await _ghi(() => ApiService.delete('/api/content/questions/$id'));
  }

  static Future<void> duyetCauHoi(String id) async {
    final q = layCauHoi(id);
    if (q == null || q.status != TT.choDuyet) {
      throw LoiNghiepVu('Câu hỏi không ở trạng thái chờ duyệt.');
    }
    await _ghi(() => ApiService.post('/api/content/questions/$id/approve', {}));
  }

  static Future<void> tuChoiCauHoi(String id, String lyDo) async {
    if (lyDo.trim().isEmpty) throw LoiNghiepVu('Cần nhập lý do từ chối.');
    final q = layCauHoi(id);
    if (q == null || q.status != TT.choDuyet) {
      throw LoiNghiepVu('Câu hỏi không ở trạng thái chờ duyệt.');
    }
    await _ghi(
      () => ApiService.post('/api/content/questions/$id/reject', {
        'reason': lyDo.trim(),
      }),
    );
  }

  static Future<void> goCauHoi(String id) async {
    final q = layCauHoi(id);
    if (q == null) throw LoiNghiepVu('Không tìm thấy câu hỏi.');
    if (q.scope != 'SCHOOL') {
      throw LoiNghiepVu('Câu hỏi hệ thống do Admin quản lý, không gỡ được.');
    }
    if (_deThi.any(
      (d) => d.status == TT.daDuyet && d.questionIds.contains(id),
    )) {
      throw LoiNghiepVu('Câu hỏi đang nằm trong đề đã duyệt, không thể gỡ.');
    }
    await _ghi(() => ApiService.post('/api/content/questions/$id/hide', {}));
  }

  static List<CauHoi> nganHangBoMon({
    String? tacGiaId,
    String? difficulty,
    String? tuKhoa,
    String? deNguon,
  }) {
    final kw = (tuKhoa ?? '').toLowerCase();
    return _cauHoi
        .where(
          (q) =>
              q.status == TT.daDuyet &&
              (tacGiaId == null || q.authorId == tacGiaId) &&
              (difficulty == null || q.difficulty == difficulty) &&
              (deNguon == null || q.deNguon == deNguon) &&
              (kw.isEmpty || q.content.toLowerCase().contains(kw)),
        )
        .toList()
      ..sort((a, b) => a.thuTu.compareTo(b.thuTu));
  }

  static DeThi? layDe(String id) {
    for (final d in _deThi) {
      if (d.id == id) return d;
    }
    return null;
  }

  static List<DeThi> deCuaToi(NguoiDung me, String status) =>
      _deThi.where((d) => d.authorId == me.id && d.status == status).toList()
        ..sort((a, b) => b.createdDate.compareTo(a.createdDate));

  static List<DeThi> thuVienDe() =>
      _deThi.where((d) => d.status == TT.daDuyet).toList();

  static List<DeThi> deTheoTrangThai(String status) =>
      _deThi.where((d) => d.scope == 'SCHOOL' && d.status == status).toList()
        ..sort((a, b) => b.createdDate.compareTo(a.createdDate));

  static int demDe(String status) =>
      _deThi.where((d) => d.scope == 'SCHOOL' && d.status == status).length;

  static List<CauHoi> cauHoiCuaDe(DeThi d) => [
    for (final id in d.questionIds)
      if (layCauHoi(id) != null) layCauHoi(id)!,
  ];

  static Future<void> luuDe(
    NguoiDung me, {
    String? id,
    required String name,
    String description = '',
    required int duration,
    required String examType,
    required List<String> questionIds,
    required bool guiDuyet,
  }) async {
    if (name.trim().isEmpty) throw LoiNghiepVu('Tên đề không được để trống.');
    if (duration <= 0) throw LoiNghiepVu('Thời gian làm bài không hợp lệ.');
    if (questionIds.isEmpty) throw LoiNghiepVu('Đề cần ít nhất 1 câu hỏi.');
    for (final qid in questionIds) {
      final q = layCauHoi(qid);
      if (q == null || q.status != TT.daDuyet) {
        throw LoiNghiepVu('Chỉ được đưa câu hỏi đã duyệt vào đề.');
      }
    }
    final body = <String, dynamic>{
      'name': name.trim(),
      'description': description,
      'duration': duration,
      'examType': examType,
      'submit': guiDuyet,
      'questionIds': List<String>.of(questionIds),
    };
    if (id == null) {
      await _ghi(() => ApiService.post('/api/content/exams', body));
    } else {
      final d = layDe(id);
      if (d == null || d.authorId != me.id) {
        throw LoiNghiepVu('Bạn không sửa được đề của người khác.');
      }
      if (d.status != TT.nhap && d.status != TT.tuChoi) {
        throw LoiNghiepVu('Chỉ sửa được đề ở trạng thái Nháp hoặc Từ chối.');
      }
      await _ghi(() => ApiService.put('/api/content/exams/$id', body));
    }
  }

  static Future<void> guiDuyetDe(NguoiDung me, String id) async {
    final d = layDe(id);
    if (d == null || d.authorId != me.id) {
      throw LoiNghiepVu('Không tìm thấy đề của bạn.');
    }
    if (d.status != TT.nhap && d.status != TT.tuChoi) {
      throw LoiNghiepVu('Đề không ở trạng thái có thể gửi duyệt.');
    }
    await _ghi(() => ApiService.post('/api/content/exams/$id/submit', {}));
  }

  static Future<void> xoaDe(NguoiDung me, String id) async {
    final d = layDe(id);
    if (d == null || d.authorId != me.id) {
      throw LoiNghiepVu('Không tìm thấy đề của bạn.');
    }
    await _ghi(() => ApiService.delete('/api/content/exams/$id'));
  }

  static Future<void> duyetDe(String id) async {
    final d = layDe(id);
    if (d == null || d.status != TT.choDuyet) {
      throw LoiNghiepVu('Đề không ở trạng thái chờ duyệt.');
    }
    final chuaDuyet = cauHoiCuaDe(
      d,
    ).where((q) => q.status != TT.daDuyet).length;
    if (chuaDuyet > 0) {
      throw LoiNghiepVu('Đề còn $chuaDuyet câu hỏi chưa được duyệt.');
    }
    await _ghi(() => ApiService.post('/api/content/exams/$id/approve', {}));
  }

  static Future<void> tuChoiDe(String id, String lyDo) async {
    if (lyDo.trim().isEmpty) throw LoiNghiepVu('Cần nhập lý do từ chối.');
    final d = layDe(id);
    if (d == null || d.status != TT.choDuyet) {
      throw LoiNghiepVu('Đề không ở trạng thái chờ duyệt.');
    }
    await _ghi(
      () => ApiService.post('/api/content/exams/$id/reject', {
        'reason': lyDo.trim(),
      }),
    );
  }

  //Chọn tự động
  static Map<String, int> tonKho() {
    final m = <String, int>{};
    for (final q in _cauHoi.where((q) => q.status == TT.daDuyet)) {
      final k = q.difficulty ?? 'Chưa phân loại';
      m[k] = (m[k] ?? 0) + 1;
    }
    return m;
  }

  static (List<CauHoi>, Map<String, int>) tuDongChon({
    int total = 10,
    Map<String, int>? byDifficulty,
  }) {
    final pool = _cauHoi.where((q) => q.status == TT.daDuyet).toList()
      ..shuffle();
    final chon = <CauHoi>[];
    final thieu = <String, int>{};
    if (byDifficulty != null) {
      byDifficulty.forEach((level, can) {
        if (can <= 0) return;
        final ds = pool.where((q) => q.difficulty == level).take(can).toList();
        chon.addAll(ds);
        if (ds.length < can) thieu[level] = can - ds.length;
      });
    } else {
      chon.addAll(pool.take(total));
      if (chon.length < total) thieu['Tổng'] = total - chon.length;
    }
    return (chon, thieu);
  }

  static List<({NguoiDung gv, int soCau, int? tyLeDuyet})> thongKeGiaoVien({
    String? tuKhoa,
  }) {
    final kw = (tuKhoa ?? '').toLowerCase();
    return [
      for (final g in dsGiaoVien)
        if (kw.isEmpty || g.ten.toLowerCase().contains(kw))
          () {
            final cua = _cauHoi
                .where((q) => q.authorId == g.id && q.status != TT.nhap)
                .toList();
            final xong = cua
                .where((q) => q.status == TT.daDuyet || q.status == TT.tuChoi)
                .length;
            final duyet = cua.where((q) => q.status == TT.daDuyet).length;
            return (
              gv: g,
              soCau: cua.length,
              tyLeDuyet: xong == 0 ? null : (100 * duyet / xong).round(),
            );
          }(),
    ];
  }

  static Map<String, int> soCauTheoMucDo() {
    final m = <String, int>{};
    for (final q in _cauHoi.where((q) => q.status == TT.daDuyet)) {
      final k = q.difficulty ?? 'Chưa phân loại';
      m[k] = (m[k] ?? 0) + 1;
    }
    return m;
  }

  static Map<String, int> soCauTheoChuyenDe() => {
    for (final c in chuyenDe)
      c: _cauHoi
          .where((q) => q.status == TT.daDuyet && q.topicName == c)
          .length,
  };

  static Map<String, int> soCauTheoDe() {
    final m = <String, int>{};
    for (final q in _cauHoi.where(
      (q) => q.status == TT.daDuyet && q.deNguon != null,
    )) {
      m[q.deNguon!] = (m[q.deNguon!] ?? 0) + 1;
    }
    final keys = m.keys.toList()..sort();
    return {for (final k in keys) k: m[k]!};
  }

  static int soCauBatThuong() => _cauHoi
      .where(
        (q) =>
            q.status == TT.daDuyet &&
            q.correctRate != null &&
            q.correctRate! < 15,
      )
      .length;

  //THÔNG BÁO (lưu trong bảng NOTIFICATION / USER_NOTIFICATION, do API tạo khi duyệt/từ chối/gửi duyệt)
  static List<ThongBaoQL> thongBao(String toId) =>
      _thongBao.where((t) => t.toId == toId).toList()
        ..sort((a, b) => b.time.compareTo(a.time));

  static int chuaDoc(String toId) =>
      _thongBao.where((t) => t.toId == toId && !t.isRead).length;

  static Future<void> danhDauDaDoc(String id) async {
    for (final t in _thongBao) {
      if (t.id == id) t.isRead = true;
    }
    _changed();
    try {
      await ApiService.post('/api/notifications/$id/read', {});
    } catch (_) {
    }
  }

  static Future<void> docTatCa(String toId) async {
    for (final t in _thongBao.where((t) => t.toId == toId)) {
      t.isRead = true;
    }
    _changed();
    try {
      await ApiService.post('/api/notifications/read-all', {});
    } catch (_) {}
  }
}
