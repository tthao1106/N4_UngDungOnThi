import 'package:flutter/foundation.dart';

class AppSettings {
  static final ValueNotifier<bool> darkMode = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> sound = ValueNotifier<bool>(true);
  static final ValueNotifier<bool> vibration = ValueNotifier<bool>(true);
}
