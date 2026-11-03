
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/widgets/StudentBottomNav.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';

class KetQuaBaiLam extends StatefulWidget {
  final int tongSoCau;
  final int soCauDung;
  final int thoiGianLamBai;
  final String tenDeThi;
  final List<int>? dapAnDaChon;
  final List<int>? dapAnDung;

  // Mức độ của từng câu:
  // 0 = Nhận biết, 1 = Thông hiểu,
  // 2 = Vận dụng, 3 = Vận dụng cao.
  final List<int>? mucDoCauHoi;

  const KetQuaBaiLam({
    super.key,
    this.tongSoCau = 50,
    this.soCauDung = 42,
    this.thoiGianLamBai = 85,
    this.tenDeThi = 'Đề thi thử THPTQG 2024 - Đề 1',
    this.dapAnDaChon,
    this.dapAnDung,
    this.mucDoCauHoi,
  });

  @override
  State<KetQuaBaiLam> createState() => _KetQuaBaiLamState();
}

class _KetQuaBaiLamState extends State<KetQuaBaiLam> {
  static const pink = Color(0xFFED75A3);
  static const pinkLight = Color(0xFFFFE8F1);
  static const dark = Color(0xFF202638);
  static const grey = Color(0xFF7B8190);
  static const green = Color(0xFF39CBA2);
  static const red = Color(0xFFF18B9D);

  bool hienDapAn = false;

  int get tong => widget.tongSoCau;

  int get dung {
    if (widget.dapAnDaChon == null ||
        widget.dapAnDung == null) {
      return widget.soCauDung.clamp(0, tong);
    }

    int count = 0;

    for (int i = 0; i < tong; i++) {
      final chon = i < widget.dapAnDaChon!.length
          ? widget.dapAnDaChon![i]
          : -1;

      final dapAn = i < widget.dapAnDung!.length
          ? widget.dapAnDung![i]
          : -1;

      if (chon >= 0 && chon == dapAn) {
        count++;
      }
    }

    return count;
  }

  double get diem =>
      tong == 0 ? 0 : dung * 10 / tong;

  String dapAnChu(int index) {
    if (index < 0 || index > 3) return 'Chưa chọn';
    return ['A', 'B', 'C', 'D'][index];
  }

  List<List<int>> get thongKeMucDo {
    final ketQua = List.generate(4, (_) => [0, 0]);

    if (widget.mucDoCauHoi == null ||
        widget.dapAnDaChon == null ||
        widget.dapAnDung == null) {
      return ketQua;
    }

    for (int i = 0; i < tong; i++) {
      if (i >= widget.mucDoCauHoi!.length ||
          i >= widget.dapAnDung!.length) {
        continue;
      }

      final muc = widget.mucDoCauHoi![i];
      if (muc < 0 || muc > 3) continue;

      final chon = i < widget.dapAnDaChon!.length
          ? widget.dapAnDaChon![i]
          : -1;

      final dungCau = chon >= 0 &&
          chon == widget.dapAnDung![i];

      if (dungCau) {
        ketQua[muc][0]++;
      } else {
        ketQua[muc][1]++;
      }
    }

    return ketQua;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBFD),

