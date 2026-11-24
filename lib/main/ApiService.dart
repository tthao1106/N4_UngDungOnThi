import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static String get baseUrl {
    const override = String.fromEnvironment('API_BASE_URL');
    if (override.isNotEmpty) return override;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) return 'https://bjn18zg9-5270.asse.devtunnels.ms';
    return 'https://bjn18zg9-5270.asse.devtunnels.ms';
  }

  static Future<dynamic> get(String path) async {
    try {
      final res = await http.get(Uri.parse('$baseUrl$path')).timeout(const Duration(seconds: 20));
      if (res.statusCode == 200) return jsonDecode(utf8.decode(res.bodyBytes));
      throw Exception('Lỗi tải dữ liệu (${res.statusCode}).');
    } on TimeoutException {
      throw Exception('API phản hồi quá lâu. Kiểm tra đã chạy API chưa ($baseUrl).');
    } on Exception catch (e) {
      final msg = e.toString();
      if (msg.startsWith('Exception: Lỗi')) rethrow;
      throw Exception('Không kết nối được API ($baseUrl).');
    }
  }

  /// Đường dẫn ảnh API trả về (vd /dataset/Mathematics/Math_1/image001.png) -> URL đầy đủ
  static String anh(String path) => path.startsWith('http') ? path : '$baseUrl$path';
}
