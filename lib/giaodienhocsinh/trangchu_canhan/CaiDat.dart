import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/app_settings.dart';
import 'package:ungdungonthi/giaodienhocsinh/thongbao/CaiDatThongBao.dart';

class CaiDat extends StatefulWidget {
  const CaiDat({super.key});

  @override
  CaiDatState createState() => CaiDatState();
}

class CaiDatState extends State<CaiDat> {
  static const Color _green = Color(0xFF438E82);
  static const Color _pink = Color(0xFFED75A3);

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      await AppSettings.load();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không tải được cài đặt âm thanh: $error')),
      );
    }
  }

  Future<void> _setSound(bool enabled) async {
    try {
      await AppSettings.setSound(enabled);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Không lưu được cài đặt âm thanh: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppSettings.darkMode,
      builder: (context, isDark, child) {
        final Color background = isDark
            ? const Color(0xFF15151F)
            : const Color(0xFFF8FAFD);

        final Color cardColor = isDark ? const Color(0xFF252532) : Colors.white;

        final Color ink = isDark ? Colors.white : const Color(0xFF30394B);

        final Color subtitleColor = isDark
            ? const Color(0xFFB6B6C4)
            : const Color(0xFF7E8999);

        final Color iconColor = isDark ? const Color(0xFFF4A1C3) : _green;

        return Scaffold(
          backgroundColor: background,
          appBar: AppBar(
            backgroundColor: background,
            surfaceTintColor: Colors.transparent,
            iconTheme: IconThemeData(color: ink),
            title: Text(
              'Cài đặt',
              style: TextStyle(fontWeight: FontWeight.w900, color: ink),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              _heading('Tùy chỉnh', ink),

              _toggle(
                'Chế độ tối',
                isDark
                    ? 'Đang bật giao diện tối'
                    : 'Đang sử dụng giao diện sáng',
                Icons.dark_mode_outlined,
                const Color(0xFFE7DEFA),
                isDark,
                (value) {
                  AppSettings.darkMode.value = value;
                },
                cardColor,
                ink,
                subtitleColor,
                iconColor,
                isDark,
              ),

              ValueListenableBuilder<bool>(
                valueListenable: AppSettings.sound,
                builder: (context, value, child) {
                  return _toggle(
                    'Âm thanh',
                    'Phát âm báo khi kết thúc phiên học tập trung',
                    Icons.volume_up_outlined,
                    const Color(0xFFFFEDD6),
                    value,
                    _setSound,
                    cardColor,
                    ink,
                    subtitleColor,
                    iconColor,
                    isDark,
                  );
                },
              ),

              _action(
                'Cài đặt thông báo',
                Icons.notifications_outlined,
                const Color(0xFFDCECFB),
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CaiDatThongBao()),
                  );
                },
                cardColor,
                ink,
                iconColor,
                isDark,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _heading(String title, Color ink) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: ink),
      ),
    );
  }

  Widget _action(
    String title,
    IconData icon,
    Color tint,
    VoidCallback onTap,
    Color cardColor,
    Color ink,
    Color iconColor,
    bool isDark,
  ) {
    return Card(
      color: cardColor,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: isDark ? const Color(0xFF403446) : tint,
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: TextStyle(color: ink, fontWeight: FontWeight.w700),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: isDark ? Colors.white70 : const Color(0xFF777777),
        ),
      ),
    );
  }

  Widget _toggle(
    String title,
    String subtitle,
    IconData icon,
    Color tint,
    bool value,
    ValueChanged<bool> onChanged,
    Color cardColor,
    Color ink,
    Color subtitleColor,
    Color iconColor,
    bool isDark,
  ) {
    return Card(
      color: cardColor,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeTrackColor: isDark
            ? const Color(0xFF70455B)
            : const Color(0xFFD9F1E8),
        activeThumbColor: isDark ? _pink : _green,
        inactiveTrackColor: isDark ? const Color(0xFF464653) : null,
        secondary: CircleAvatar(
          backgroundColor: isDark ? const Color(0xFF403446) : tint,
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: TextStyle(color: ink, fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: subtitleColor),
        ),
      ),
    );
  }
}
