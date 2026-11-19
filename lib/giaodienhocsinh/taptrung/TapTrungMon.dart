
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'PhienHoc.dart';
import 'TaoPhienHoc.dart';

class TapTrungMon extends StatefulWidget {
  final String subject;

  const TapTrungMon({
    super.key,
    this.subject = 'Toán',
  });

  @override
  TapTrungMonState createState() => TapTrungMonState();
}

class TapTrungMonState extends State<TapTrungMon> {
  void _createSession() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TaoPhienHoc(
          initialSubject: widget.subject,
        ),
      ),
    );
  }

  IconData get _subjectIcon {
    switch (widget.subject) {
      case 'Ngữ văn':
        return Icons.menu_book_rounded;
      case 'Tiếng Anh':
        return Icons.translate_rounded;
      default:
        return Icons.calculate_rounded;
    }
  }

  Color get _subjectColor {
    switch (widget.subject) {
      case 'Ngữ văn':
        return FocusTheme.lavender;
      case 'Tiếng Anh':
        return FocusTheme.peach;
      default:
        return FocusTheme.blue;
    }
  }

  String get _description {
    switch (widget.subject) {
      case 'Ngữ văn':
        return 'Đọc hiểu, ghi nhớ tác phẩm và luyện viết.';
      case 'Tiếng Anh':
        return 'Ôn từ vựng, ngữ pháp và luyện kỹ năng.';
      default:
        return 'Rèn luyện tư duy và giải bài tập Toán.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: StudentTheme.background(context, light: FocusTheme.background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Góc tập trung',
          style: TextStyle(
            color: FocusTheme.text,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: ValueListenableBuilder<Map<String, int>>(
          valueListenable: FocusStore.studySeconds,
          builder: (context, totals, _) {
            final studied = totals[widget.subject] ?? 0;

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
              children: [
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: _subjectColor,
                    borderRadius: BorderRadius.circular(27),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 82,
                        height: 82,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.8),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _subjectIcon,
                          color: FocusTheme.text,
                          size: 42,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        widget.subject,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: FocusTheme.text,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: FocusTheme.text,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: FocusTheme.card(),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.access_time_filled_rounded,
                        size: 34,
                        color: FocusTheme.green,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Tổng thời gian đã học',
                        style: TextStyle(
                          color: FocusTheme.muted,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 10),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          FocusStore.format(studied),
                          style: const TextStyle(
                            color: FocusTheme.text,
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Giờ : Phút : Giây',
                        style: TextStyle(
                          color: FocusTheme.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(19),
                  decoration: BoxDecoration(
                    color: FocusTheme.mint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_rounded,
                        color: FocusTheme.green,
                        size: 30,
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          'Một phiên học tập trung 25 phút '
                          'có thể giúp bạn duy trì thói quen '
                          'học tập đều đặn.',
                          style: TextStyle(
                            color: FocusTheme.text,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  height: 58,
                  child: FilledButton.icon(
                    onPressed: _createSession,
                    style: FilledButton.styleFrom(
                      backgroundColor: FocusTheme.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(
                      Icons.play_circle_fill_rounded,
                      size: 27,
                    ),
                    label: const Text(
                      'Bắt đầu phiên học',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                Center(
                  child: Text(
                    'Môn học: ${widget.subject}',
                    style: const TextStyle(
                      color: FocusTheme.muted,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
