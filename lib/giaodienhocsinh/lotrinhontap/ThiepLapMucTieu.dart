
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/LoTrinhHocTap.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

class ThiepLapMucTieu extends StatefulWidget {
  const ThiepLapMucTieu({super.key});

  @override
  State<ThiepLapMucTieu> createState() => ThiepLapMucTieuState();
}

class ThiepLapMucTieuState extends State<ThiepLapMucTieu> {
  static const Color blue = Color(0xFF0045D1);
  static const Color background = Color(0xFFEEF1F7);

  final TextEditingController _diemController =
      TextEditingController(text: '27');

  final Set<String> _selectedSubjects = {};
  DateTime _examDate = DateTime(2027, 6, 11);
  int? _dailyStudyHours;

  final List<String> _subjects = const [
    'Toán',
    'Vật lý',
    'Hóa học',
    'Tiếng Anh',
    'Ngữ văn',
    'Sinh học',
  ];

  @override
  void initState() {
    super.initState();

    final old = DuLieuLoTrinh.mucTieu.value;
    if (old != null) {
      _diemController.text = old.diem.toString();
      _selectedSubjects.addAll(old.monHoc);
      _examDate = old.ngayThi;
      _dailyStudyHours = old.gioMoiNgay;
    }
  }

  @override
  void dispose() {
    _diemController.dispose();
    super.dispose();
  }

  void _toggleSubject(String subject) {
    setState(() {
      if (_selectedSubjects.contains(subject)) {
        _selectedSubjects.remove(subject);
      } else if (_selectedSubjects.length < 3) {
        _selectedSubjects.add(subject);
      } else {
        _showMessage('Bạn chỉ được chọn 3 môn học.');
      }
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _selectExamDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final initial = _examDate.isBefore(today) ? today : _examDate;

    final selected = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: today,
      lastDate: DateTime(now.year + 10),
      helpText: 'Chọn ngày thi',
    );

    if (selected != null && mounted) {
      setState(() {
        _examDate = selected;
      });
    }
  }

  Future<void> _selectDailyStudyHours() async {
    final selected = await showDialog<int>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Giờ học mỗi ngày'),
        children: [
          for (int hour = 1; hour <= 12; hour++)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, hour),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Text('$hour giờ'),
              ),
            ),
        ],
      ),
    );

    if (selected != null && mounted) {
      setState(() {
        _dailyStudyHours = selected;
      });
    }
  }

  String _formattedDate() {
    final d = _examDate.day.toString().padLeft(2, '0');
    final m = _examDate.month.toString().padLeft(2, '0');
    return '$d/$m/${_examDate.year}';
  }

  void _next() {
    final diem = double.tryParse(
      _diemController.text.trim().replaceAll(',', '.'),
    );

    if (diem == null || diem <= 0 || diem > 30) {
      _showMessage('Vui lòng nhập điểm mục tiêu từ trên 0 đến 30.');
      return;
    }

    if (_selectedSubjects.length != 3) {
      _showMessage('Vui lòng chọn đúng 3 môn học.');
      return;
    }

    if (_dailyStudyHours == null) {
      _showMessage('Vui lòng chọn số giờ học mỗi ngày.');
      return;
    }

    final old = DuLieuLoTrinh.mucTieu.value;

    // Chỉ giữ tiến độ của những môn vẫn được chọn.
    final savedProgress = <String>{};

    if (old != null) {
      for (final key in old.daHoanThanh) {
        if (_selectedSubjects.any((mon) => key.startsWith('$mon::'))) {
          savedProgress.add(key);
        }
      }
    }

    DuLieuLoTrinh.luuMucTieu(
      MucTieuOnTap(
        diem: diem,
        monHoc: _subjects
            .where((mon) => _selectedSubjects.contains(mon))
            .toList(),
        ngayThi: _examDate,
        gioMoiNgay: _dailyStudyHours!,
        daHoanThanh: savedProgress,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoTrinhHocTap(),
      ),
    );
  }

  Widget _card({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF5D76A7),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }

  Widget _subjectButton(String subject) {
    final selected = _selectedSubjects.contains(subject);

    return InkWell(
      onTap: () => _toggleSubject(subject),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFEAF0FF)
              : Colors.white,
          border: Border.all(
            color: selected ? blue : const Color(0xFFCED4E0),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          subject,
          style: TextStyle(
            color: selected ? blue : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String value,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: blue),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF5D76A7),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(context, light: background),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Lộ trình học tập',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Đặt mục tiêu ôn thi',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),

            // MỤC TIÊU ĐIỂM SỐ
            _card(
              title: 'Mục tiêu điểm số',
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _diemController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: const InputDecoration(
                        hintText: '27.0',
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  const Text(
                    '/30 điểm',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            // CHỌN TỔ HỢP MÔN
            _card(
              title: 'Tổ hợp môn (${_selectedSubjects.length}/3)',
              child: Wrap(
                spacing: 10,
                runSpacing: 12,
                children: [
                  for (final subject in _subjects)
                    _subjectButton(subject),
                ],
              ),
            ),

            // NGÀY THI VÀ GIỜ HỌC
            Row(
              children: [
                Expanded(
                  child: _infoCard(
                    title: 'Ngày thi',
                    value: _formattedDate(),
                    icon: Icons.calendar_month_outlined,
                    onTap: _selectExamDate,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _infoCard(
                    title: 'Giờ học mỗi ngày',
                    value: _dailyStudyHours == null
                        ? '--'
                        : '$_dailyStudyHours giờ',
                    icon: Icons.access_time,
                    onTap: _selectDailyStudyHours,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 45),

            // NÚT TIẾP THEO
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: const Text(
                  'Tiếp theo',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
