import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/ChinhSuaThongTinCaNhan.dart';

class TLColors {
  static const pink = Color(0xFFFC8888);
  static const darkPink = Color(0xFFE56C86);
  static const lightPink = Color(0xFFFFE0E7);
  static const background = Color(0xFFFFF5F7);
  static const ink = Color(0xFF292D3E);
  static const muted = Color(0xFF7B8190);

  static BoxDecoration card() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: const Color(0xFFF4E4E9)),
    boxShadow: const [
      BoxShadow(color: Color(0x0D9D5E77), blurRadius: 18, offset: Offset(0, 5)),
    ],
  );
}

class TaiLieuItem {
  final String title;
  final String subject;
  final String type;
  final String content;
  final IconData icon;

  const TaiLieuItem({
    required this.title,
    required this.subject,
    required this.type,
    required this.content,
    required this.icon,
  });
}

class GhiChuItem {
  final int id;
  String title;
  String subject;
  String content;
  bool pinned;
  DateTime updatedAt;

  GhiChuItem({
    required this.id,
    required this.title,
    required this.subject,
    required this.content,
    this.pinned = false,
    required this.updatedAt,
  });

  factory GhiChuItem.fromJson(Map<String, dynamic> json) {
    return GhiChuItem(
      id: json['id'] as int,
      title: json['title'] as String,
      subject: json['subject'] as String,
      content: json['content'] as String,
      pinned: json['pinned'] as bool? ?? false,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'subject': subject,
    'content': content,
    'pinned': pinned,
    'updatedAt': updatedAt.toIso8601String(),
  };
}

class TaiLieuStore {
  static final SharedPreferencesAsync _storage = SharedPreferencesAsync();
  static const String _storageKeyPrefix = 'student_notes_';
  static String? _loadedKey;
  static String? _loadingKey;
  static Future<void>? _loadFuture;

  static final ValueNotifier<List<GhiChuItem>> notes =
      ValueNotifier<List<GhiChuItem>>([]);

  static const List<TaiLieuItem> documents = [
    TaiLieuItem(
      title: 'Tóm tắt công thức Toán 12',
      subject: 'Toán học',
      type: 'Tài liệu ôn tập',
      icon: Icons.functions_rounded,
      content:
          'CÔNG THỨC TOÁN 12\n\n'
          '1. Đạo hàm\n'
          '(xⁿ)′ = nxⁿ⁻¹\n'
          '(sin x)′ = cos x\n'
          '(cos x)′ = −sin x\n\n'
          '2. Tính đơn điệu\n'
          'Nếu f′(x) > 0 trên một khoảng thì hàm số đồng biến.\n'
          'Nếu f′(x) < 0 trên một khoảng thì hàm số nghịch biến.\n\n'
          '3. Nguyên hàm\n'
          '∫xⁿ dx = xⁿ⁺¹/(n+1) + C (n ≠ −1).\n\n'
          'Nội dung này là bản xem trước để demo.',
    ),
    TaiLieuItem(
      title: 'Đề thi thử Toán 12',
      subject: 'Toán học',
      type: 'Đề luyện tập',
      icon: Icons.assignment_rounded,
      content:
          'ĐỀ THI THỬ TOÁN 12\n\n'
          'Câu 1. Hàm số y = x² đồng biến trên khoảng nào?\n'
          'A. (−∞;0)\nB. (0;+∞)\nC. R\nD. (−1;1)\n\n'
          'Đáp án: B.\n\n'
          'Câu 2. Đạo hàm của y = x³ là gì?\n'
          'A. 3x²\nB. x²\nC. 3x\nD. x³\n\n'
          'Đáp án: A.',
    ),
    TaiLieuItem(
      title: 'Bảng công thức Vật lý',
      subject: 'Vật lý',
      type: 'Bảng công thức',
      icon: Icons.bolt_rounded,
      content:
          'CÔNG THỨC VẬT LÝ\n\n'
          'Vận tốc: v = s/t\n'
          'Gia tốc: a = Δv/Δt\n'
          'Định luật II Newton: F = ma\n'
          'Động năng: Wđ = 1/2 mv²\n\n'
          'Đây là nội dung demo.',
    ),
    TaiLieuItem(
      title: 'Tổng hợp kiến thức Hóa học',
      subject: 'Hóa học',
      type: 'Tài liệu ôn tập',
      icon: Icons.science_rounded,
      content:
          'KIẾN THỨC HÓA HỌC\n\n'
          'Số mol: n = m/M\n'
          'Nồng độ mol: CM = n/V\n'
          'Khối lượng dung dịch: mdd = mct + mdm\n\n'
          'Đây là nội dung demo.',
    ),
    TaiLieuItem(
      title: 'Nguyễn Du và Truyện Kiều',
      subject: 'Ngữ văn',
      type: 'Tóm tắt tác phẩm',
      icon: Icons.menu_book_rounded,
      content:
          'NGUYỄN DU – TRUYỆN KIỀU\n\n'
          'Nguyễn Du (1765–1820) là đại thi hào dân tộc.\n\n'
          'Truyện Kiều là tác phẩm truyện thơ Nôm '
          'tiêu biểu của văn học Việt Nam.\n\n'
          'Giá trị nội dung: Hiện thực và nhân đạo.\n'
          'Giá trị nghệ thuật: Ngôn ngữ, thể thơ lục bát '
          'và nghệ thuật xây dựng nhân vật.',
    ),
    TaiLieuItem(
      title: 'Từ vựng tiếng Anh theo chủ đề',
      subject: 'Ngoại ngữ',
      type: 'Tài liệu ôn tập',
      icon: Icons.translate_rounded,
      content:
          'ENGLISH VOCABULARY\n\n'
          'Education – Giáo dục\n'
          'Environment – Môi trường\n'
          'Technology – Công nghệ\n'
          'Health – Sức khỏe\n'
          'Communication – Giao tiếp',
    ),
    TaiLieuItem(
      title: 'Kiến thức Tin học cơ bản',
      subject: 'Tin học',
      type: 'Tài liệu ôn tập',
      icon: Icons.computer_rounded,
      content:
          'TIN HỌC CƠ BẢN\n\n'
          'Thuật toán: Dãy hữu hạn các bước để giải bài toán.\n\n'
          'Biến: Vùng lưu trữ dữ liệu có tên.\n\n'
          'Điều kiện: Cấu trúc điều khiển lựa chọn '
          'nhánh thực hiện chương trình.',
    ),
  ];

