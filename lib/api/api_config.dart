/// Cấu hình địa chỉ API dùng chung cho cả app.
class ApiConfig {
  // Override with --dart-define=API_BASE_URL=... when using another API host.
  static const String _hostOverride = String.fromEnvironment('API_BASE_URL');
  static const String _defaultHost = 'https://9pvnn53h-5270.asse.devtunnels.ms';

  static String get host =>
      _hostOverride.isNotEmpty ? _hostOverride : _defaultHost;
}