      body: SafeArea(
        child: Column(
          children: [
            _header(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  16, 10, 16, 22,
                ),
                child: Column(
                  children: [
                    _cup(),

                    const SizedBox(height: 12),

                    const Text(
                      'Hoàn thành bài thi!',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: dark,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${widget.tenDeThi}\nMôn toán',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.5,
                        color: grey,
                      ),
                    ),

                    const SizedBox(height: 20),

                    _baOThongKe(),

                    const SizedBox(height: 22),

                    _nutXemDapAn(),

                    const SizedBox(height: 9),

                    _nutLamLai(),

                    const SizedBox(height: 28),

                    _bieuDo(),

                    if (hienDapAn) ...[
                      const SizedBox(height: 24),
                      _danhSachDapAn(),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const StudentBottomNav(
        selected: StudentSection.exams,
      ),
    );
  }

  Widget _header() {
    return Container(
      height: 55,
      color: const Color(0xFFFFFBFD),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.chevron_left,
              color: dark,
              size: 28,
            ),
          ),

          const Expanded(
            child: Text(
              'Kết quả bài làm',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ),

          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _cup() {
    return SizedBox(
      height: 92,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            color: Color(0xFFFFBC3D),
            size: 75,
          ),

          Positioned(
            left: 95,
            top: 15,
            child: Icon(
              Icons.auto_awesome,
              color: pink.withOpacity(0.9),
              size: 19,
            ),
          ),

          const Positioned(
            right: 95,
            top: 4,
            child: Icon(
              Icons.auto_awesome,
              color: Color(0xFF83C5F7),
              size: 20,
            ),
          ),

          const Positioned(
            right: 104,
            bottom: 9,
            child: Icon(
              Icons.star,
              color: Color(0xFFFFCC5B),
              size: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _baOThongKe() {
    return Row(
      children: [
        Expanded(
          child: _oThongKe(
            'Điểm số',
            diem.toStringAsFixed(1),
            '/10',
            green,
          ),
        ),

        const SizedBox(width: 9),

        Expanded(
          child: _oThongKe(
            'Số câu đúng',
            '$dung',
            '/$tong',
            pink,
          ),
        ),

        const SizedBox(width: 9),

        Expanded(
          child: _oThongKe(
            'Thời gian làm',
            '${widget.thoiGianLamBai}',
            ' phút',
            dark,
          ),
        ),
      ],
    );
  }

  Widget _oThongKe(
    String title,
    String value,
    String suffix,
    Color color,
  ) {
    return Container(
      height: 77,
      padding: const EdgeInsets.symmetric(
        horizontal: 3,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: const Color(0xFFF2E6EC),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: grey,
            ),
          ),

          const SizedBox(height: 7),

          FittedBox(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  TextSpan(
                    text: suffix,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _nutXemDapAn() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            hienDapAn = !hienDapAn;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: pink,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        child: Text(
          hienDapAn
              ? 'Ẩn đáp án'
              : 'Xem đáp án và giải thích',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _nutLamLai() {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: OutlinedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: pink,
          side: const BorderSide(
            color: pink,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        child: const Text(
          'Làm lại đề này',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _bieuDo() {
    final data = thongKeMucDo;

    final coDuLieu = widget.mucDoCauHoi != null &&
        widget.dapAnDaChon != null &&
        widget.dapAnDung != null;

    final maxValue = data
        .expand((item) => item)
        .fold<int>(0, (max, value) =>
            value > max ? value : max);

    final maxCot = maxValue == 0 ? 1 : maxValue;

    const labels = [
      'Nhận biết',
      'Thông hiểu',
      'Vận dụng',
      'Vận dụng cao',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Thống kê theo mức độ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),
            ),

            _chuThich(green, 'Đúng'),

            const SizedBox(width: 10),

            _chuThich(red, 'Sai'),
          ],
        ),

        const SizedBox(height: 24),

        if (!coDuLieu)
          const Padding(
            padding: EdgeInsets.symmetric(
              vertical: 25,
            ),
            child: Center(
              child: Text(
                'Chưa có dữ liệu mức độ câu hỏi.\n'
                'Hãy truyền mucDoCauHoi để hiển thị biểu đồ.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: grey,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(4, (index) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 3,
                  ),
                  child: _nhomCot(
                    labels[index],
                    data[index][0],
                    data[index][1],
                    maxCot,
                  ),
                ),
              );
            }),
          ),
      ],
    );
  }

  Widget _chuThich(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),

        const SizedBox(width: 4),

        Text(
          text,
          style: const TextStyle(
            color: grey,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _nhomCot(
    String title,
    int dung,
    int sai,
    int maxValue,
  ) {
    return Column(
      children: [
        SizedBox(
          height: 112,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _cot(dung, maxValue, green),

              const SizedBox(width: 4),

              _cot(sai, maxValue, red),
            ],
          ),
        ),

        const SizedBox(height: 9),

        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: grey,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }

  Widget _cot(
    int value,
    int maxValue,
    Color color,
  ) {
    final height = value == 0
        ? 0.0
        : 10 + (value / maxValue) * 78;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '$value',
          style: const TextStyle(
            fontSize: 10,
            color: dark,
          ),
        ),

        const SizedBox(height: 4),

        Container(
          width: 21,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color.withOpacity(0.4),
                color,
              ],
            ),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(6),
            ),
          ),
        ),
      ],
    );
  }

  Widget _danhSachDapAn() {
    if (widget.dapAnDaChon == null ||
        widget.dapAnDung == null) {
      return const Text(
        'Chưa có dữ liệu đáp án.',
        style: TextStyle(color: grey),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Chi tiết đáp án',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),

        const SizedBox(height: 12),

        ...List.generate(tong, (index) {
          final chon =
              index < widget.dapAnDaChon!.length
                  ? widget.dapAnDaChon![index]
                  : -1;

          final dapAn =
              index < widget.dapAnDung!.length
                  ? widget.dapAnDung![index]
                  : -1;

          final isCorrect =
              chon >= 0 && chon == dapAn;

          return Container(
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: const Color(0xFFF2E6EC),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isCorrect
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: isCorrect ? green : red,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Câu ${index + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: dark,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        'Bạn chọn: ${dapAnChu(chon)}'
                        '  •  Đáp án đúng: ${dapAnChu(dapAn)}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
