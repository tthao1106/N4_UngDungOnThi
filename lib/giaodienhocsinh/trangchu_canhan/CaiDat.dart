
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/thongbao/CaiDatThongBao.dart';

class AppSettings {
  static final ValueNotifier<bool> darkMode =
      ValueNotifier<bool>(false);

  static final ValueNotifier<bool> sound =
      ValueNotifier<bool>(true);

  static final ValueNotifier<bool> vibration =
      ValueNotifier<bool>(true);
}

class CaiDat extends StatefulWidget {
  const CaiDat({super.key});

  @override
  CaiDatState createState() => CaiDatState();
}

class CaiDatState extends State<CaiDat> {
  static const Color _green = Color(0xFF438E82);
  static const Color _pink = Color(0xFFED75A3);

  void _notConnected(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$feature cần kết nối hệ thống tài khoản.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppSettings.darkMode,
      builder: (context, isDark, child) {
        final Color background = isDark
            ? const Color(0xFF15151F)
            : const Color(0xFFF8FAFD);

        final Color cardColor = isDark
            ? const Color(0xFF252532)
            : Colors.white;

        final Color ink = isDark
            ? Colors.white
            : const Color(0xFF30394B);

        final Color subtitleColor = isDark
            ? const Color(0xFFB6B6C4)
            : const Color(0xFF7E8999);

        final Color iconColor = isDark
            ? const Color(0xFFF4A1C3)
            : _green;

        return Scaffold(
          backgroundColor: background,
          appBar: AppBar(
            backgroundColor: background,
            surfaceTintColor: Colors.transparent,
            iconTheme: IconThemeData(color: ink),
            title: Text(
              'Cài đặt',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: ink,
              ),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              _heading('Tài khoản', ink),

              _action(
                'Đổi mật khẩu',
                Icons.lock_outline_rounded,
                const Color(0xFFE7DEFA),
                () => _notConnected('Đổi mật khẩu'),
                cardColor,
                ink,
                iconColor,
                isDark,
              ),

              _action(
                'Bảo mật tài khoản',
                Icons.shield_outlined,
                const Color(0xFFDCECFB),
                () => _notConnected('Bảo mật tài khoản'),
                cardColor,
                ink,
                iconColor,
                isDark,
              ),

              const SizedBox(height: 20),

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
                    'Bật hoặc tắt âm thanh trong ứng dụng',
                    Icons.volume_up_outlined,
                    const Color(0xFFFFEDD6),
                    value,
                    (v) {
                      AppSettings.sound.value = v;
                    },
                    cardColor,
                    ink,
                    subtitleColor,
                    iconColor,
                    isDark,
                  );
                },
              ),

              ValueListenableBuilder<bool>(
                valueListenable: AppSettings.vibration,
                builder: (context, value, child) {
                  return _toggle(
                    'Rung',
                    'Cho phép rung khi có tương tác',
                    Icons.vibration_rounded,
                    const Color(0xFFD9F1E8),
                    value,
                    (v) {
                      AppSettings.vibration.value = v;
                    },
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
                    MaterialPageRoute(
                      builder: (_) =>
                          const CaiDatThongBao(),
                    ),
                  );
                },
                cardColor,
                ink,
                iconColor,
                isDark,
              ),

              const SizedBox(height: 20),

              _heading('Thông tin', ink),

              _action(
                'Phiên bản ứng dụng',
                Icons.info_outline_rounded,
                const Color(0xFFFFEDD6),
                () {
                  showAboutDialog(
                    context: context,
                    applicationName:
                        'N4 - Ứng dụng ôn thi',
                  );
                },
                cardColor,
                ink,
                iconColor,
                isDark,
              ),

              const SizedBox(height: 14),

              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  'Chế độ tối đã áp dụng cho màn hình '
                  'Cài đặt. Để toàn bộ ứng dụng đổi '
                  'giao diện, cần kết nối chế độ tối '
                  'với MaterialApp và các màn hình khác.',
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _heading(
    String title,
    Color ink,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: ink,
        ),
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: isDark
              ? const Color(0xFF403446)
              : tint,
          child: Icon(
            icon,
            color: iconColor,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: isDark
              ? Colors.white70
              : const Color(0xFF777777),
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeTrackColor: isDark
            ? const Color(0xFF70455B)
            : const Color(0xFFD9F1E8),
        activeColor: isDark ? _pink : _green,
        inactiveTrackColor: isDark
            ? const Color(0xFF464653)
            : null,
        secondary: CircleAvatar(
          backgroundColor: isDark
              ? const Color(0xFF403446)
              : tint,
          child: Icon(
            icon,
            color: iconColor,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: subtitleColor,
          ),
        ),
      ),
    );
  }
}
