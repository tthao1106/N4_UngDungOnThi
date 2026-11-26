import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/ChinhSuaThongTinCaNhan.dart';

class MucTieuOnTap {
  const MucTieuOnTap({
    required this.id,
    required this.tenMucTieu,
    required this.ngayThi,
  });

  final String id;
  final String tenMucTieu;
  final DateTime ngayThi;

  int get soNgayConLai =>
      dateOnly(ngayThi).difference(dateOnly(DateTime.now())).inDays;

  String get ngayThiText =>
      '${ngayThi.day.toString().padLeft(2, '0')}/'
      '${ngayThi.month.toString().padLeft(2, '0')}/${ngayThi.year}';

  String get demNguocText {
    final days = soNgayConLai;
    if (days > 0) return 'Còn $days ngày';
    if (days == 0) return 'Hôm nay';
    return 'Đã qua ${-days} ngày';
  }

  MucTieuOnTap copyWith({String? tenMucTieu, DateTime? ngayThi}) =>
      MucTieuOnTap(
        id: id,
        tenMucTieu: tenMucTieu ?? this.tenMucTieu,
        ngayThi: ngayThi ?? this.ngayThi,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'tenMucTieu': tenMucTieu,
    'ngayThi': ngayThi.toIso8601String(),
  };

  factory MucTieuOnTap.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final title = json['tenMucTieu'];
    final dateValue = json['ngayThi'];
    final date = dateValue is String ? DateTime.tryParse(dateValue) : null;

    if (id is! String ||
        title is! String ||
        title.trim().isEmpty ||
        date == null) {
      throw const FormatException('Dữ liệu mục tiêu ôn tập không hợp lệ.');
    }

    return MucTieuOnTap(id: id, tenMucTieu: title, ngayThi: date);
  }

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}

class DuLieuLoTrinh {
  DuLieuLoTrinh._();

  static const String _storageKeyPrefix = 'student_study_goals_';
  static final SharedPreferencesAsync _storage = SharedPreferencesAsync();
  static final ValueNotifier<List<MucTieuOnTap>> mucTieu =
      ValueNotifier<List<MucTieuOnTap>>([]);

  static String? _loadedKey;
  static String? _loadingKey;
  static Future<void>? _loadFuture;

  static String _keyForCurrentStudent() {
    final profile = StudentProfile.data.value;
    final accountId = profile['studentId']?.trim();
    final email = profile['email']?.trim().toLowerCase();
    final identity = accountId?.isNotEmpty == true ? accountId : email;

    if (identity == null || identity.isEmpty) {
      throw StateError('Không xác định được tài khoản học sinh.');
    }

    final encoded = base64Url.encode(utf8.encode(identity)).replaceAll('=', '');
    return '$_storageKeyPrefix$encoded';
  }

  static Future<void> load() async {
    if (StudentProfile.data.value['studentId']?.trim().isNotEmpty != true &&
        StudentProfile.data.value['email']?.trim().isNotEmpty != true) {
      await StudentProfile.load();
    }

    final key = _keyForCurrentStudent();
    if (_loadedKey == key) return;
    if (_loadingKey == key && _loadFuture != null) {
      await _loadFuture;
      return;
    }

    _loadingKey = key;
    mucTieu.value = [];
    final future = _loadFromStorage(key);
    _loadFuture = future;
    try {
      await future;
    } finally {
      if (_loadingKey == key) {
        _loadingKey = null;
        _loadFuture = null;
      }
    }
  }

  static Future<void> _loadFromStorage(String key) async {
    final stored = await _storage.getString(key);
    final goals = <MucTieuOnTap>[];

    if (stored != null) {
      final decoded = jsonDecode(stored);
      if (decoded is! List) {
        throw const FormatException('Danh sách mục tiêu không hợp lệ.');
      }
      for (final item in decoded) {
        if (item is! Map) {
          throw const FormatException('Một mục tiêu ôn tập không hợp lệ.');
        }
        goals.add(MucTieuOnTap.fromJson(Map<String, dynamic>.from(item)));
      }
    }

    mucTieu.value = _sapXep(goals);
    _loadedKey = key;
  }

  static Future<MucTieuOnTap> them(String tenMucTieu, DateTime ngayThi) async {
    await load();
    final title = tenMucTieu.trim();
    if (title.isEmpty) {
      throw ArgumentError('Vui lòng nhập tên mục tiêu.');
    }

    final goal = MucTieuOnTap(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      tenMucTieu: title,
      ngayThi: MucTieuOnTap.dateOnly(ngayThi),
    );
    final updated = _sapXep([...mucTieu.value, goal]);
    await _save(updated);
    mucTieu.value = updated;
    return goal;
  }

  static Future<void> capNhat(MucTieuOnTap goal) async {
    await load();
    final index = mucTieu.value.indexWhere((item) => item.id == goal.id);
    if (index < 0) {
      throw StateError('Không tìm thấy mục tiêu cần cập nhật.');
    }

    final updated = [...mucTieu.value];
    updated[index] = MucTieuOnTap(
      id: goal.id,
      tenMucTieu: goal.tenMucTieu.trim(),
      ngayThi: MucTieuOnTap.dateOnly(goal.ngayThi),
    );
    if (updated[index].tenMucTieu.isEmpty) {
      throw ArgumentError('Vui lòng nhập tên mục tiêu.');
    }

    final sorted = _sapXep(updated);
    await _save(sorted);
    mucTieu.value = sorted;
  }

  static Future<void> xoa(String id) async {
    await load();
    final updated = mucTieu.value.where((item) => item.id != id).toList();
    if (updated.length == mucTieu.value.length) {
      throw StateError('Không tìm thấy mục tiêu cần xóa.');
    }

    final sorted = _sapXep(updated);
    await _save(sorted);
    mucTieu.value = sorted;
  }

  static MucTieuOnTap? get mucTieuSapToi {
    final sorted = _sapXep(mucTieu.value);
    return sorted.isEmpty ? null : sorted.first;
  }

  static List<MucTieuOnTap> _sapXep(List<MucTieuOnTap> goals) {
    final today = MucTieuOnTap.dateOnly(DateTime.now());
    return [...goals]..sort((a, b) {
      final aPast = MucTieuOnTap.dateOnly(a.ngayThi).isBefore(today);
      final bPast = MucTieuOnTap.dateOnly(b.ngayThi).isBefore(today);
      if (aPast != bPast) return aPast ? 1 : -1;
      return aPast
          ? b.ngayThi.compareTo(a.ngayThi)
          : a.ngayThi.compareTo(b.ngayThi);
    });
  }

  static Future<void> _save(List<MucTieuOnTap> goals) async {
    final key = _keyForCurrentStudent();
    await _storage.setString(
      key,
      jsonEncode(goals.map((goal) => goal.toJson()).toList()),
    );
    _loadedKey = key;
  }
}