  static String _keyForCurrentStudent() {
    final email =
        StudentProfile.data.value['email']?.trim().toLowerCase() ?? '';
    if (email.isEmpty) {
      throw StateError('Không xác định được tài khoản để tải ghi chú.');
    }

    final encodedEmail = base64Url
        .encode(utf8.encode(email))
        .replaceAll('=', '');
    return '$_storageKeyPrefix$encodedEmail';
  }

  static Future<void> loadNotes() async {
    final key = _keyForCurrentStudent();
    if (_loadedKey == key) return;
    if (_loadingKey == key && _loadFuture != null) {
      await _loadFuture;
      return;
    }

    _loadingKey = key;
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
    if (stored == null) {
      notes.value = [];
    } else {
      final decoded = jsonDecode(stored);
      if (decoded is! List) {
        throw const FormatException('Dữ liệu ghi chú không hợp lệ.');
      }

      notes.value = decoded.map((item) {
        if (item is! Map) {
          throw const FormatException('Ghi chú không hợp lệ.');
        }
        return GhiChuItem.fromJson(Map<String, dynamic>.from(item));
      }).toList();
    }

    _loadedKey = key;
  }

  static Future<void> saveNote(GhiChuItem item) async {
    await loadNotes();
    final updated = [...notes.value];
    final index = updated.indexWhere((e) => e.id == item.id);

    if (index == -1) {
      updated.add(item);
    } else {
      updated[index] = item;
    }

    await _save(updated);
    notes.value = updated;
  }

  static Future<void> deleteNote(int id) async {
    await loadNotes();
    final updated = notes.value.where((note) => note.id != id).toList();
    await _save(updated);
    notes.value = updated;
  }

  static Future<void> togglePin(int id) async {
    await loadNotes();
    final updated = notes.value.map((note) {
      if (note.id != id) return note;
      return GhiChuItem(
        id: note.id,
        title: note.title,
        subject: note.subject,
        content: note.content,
        pinned: !note.pinned,
        updatedAt: note.updatedAt,
      );
    }).toList();
    await _save(updated);
    notes.value = updated;
  }

  static Future<void> _save(List<GhiChuItem> items) async {
    final key = _keyForCurrentStudent();
    await _storage.setString(
      key,
      jsonEncode(items.map((item) => item.toJson()).toList()),
    );
    _loadedKey = key;
  }

  static List<GhiChuItem> get sortedNotes {
    final list = [...notes.value];
    list.sort((a, b) {
      if (a.pinned != b.pinned) {
        return a.pinned ? -1 : 1;
      }
      return b.updatedAt.compareTo(a.updatedAt);
    });
    return list;
  }

  static String date(DateTime value) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(value.day)}/${two(value.month)}/${value.year} '
        '• ${two(value.hour)}:${two(value.minute)}';
  }
}
