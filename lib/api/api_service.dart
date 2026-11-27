import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'api_config.dart';
import 'package:ungdungonthi/services/auth_service.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;
  ApiException(this.message, [this.statusCode]);
  @override
  String toString() => message;
}

class ApiService {
  static const _requestTimeout = Duration(seconds: 15);
  static String? token;
  static String? fullName;
  static String? email;
  static String? roleName;

  static String? accountId;
  static String? roleId; 
  static String? schoolId;
  static String? schoolName;
  static String? subjectId;
  static String? subjectName;

  static bool _phienThat = false;

  static void logout() {
    token = null;
    fullName = null;
    email = null;
    roleName = null;
    accountId = null;
    roleId = null;
    schoolId = null;
    schoolName = null;
    subjectId = null;
    subjectName = null;
    _phienThat = false;
  }

  static void _hetPhien() {
    if (_phienThat) {
      logout();
      throw ApiException('Phiên đăng nhập đã hết hạn. Hãy đăng nhập lại.', 401);
    }
  }

  static Uri _uri(String path, [Map<String, String?>? query]) {
    final q = <String, String>{};
    query?.forEach((k, v) {
      if (v != null && v.isNotEmpty) q[k] = v;
    });
    return Uri.parse(
      '${ApiConfig.host}$path',
    ).replace(queryParameters: q.isEmpty ? null : q);
  }

  static Uri resolveUri(String path) {
    final apiUri = Uri.parse(ApiConfig.host);
    final parsedUri = Uri.parse(path);
    final uri = parsedUri.hasScheme ? parsedUri : apiUri.resolveUri(parsedUri);
    if ((uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.origin != apiUri.origin) {
      throw ApiException('Tệp không thuộc máy chủ API hiện tại.');
    }
    return uri;
  }

  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  static Future<http.Response> _request(Future<http.Response> request) async {
    try {
      return await request.timeout(_requestTimeout);
    } on TimeoutException {
      throw ApiException(
        'Máy chủ không phản hồi trong 15 giây. Hãy kiểm tra API và địa chỉ kết nối.',
      );
    } on http.ClientException {
      throw ApiException(
        'Không kết nối được API. Hãy kiểm tra API đang chạy, cùng mạng Wi-Fi và đúng địa chỉ máy chủ.',
      );
    }
  }

  static Future<void> _ensureLogin() async {
    if (token != null && token!.isNotEmpty) return;

    final savedToken = await AuthService.getToken();
    if (savedToken == null || savedToken.isEmpty) {
      throw ApiException(
        'Bạn chưa đăng nhập hoặc phiên đăng nhập đã hết hạn.',
      );
    }
    token = savedToken;
  }

  static Future<dynamic> get(String path, {Map<String, String?>? query}) =>
      _send('GET', path, query: query);

  static Future<Uint8List> getBytes(String path) async {
    await _ensureLogin();
    final uri = resolveUri(path);

    Future<http.Response> doRequest() =>
        _request(http.get(uri, headers: _headers));

    var response = await doRequest();
    if (response.statusCode == 401) {
      token = null;
      await _ensureLogin();
      response = await doRequest();
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _error(response, _decode(response));
    }
    return response.bodyBytes;
  }

  static Future<dynamic> post(String path, Map<String, dynamic> body) =>
      _send('POST', path, body: body);

  static Future<dynamic> put(String path, Map<String, dynamic> body) =>
      _send('PUT', path, body: body);

  static Future<dynamic> delete(String path) => _send('DELETE', path);

  static Future<dynamic> uploadFile(
    String path,
    Uint8List bytes,
    String filename,
  ) async {
    await _ensureLogin();
    final uri = _uri(path);

    Future<http.Response> doRequest() async {
      final request = http.MultipartRequest('POST', uri);
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
      request.files.add(
        http.MultipartFile.fromBytes('file', bytes, filename: filename),
      );
      return http.Response.fromStream(await request.send());
    }

    var response = await _request(doRequest());
    if (response.statusCode == 401) {
      token = null;
      await _ensureLogin();
      response = await _request(doRequest());
    }
    final decoded = _decode(response);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _error(response, decoded);
    }
    return decoded;
  }

  static Future<dynamic> _send(
    String method,
    String path, {
    Map<String, String?>? query,
    Map<String, dynamic>? body,
  }) async {
    await _ensureLogin();
    final uri = _uri(path, query);
    final data = body == null ? null : jsonEncode(body);

    Future<http.Response> doRequest() {
      switch (method) {
        case 'POST':
          return _request(http.post(uri, headers: _headers, body: data));
        case 'PUT':
          return _request(http.put(uri, headers: _headers, body: data));
        case 'DELETE':
          return _request(http.delete(uri, headers: _headers));
        default:
          return _request(http.get(uri, headers: _headers));
      }
    }

    var res = await doRequest();
    if (res.statusCode == 401) {

      token = null;
      await _ensureLogin();
      res = await doRequest();
    }
    final decoded = _decode(res);
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw _error(res, decoded);
    }
    return decoded;
  }

  static dynamic _decode(http.Response res) {
    if (res.body.isEmpty) return null;
    try {
      return jsonDecode(utf8.decode(res.bodyBytes));
    } catch (_) {
      return null;
    }
  }

  static ApiException _error(http.Response res, dynamic body) {
    if (body is Map && body['message'] is String) {
      return ApiException(body['message'], res.statusCode);
    }

    if (body is Map && body['errors'] is Map) {
      final first = (body['errors'] as Map).values.firstOrNull;
      if (first is List && first.isNotEmpty) {
        return ApiException('${first.first}', res.statusCode);
      }
    }
    return ApiException('Lỗi ${res.statusCode}', res.statusCode);
  }
}
