import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  static const String _soundKey = 'student_focus_session_sound';
  static final SharedPreferencesAsync _storage = SharedPreferencesAsync();

  static final ValueNotifier<bool> darkMode = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> sound = ValueNotifier<bool>(true);

  static bool _isLoaded = false;
  static Future<void>? _loadFuture;

  static Future<void> load() async {
    if (_isLoaded) return;

    final pendingLoad = _loadFuture;
    if (pendingLoad != null) {
      await pendingLoad;
      return;
    }

    final request = _loadSoundSetting();
    _loadFuture = request;
    try {
      await request;
    } finally {
      if (identical(_loadFuture, request)) {
        _loadFuture = null;
      }
    }
  }

  static Future<void> _loadSoundSetting() async {
    sound.value = await _storage.getBool(_soundKey) ?? true;
    _isLoaded = true;
  }

  static Future<void> setSound(bool enabled) async {
    await load();
    await _storage.setBool(_soundKey, enabled);
    sound.value = enabled;
  }

  static Future<void> playSessionCompleteSound() async {
    await load();
    if (sound.value) {
      await SystemSound.play(SystemSoundType.alert);
    }
  }
}
