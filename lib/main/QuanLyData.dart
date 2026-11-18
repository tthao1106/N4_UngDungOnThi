import 'package:flutter/material.dart';
import 'package:ungdungonthi/main/ApiService.dart';

// DỮ LIỆU DÙNG CHUNG CHO GIAO DIỆN GIÁO VIÊN + TRƯỞNG BỘ MÔN

// Trạng thái / mức độ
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
  bool tuApi; // true = dữ liệu tải từ API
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
    this.tuApi = false,
  }) : createdDate = createdDate ?? DateTime.now();

  /// Câu tự luận (Ngữ văn): chỉ có 1 "đáp án" ký hiệu T = gợi ý trả lời
  bool get isEssay => answers.length == 1 && answers.first.letter == 'T';

  factory CauHoi.fromJson(Map<String, dynamic> j) {
    final scope = '${j['scope'] ?? 'SYSTEM'}';
    return CauHoi(
      id: '${j['id']}',
      content: '${j['content'] ?? ''}',
      difficulty: j['difficulty'] as String?,
      topicName: (j['topicName'] as String?) ?? 'Tổng hợp đề thi',
      explanation: '${j['explanation'] ?? ''}',
      answers: [
        for (final a in (j['answers'] as List? ?? []))
          DapAn.fromJson(Map<String, dynamic>.from(a as Map)),
      ],
      status: TT.daDuyet,
      authorId: '${j['authorId'] ?? 'ADMIN'}',
      authorName: scope == 'SYSTEM' ? 'Hệ thống' : 'Giáo viên',
      scope: scope,
      imageUrl: j['imageUrl'] as String?,
      imageAnswerUrl: j['imageAnswerUrl'] as String?,
      tuApi: true,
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

  /// Tên đề trong dataset (Math_1, Eng_2, MET_Lit_OE_2022...)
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
      status: TT.daDuyet,
      authorId: '${j['authorId'] ?? 'ADMIN'}',
      authorName: scope == 'SYSTEM' ? 'Hệ thống' : 'Giáo viên',
      createdDate: DateTime.tryParse('${j['createdDate'] ?? ''}'),
      scope: scope,
      tuApi: true,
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

// Kho dữ liệu
enum TrangThaiTai { chuaTai, dangTai, xong, loi }

class QuanLyStore {
  QuanLyStore._();

  static final ValueNotifier<int> revision = ValueNotifier<int>(0);
  static void _changed() => revision.value++;

  // ---- Môn đang dùng để demo
  static const Map<String, String> tenMon = {
    'SUB_MATH': 'Toán',
    'SUB_ENG': 'Tiếng Anh',
    'SUB_LIT': 'Ngữ văn',
  };
  static String monId = 'SUB_MATH';
  static const String _truong = 'Trường THPT Mẫu A';
  static const String _schoolId = 'SC01';

  // Demo (chưa có đăng nhập thật). Giáo viên = tài khoản AC002 trong DB.
  // Trưởng bộ môn chưa có tài khoản môn Toán/Anh/Văn trong DB nên dùng tài khoản demo.
  static NguoiDung get gv => NguoiDung(
    'AC002',
    'Nguyễn Thị Lan',
    'lannt@gmail.com',
    _truong,
    _schoolId,
    monId,
    tenMon[monId]!,
    'GV',
  );
  static NguoiDung get tbm => NguoiDung(
    'TBM_DEMO',
    'Nguyễn Văn Hùng',
    'hung@gmail.com',
    _truong,
    _schoolId,
    monId,
    tenMon[monId]!,
    'TBM',
  );

  static List<NguoiDung> giaoVien = [];
  static List<String> chuyenDe = [];

  //Dữ liệu
  static final List<CauHoi> _cauHoi = [];
  static final List<DeThi> _deThi = [];
  static final List<ThongBaoQL> _thongBao = [];

  static int _seq = 100;
  static String _newId(String p) => '$p${++_seq}';

  // ---- Trạng thái tải
  static TrangThaiTai trangThaiTai = TrangThaiTai.chuaTai;
  static String? loiTai;
  static String? _monDaTai;

  /// Tải đề + câu hỏi + đáp án của môn hiện tại
  static Future<void> taiDuLieu({bool ep = false}) async {
    if (trangThaiTai == TrangThaiTai.dangTai) return;
    if (!ep && trangThaiTai == TrangThaiTai.xong && _monDaTai == monId) return;
    trangThaiTai = TrangThaiTai.dangTai;
    loiTai = null;
    _changed();
    try {
      final j = Map<String, dynamic>.from(
        await ApiService.get('/api/content/$monId?schoolId=$_schoolId') as Map,
      );
      final gvJson =
          await ApiService.get(
                '/api/content/$monId/teachers?schoolId=$_schoolId',
              )
              as List;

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
        for (final qid in d.questionIds) {
          theoId[qid]?.deNguon ??= d.name;
          thuTuMap.putIfAbsent(qid, () => n++);
        }
      }
      for (final q in cauMoi) {
        q.thuTu = thuTuMap[q.id] ?? n++;
      }

      if (_monDaTai != monId) {
        _cauHoi.clear();
        _deThi.clear();
        _thongBao.clear();
      } else {
        _cauHoi.removeWhere((q) => q.tuApi);
        _deThi.removeWhere((d) => d.tuApi);
      }
      _cauHoi.addAll(cauMoi);
      _deThi.addAll(deMoi);
      chuyenDe = [for (final t in (j['topics'] as List)) '$t'];
      giaoVien = [
        for (final t in gvJson)
          NguoiDung(
            '${t['id']}',
            '${t['name']}',
            '${t['email']}',
            _truong,
            _schoolId,
            monId,
            tenMon[monId]!,
            'GV',
          ),
      ];
      _monDaTai = monId;
      trangThaiTai = TrangThaiTai.xong;
    } catch (e) {
      loiTai = e.toString().replaceFirst('Exception: ', '');
      trangThaiTai = TrangThaiTai.loi;
    }
    _changed();
  }

  static void doiMon(String id) {
    if (id == monId) return;
    monId = id;
    trangThaiTai = TrangThaiTai.chuaTai;
    taiDuLieu();
  }

  /// Giáo viên của môn (gồm cả tài khoản demo nếu chưa có trong danh sách API)
  static List<NguoiDung> get dsGiaoVien =>
      giaoVien.any((g) => g.id == gv.id) ? giaoVien : [gv, ...giaoVien];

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

  /// Tạo mới (id == null) hoặc sửa. guiDuyet=true -> Chờ duyệt, false -> Nháp.
  static CauHoi luuCauHoi(
    NguoiDung me, {
    String? id,
    required String content,
    String? difficulty,
    required String topic,
    String explanation = '',
    required List<DapAn> answers,
    required bool guiDuyet,
    bool tuLuan = false,
  }) {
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
    CauHoi q;
    if (id == null) {
      q = CauHoi(
        id: _newId('CH'),
        content: content.trim(),
        difficulty: difficulty,
        topicName: topic,
        explanation: explanation,
        answers: dapAn,
        authorId: me.id,
        authorName: me.ten,
      );
      q.thuTu = -(++_seq);
      _cauHoi.add(q);
    } else {
      q = layCauHoi(id)!;
      if (q.authorId != me.id)
        throw LoiNghiepVu('Bạn không sửa được câu hỏi của người khác.');
      if (q.status != TT.nhap && q.status != TT.tuChoi)
        throw LoiNghiepVu(
          'Chỉ sửa được câu hỏi ở trạng thái Nháp hoặc Từ chối.',
        );
      q
        ..content = content.trim()
        ..difficulty = difficulty
        ..topicName = topic
        ..explanation = explanation
        ..answers = dapAn;
    }
    q.status = guiDuyet ? TT.choDuyet : TT.nhap;
    q.rejectReason = null;
    if (guiDuyet)
      _baoTBM(
        '${me.ten} gửi câu hỏi mới',
        '"${_ngan(q.content)}" đang chờ kiểm duyệt.',
      );
    _changed();
    return q;
  }

  static void guiDuyetCauHoi(NguoiDung me, String id) {
    final q = layCauHoi(id);
    if (q == null || q.authorId != me.id)
      throw LoiNghiepVu('Không tìm thấy câu hỏi của bạn.');
    if (q.status != TT.nhap && q.status != TT.tuChoi)
      throw LoiNghiepVu('Câu hỏi không ở trạng thái có thể gửi duyệt.');
    q.status = TT.choDuyet;
    q.rejectReason = null;
    _baoTBM(
      '${me.ten} gửi câu hỏi mới',
      '"${_ngan(q.content)}" đang chờ kiểm duyệt.',
    );
    _changed();
  }

  static void xoaCauHoi(NguoiDung me, String id) {
    final q = layCauHoi(id);
    if (q == null || q.authorId != me.id)
      throw LoiNghiepVu('Không tìm thấy câu hỏi của bạn.');
    if (_deThi.any((d) => d.questionIds.contains(id)))
      throw LoiNghiepVu('Câu hỏi đang nằm trong đề thi, không thể xoá.');
    _cauHoi.remove(q);
    _changed();
  }

  //Trưởng bộ môn
  static void duyetCauHoi(String id) {
    final q = layCauHoi(id);
    if (q == null || q.status != TT.choDuyet)
      throw LoiNghiepVu('Câu hỏi không ở trạng thái chờ duyệt.');
    q.status = TT.daDuyet;
    q.rejectReason = null;
    _baoGV(
      q.authorId,
      'Câu hỏi được duyệt',
      '"${_ngan(q.content)}" đã được duyệt.',
      'UPDATE',
    );
    _changed();
  }

  static void tuChoiCauHoi(String id, String lyDo) {
    if (lyDo.trim().isEmpty) throw LoiNghiepVu('Cần nhập lý do từ chối.');
    final q = layCauHoi(id);
    if (q == null || q.status != TT.choDuyet)
      throw LoiNghiepVu('Câu hỏi không ở trạng thái chờ duyệt.');
    q.status = TT.tuChoi;
    q.rejectReason = lyDo.trim();
    _baoGV(
      q.authorId,
      'Câu hỏi bị từ chối',
      '"${_ngan(q.content)}" - ${q.rejectReason}',
      'CORRECTION',
    );
    _changed();
  }

  static void goCauHoi(String id) {
    final q = layCauHoi(id);
    if (q == null) throw LoiNghiepVu('Không tìm thấy câu hỏi.');
    if (q.scope != 'SCHOOL')
      throw LoiNghiepVu('Câu hỏi hệ thống do Admin quản lý, không gỡ được.');
    if (_deThi.any(
      (d) => d.status == TT.daDuyet && d.questionIds.contains(id),
    )) {
      throw LoiNghiepVu('Câu hỏi đang nằm trong đề đã duyệt, không thể gỡ.');
    }
    q.status = TT.daGo;
    _changed();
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

  //ĐỀ THI
  static DeThi? layDe(String id) {
    for (final d in _deThi) {
      if (d.id == id) return d;
    }
    return null;
  }

  static List<DeThi> deCuaToi(NguoiDung me, String status) =>
      _deThi.where((d) => d.authorId == me.id && d.status == status).toList()
        ..sort((a, b) => b.createdDate.compareTo(a.createdDate));

  /// Đề hệ thống + đề đã duyệt của trường (tham khảo).
  static List<DeThi> thuVienDe() =>
      _deThi.where((d) => d.status == TT.daDuyet).toList();

  /// Đề theo trạng thái (Trưởng bộ môn).
  static List<DeThi> deTheoTrangThai(String status) =>
      _deThi.where((d) => d.scope == 'SCHOOL' && d.status == status).toList()
        ..sort((a, b) => b.createdDate.compareTo(a.createdDate));

  static int demDe(String status) =>
      _deThi.where((d) => d.scope == 'SCHOOL' && d.status == status).length;

  static List<CauHoi> cauHoiCuaDe(DeThi d) => [
    for (final id in d.questionIds)
      if (layCauHoi(id) != null) layCauHoi(id)!,
  ];

  static DeThi luuDe(
    NguoiDung me, {
    String? id,
    required String name,
    String description = '',
    required int duration,
    required String examType,
    required List<String> questionIds,
    required bool guiDuyet,
  }) {
    if (name.trim().isEmpty) throw LoiNghiepVu('Tên đề không được để trống.');
    if (duration <= 0) throw LoiNghiepVu('Thời gian làm bài không hợp lệ.');
    if (questionIds.isEmpty) throw LoiNghiepVu('Đề cần ít nhất 1 câu hỏi.');
    for (final qid in questionIds) {
      final q = layCauHoi(qid);
      if (q == null || q.status != TT.daDuyet)
        throw LoiNghiepVu('Chỉ được đưa câu hỏi đã duyệt vào đề.');
    }
    DeThi d;
    if (id == null) {
      d = DeThi(
        id: _newId('DE'),
        name: name.trim(),
        description: description,
        duration: duration,
        examType: examType,
        questionIds: List.of(questionIds),
        authorId: me.id,
        authorName: me.ten,
      );
      _deThi.add(d);
    } else {
      d = layDe(id)!;
      if (d.authorId != me.id)
        throw LoiNghiepVu('Bạn không sửa được đề của người khác.');
      if (d.status != TT.nhap && d.status != TT.tuChoi)
        throw LoiNghiepVu('Chỉ sửa được đề ở trạng thái Nháp hoặc Từ chối.');
      d
        ..name = name.trim()
        ..description = description
        ..duration = duration
        ..examType = examType
        ..questionIds = List.of(questionIds);
    }
    d.status = guiDuyet ? TT.choDuyet : TT.nhap;
    d.rejectReason = null;
    if (guiDuyet)
      _baoTBM('${me.ten} gửi đề ${d.name}', 'Đề thi đang chờ duyệt.');
    _changed();
    return d;
  }

  static void guiDuyetDe(NguoiDung me, String id) {
    final d = layDe(id);
    if (d == null || d.authorId != me.id)
      throw LoiNghiepVu('Không tìm thấy đề của bạn.');
    if (d.status != TT.nhap && d.status != TT.tuChoi)
      throw LoiNghiepVu('Đề không ở trạng thái có thể gửi duyệt.');
    d.status = TT.choDuyet;
    d.rejectReason = null;
    _baoTBM('${me.ten} gửi đề ${d.name}', 'Đề thi đang chờ duyệt.');
    _changed();
  }

  static void xoaDe(NguoiDung me, String id) {
    final d = layDe(id);
    if (d == null || d.authorId != me.id)
      throw LoiNghiepVu('Không tìm thấy đề của bạn.');
    _deThi.remove(d);
    _changed();
  }

  static void duyetDe(String id) {
    final d = layDe(id);
    if (d == null || d.status != TT.choDuyet)
      throw LoiNghiepVu('Đề không ở trạng thái chờ duyệt.');
    final chuaDuyet = cauHoiCuaDe(
      d,
    ).where((q) => q.status != TT.daDuyet).length;
    if (chuaDuyet > 0)
      throw LoiNghiepVu('Đề còn $chuaDuyet câu hỏi chưa được duyệt.');
    d.status = TT.daDuyet;
    d.rejectReason = null;
    _baoGV(d.authorId, 'Đề được duyệt', '${d.name} đã được duyệt.', 'UPDATE');
    _changed();
  }

  static void tuChoiDe(String id, String lyDo) {
    if (lyDo.trim().isEmpty) throw LoiNghiepVu('Cần nhập lý do từ chối.');
    final d = layDe(id);
    if (d == null || d.status != TT.choDuyet)
      throw LoiNghiepVu('Đề không ở trạng thái chờ duyệt.');
    d.status = TT.tuChoi;
    d.rejectReason = lyDo.trim();
    _baoGV(
      d.authorId,
      'Đề bị từ chối',
      '${d.name} - ${d.rejectReason}',
      'CORRECTION',
    );
    _changed();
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

  /// Trả về (danh sách câu chọn, thiếu bao nhiêu theo mục). byDifficulty == null -> lấy ngẫu nhiên `total` câu.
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

  //THỐNG KÊ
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

  //THÔNG BÁO
  static List<ThongBaoQL> thongBao(String toId) =>
      _thongBao.where((t) => t.toId == toId).toList()
        ..sort((a, b) => b.time.compareTo(a.time));

  static int chuaDoc(String toId) =>
      _thongBao.where((t) => t.toId == toId && !t.isRead).length;

  static void danhDauDaDoc(String id) {
    for (final t in _thongBao) {
      if (t.id == id) t.isRead = true;
    }
    _changed();
  }

  static void docTatCa(String toId) {
    for (final t in _thongBao.where((t) => t.toId == toId)) {
      t.isRead = true;
    }
    _changed();
  }

  static void _baoTBM(String title, String content) => _thongBao.add(
    ThongBaoQL(id: _newId('TB'), toId: tbm.id, title: title, content: content),
  );

  static void _baoGV(String toId, String title, String content, String type) =>
      _thongBao.add(
        ThongBaoQL(
          id: _newId('TB'),
          toId: toId,
          title: title,
          content: content,
          type: type,
        ),
      );

  static String _ngan(String s) {
    final t = s.replaceAll('\n', ' ');
    return t.length <= 60 ? t : '${t.substring(0, 60)}...';
  }
}
