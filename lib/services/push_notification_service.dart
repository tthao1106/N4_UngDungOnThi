import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:ungdungonthi/api/api_config.dart';

class PushNotificationService {
  PushNotificationService._();

  static final PushNotificationService instance = PushNotificationService._();

  static const _channelId = 'app_notifications';
  static const _channelName = 'Thông báo';
  static const _requestTimeout = Duration(seconds: 15);

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  Future<String?> Function()? _tokenProvider;
  bool _initialized = false;

  Future<void> initialize({
    required Future<String?> Function() tokenProvider,
  }) async {
    _tokenProvider = tokenProvider;
    if (_initialized) return;

    await _localNotifications.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );

    const channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: 'Thông báo từ ứng dụng Ôn Thi',
      importance: Importance.high,
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    FirebaseMessaging.onMessage.listen(
      _showForegroundNotification,
      onError: (Object error) {
        debugPrint(
          'Không nhận được thông báo đẩy khi ứng dụng đang mở: $error',
        );
      },
    );
    _messaging.onTokenRefresh.listen(
      _registerRefreshedToken,
      onError: (Object error) {
        debugPrint('Không đồng bộ được token thông báo mới: $error');
      },
    );
    _initialized = true;
  }

  Future<bool> registerDevice(String accessToken) async {
    await _ensureInitialized();
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (settings.authorizationStatus != AuthorizationStatus.authorized &&
        settings.authorizationStatus != AuthorizationStatus.provisional) {
      return false;
    }

    final token = await _messaging.getToken();
    if (token == null || token.isEmpty) {
      throw StateError('Firebase chưa cấp token cho thiết bị này.');
    }
    await _sendToken(accessToken, token, unregister: false);
    return true;
  }

  Future<void> unregisterDevice(String accessToken) async {
    final token = await _messaging.getToken();
    if (token == null || token.isEmpty) return;
    await _sendToken(accessToken, token, unregister: true);
  }

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    final tokenProvider = _tokenProvider;
    if (tokenProvider == null) {
      throw StateError('Dịch vụ thông báo đẩy chưa được khởi tạo.');
    }
    await initialize(tokenProvider: tokenProvider);
  }

  Future<void> _registerRefreshedToken(String token) async {
    try {
      final accessToken = await _tokenProvider?.call();
      if (accessToken == null || accessToken.isEmpty) return;
      await _sendToken(accessToken, token, unregister: false);
    } catch (error) {
      debugPrint('Không đồng bộ được token thông báo mới: $error');
    }
  }

  Future<void> _sendToken(
    String accessToken,
    String token, {
    required bool unregister,
  }) async {
    final response = await http
        .post(
          Uri.parse(
            '${ApiConfig.host}/api/Notifications/device'
            '${unregister ? '/unregister' : ''}',
          ),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
          body: jsonEncode({'token': token}),
        )
        .timeout(_requestTimeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError(
        'API không thể ${unregister ? 'hủy' : 'đăng ký'} thiết bị '
        '(mã ${response.statusCode}).',
      );
    }
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    try {
      final title = message.notification?.title;
      final body = message.notification?.body;
      if (title == null && body == null) return;

      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch.remainder(2147483647),
        title ?? 'Thông báo mới',
        body ?? '',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: 'Thông báo từ ứng dụng Ôn Thi',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: message.data['notificationId']?.toString(),
      );
    } catch (error) {
      debugPrint('Không hiển thị được thông báo khi ứng dụng đang mở: $error');
    }
  }
}
