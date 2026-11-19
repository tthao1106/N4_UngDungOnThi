
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'PhienHoc.dart';

class TaoPhienHoc extends StatefulWidget {
  final String initialSubject;

  const TaoPhienHoc({
    super.key,
    this.initialSubject = 'Toán',
  });

  @override
  TaoPhienHocState createState() => TaoPhienHocState();
}

class TaoPhienHocState extends State<TaoPhienHoc> {
  late String _subject;
  int _duration = 25;
  bool _isCountdown = true;

  final List<String> _subjects = [
    'Toán',
    'Ngữ văn',
    'Tiếng Anh',
  ];

  @override
  void initState() {
    super.initState();
    _subject = _subjects.contains(widget.initialSubject)
        ? widget.initialSubject
        : 'Toán';
  }

  void _start() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => PhienHoc(
          subject: _subject,
          durationMinutes: _duration,
          isCountdown: _isCountdown,
        ),
      ),
    );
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
          'Tạo phiên học',
          style: TextStyle(
            color: FocusTheme.text,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: FocusTheme.lavender,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.timer_rounded,
                          size: 44,
                          color: FocusTheme.purple,
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sẵn sàng tập trung?',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: FocusTheme.text,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Chọn môn học và thời gian '
                                'phù hợp với bạn nhé.',
                                style: TextStyle(
                                  color: FocusTheme.text,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  _label('Môn học'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 5,
                    ),
                    decoration: FocusTheme.card(),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _subject,
                        isExpanded: true,
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: FocusTheme.green,
                        ),
                        items: _subjects.map((subject) {
                          return DropdownMenuItem(
                            value: subject,
                            child: Text(
                              subject,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: FocusTheme.text,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _subject = value);
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  _label('Thời gian học'),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2.25,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _durationTile(15, FocusTheme.blue),
                      _durationTile(25, FocusTheme.mint),
                      _durationTile(45, FocusTheme.lavender),
                      _durationTile(60, FocusTheme.peach),
                    ],
                  ),
                  const SizedBox(height: 28),
                  _label('Chế độ đồng hồ'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _modeTile(
                          'Đếm ngược',
                          Icons.hourglass_bottom_rounded,
                          true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _modeTile(
                          'Đếm giờ',
                          Icons.av_timer_rounded,
                          false,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3DC),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      _isCountdown
                          ? 'Đồng hồ sẽ đếm từ $_duration phút '
                            'về 00:00 và thông báo khi hoàn thành.'
                          : 'Đồng hồ sẽ đếm từ 00:00 đến '
                            '$_duration phút và thông báo khi hoàn thành.',
                      style: const TextStyle(
                        color: FocusTheme.text,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
              child: SizedBox(
                width: double.infinity,
                height: 58,
                child: FilledButton.icon(
                  onPressed: _start,
                  style: FilledButton.styleFrom(
                    backgroundColor: FocusTheme.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text(
                    'BẮT ĐẦU HỌC',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String value) {
    return Text(
      value,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w900,
        color: FocusTheme.text,
      ),
    );
  }

  Widget _durationTile(int minutes, Color color) {
    final selected = _duration == minutes;

    return InkWell(
      onTap: () => setState(() => _duration = minutes),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: selected ? color : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? FocusTheme.green
                : const Color(0xFFE9EBF1),
            width: selected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (selected) ...[
                const Icon(
                  Icons.check_circle_rounded,
                  color: FocusTheme.green,
                  size: 20,
                ),
                const SizedBox(width: 7),
              ],
              Text(
                '$minutes phút',
                style: const TextStyle(
                  color: FocusTheme.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _modeTile(
    String title,
    IconData icon,
    bool countdown,
  ) {
    final selected = _isCountdown == countdown;

    return InkWell(
      onTap: () => setState(() => _isCountdown = countdown),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 8,
        ),
        decoration: BoxDecoration(
          color: selected ? FocusTheme.blue : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? const Color(0xFF6AA5CF)
                : const Color(0xFFE9EBF1),
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected
                  ? const Color(0xFF477EA8)
                  : FocusTheme.muted,
              size: 28,
            ),
            const SizedBox(height: 9),
            Text(
              title,
              style: const TextStyle(
                color: FocusTheme.text,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
