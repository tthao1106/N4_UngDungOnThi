/// Cấu hình địa chỉ API dùng chung cho cả app.
class ApiConfig {
  // IP Wi-Fi của laptop đang chạy API. Cập nhật nếu IP laptop thay đổi.
  // Android Emulator có thể override bằng --dart-define=API_BASE_URL=http://10.0.2.2:5270.
  static const String _hostOverride = String.fromEnvironment('API_BASE_URL');
  static const String _defaultHost = 'http://192.168.1.9:5270';

  static String get host =>
      _hostOverride.isNotEmpty ? _hostOverride : _defaultHost;

  // Tài khoản admin mẫu trong study_app.db (chỉ để TEST khi màn hình
  // đăng nhập chưa nối API). Xóa khi đã nối đăng nhập thật.
  static const String devEmail = 'admin@studyapp.vn';
  static const String devPassword = '123456';
}
