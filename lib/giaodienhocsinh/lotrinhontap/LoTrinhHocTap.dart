
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/ontap/TrangTracNghiem.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';

// DỮ LIỆU CHUNG CHO HAI MÀN HÌNH
class MucTieuOnTap {
  final double diem;
  final List<String> monHoc;
  final DateTime ngayThi;
  final int gioMoiNgay;
  final Set<String> daHoanThanh;

  MucTieuOnTap({
    required this.diem,
    required this.monHoc,
    required this.ngayThi,
    required this.gioMoiNgay,
    Set<String>? daHoanThanh,
  }) : daHoanThanh = daHoanThanh ?? {};

  int get soNgayConLai {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final exam = DateTime(ngayThi.year, ngayThi.month, ngayThi.day);
    return exam.difference(today).inDays;
  }
}

class DuLieuLoTrinh {
  static final ValueNotifier<MucTieuOnTap?> mucTieu =
      ValueNotifier<MucTieuOnTap?>(null);

  static const Map<String, List<String>> chuyenDe = {
    'Toán': [
      'Hàm số và đồ thị',
      'Tính đơn điệu của hàm số',
      'Cực trị của hàm số',
      'Giá trị lớn nhất và nhỏ nhất',
      'Nguyên hàm và tích phân',
      'Xác suất và thống kê',
    ],
    'Vật lý': [
      'Dao động điều hòa',
      'Sóng cơ',
      'Điện trường',
      'Từ trường',
      'Dòng điện xoay chiều',
      'Vật lý hạt nhân',
    ],
    'Hóa học': [
      'Este và lipid',
      'Carbohydrate',
      'Hợp chất chứa nitrogen',
      'Polymer',
      'Điện hóa học',
      'Kim loại',
    ],
    'Tiếng Anh': [
      'Từ vựng',
      'Các thì trong tiếng Anh',
      'Câu bị động',
      'Câu điều kiện',
      'Mệnh đề quan hệ',
      'Đọc hiểu',
    ],
    'Ngữ văn': [
      'Đọc hiểu văn bản',
      'Nghị luận xã hội',
      'Nghị luận văn học',
      'Phân tích thơ',
      'Phân tích truyện',
      'Luyện đề tổng hợp',
    ],
    'Sinh học': [
      'Di truyền phân tử',
      'Di truyền nhiễm sắc thể',
      'Quy luật di truyền',
      'Tiến hóa',
      'Sinh thái học',
      'Luyện đề tổng hợp',
    ],
  };

  static String maChuyenDe(String mon, String ten) => '$mon::$ten';

  static int tongSoChuyenDe(MucTieuOnTap data) {
    return data.monHoc.fold(
      0,
      (tong, mon) => tong + (chuyenDe[mon]?.length ?? 0),
    );
  }

  static double tienDo(MucTieuOnTap data, {String? mon}) {
    final dsMon = mon == null ? data.monHoc : [mon];
    var tong = 0;
    var xong = 0;

    for (final tenMon in dsMon) {
      for (final ten in chuyenDe[tenMon] ?? <String>[]) {
        tong++;
        if (data.daHoanThanh.contains(maChuyenDe(tenMon, ten))) {
          xong++;
        }
      }
    }

    return tong == 0 ? 0 : xong / tong;
  }

  static void luuMucTieu(MucTieuOnTap data) {
    mucTieu.value = data;
  }

  static void danhDau(String mon, String ten) {
    final data = mucTieu.value;
    if (data == null) return;

    final updated = Set<String>.from(data.daHoanThanh);
    final key = maChuyenDe(mon, ten);

    if (!updated.add(key)) {
      updated.remove(key);
    }

    mucTieu.value = MucTieuOnTap(
      diem: data.diem,
      monHoc: data.monHoc,
      ngayThi: data.ngayThi,
      gioMoiNgay: data.gioMoiNgay,
      daHoanThanh: updated,
    );
  }
}

class LoTrinhHocTap extends StatefulWidget {
  const LoTrinhHocTap({super.key});

  @override
  State<LoTrinhHocTap> createState() => LoTrinhHocTapState();
}

class LoTrinhHocTapState extends State<LoTrinhHocTap> {
  static const Color blue = Color(0xFF0045D1);
  static const Color background = Color(0xFFEEF1F7);

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF202124),
        ),
      ),
    );
  }

  Widget _progressBar(double progress, {Color color = blue}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: LinearProgressIndicator(
        value: progress.clamp(0.0, 1.0),
        minHeight: 10,
        backgroundColor: const Color(0xFFE8EAF2),
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }

  Widget _summary(MucTieuOnTap data) {
    final progress = DuLieuLoTrinh.tienDo(data);
    final percent = (progress * 100).round();
    final days = data.soNgayConLai;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0022AC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mục tiêu điểm số',
                style: TextStyle(
                  color: Color(0xFFBFD2F8),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'D-DAY',
                style: TextStyle(
                  color: Color(0xFFBFD2F8),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                data.diem.toStringAsFixed(1),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                ' /30',
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  days >= 0 ? 'D-$days' : 'Đã qua',
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Học ${data.gioMoiNgay} giờ/ngày • ${data.monHoc.length} môn',
            style: const TextStyle(color: Color(0xFFDBE6FF)),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tiến độ tổng thể',
                style: TextStyle(color: Color(0xFFBFD2F8)),
              ),
              Text(
                '$percent%',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _progressBar(progress, color: Colors.white),
        ],
      ),
    );
  }

  Widget _subjectCard(MucTieuOnTap data, String mon) {
    final progress = DuLieuLoTrinh.tienDo(data, mon: mon);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            mon,
            style: const TextStyle(
              color: Color(0xFF6155F5),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tiến độ',
                style: TextStyle(color: Color(0xFF70758A)),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: Color(0xFF5B67D9),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _progressBar(progress, color: const Color(0xFF5B67D9)),
        ],
      ),
    );
  }

  void _hocTiep() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TrangTracNghiem(),
      ),
    );
  }

  Widget _topicCard(
    MucTieuOnTap data,
    String mon,
    String ten,
  ) {
    final completed = data.daHoanThanh.contains(
      DuLieuLoTrinh.maChuyenDe(mon, ten),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Checkbox(
            value: completed,
            activeColor: blue,
            onChanged: (_) {
              DuLieuLoTrinh.danhDau(mon, ten);
            },
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$mon - $ten',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    decoration: completed
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  completed ? 'Hoàn thành' : 'Chưa hoàn thành',
                  style: TextStyle(
                    fontSize: 12,
                    color: completed ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (!completed)
            TextButton(
              onPressed: _hocTiep,
              style: TextButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Học tiếp',
                style: TextStyle(fontSize: 12),
              ),
            ),
        ],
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
      body: ValueListenableBuilder<MucTieuOnTap?>(
        valueListenable: DuLieuLoTrinh.mucTieu,
        builder: (context, data, child) {
          if (data == null) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Bạn chưa thiết lập mục tiêu ôn thi.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final total = DuLieuLoTrinh.tongSoChuyenDe(data);
          final completed = data.daHoanThanh.length;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _summary(data),
              const SizedBox(height: 20),
              _sectionTitle('Tiến độ theo môn'),
              ...data.monHoc.map(
                (mon) => _subjectCard(data, mon),
              ),
              const SizedBox(height: 12),
              _sectionTitle('Các chuyên đề cần ôn tập'),
              Text(
                'Đã hoàn thành $completed/$total chuyên đề',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 14),
              for (final mon in data.monHoc)
                for (final ten in DuLieuLoTrinh.chuyenDe[mon] ??
                    <String>[])
                  _topicCard(data, mon, ten),
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}
