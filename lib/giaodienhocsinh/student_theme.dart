import 'package:flutter/material.dart';
import 'app_settings.dart';

class StudentTheme {
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static bool get isDarkEnabled => AppSettings.darkMode.value;

  static Color textColor(Color light) =>
      isDarkEnabled ? const Color(0xFFE5E5EB) : light;

  static Color mutedTextColor(Color light) =>
      isDarkEnabled ? const Color(0xFFB6B6C4) : light;

  static Color background(
    BuildContext context, {
    Color light = const Color(0xFFF8FAFD),
  }) =>
      isDark(context) ? const Color(0xFF15151F) : light;

  static Color surface(
    BuildContext context, {
    Color light = Colors.white,
  }) =>
      isDark(context) ? const Color(0xFF252532) : light;

  static Color text(
    BuildContext context, {
    Color light = const Color(0xFF30394B),
  }) =>
      isDark(context) ? const Color(0xFFE5E5EB) : light;

  static Color mutedText(
    BuildContext context, {
    Color light = const Color(0xFF7E8999),
  }) =>
      isDark(context) ? const Color(0xFFB6B6C4) : light;

  static Color border(
    BuildContext context, {
    Color light = const Color(0xFFE7E7E7),
  }) =>
      isDark(context) ? const Color(0xFF41414D) : light;

  static Color tint(BuildContext context, Color light) =>
      isDark(context)
          ? Color.lerp(light, const Color(0xFF252532), 0.82)!
          : light;
}
