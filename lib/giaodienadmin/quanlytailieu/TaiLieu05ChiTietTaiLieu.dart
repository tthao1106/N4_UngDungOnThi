import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu04ThemTaiLieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu06XacNhanXoa.dart';

class TaiLieu05ChiTietTaiLieu extends StatefulWidget {
  const TaiLieu05ChiTietTaiLieu({super.key});

  @override
  TaiLieu05ChiTietTaiLieuState createState() => TaiLieu05ChiTietTaiLieuState();
}

class TaiLieu05ChiTietTaiLieuState extends State<TaiLieu05ChiTietTaiLieu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    color: const Color(0xFFF6F4F0),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _header(),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 203,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _filePreview(),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: const Text(
                                      'Tóm tắt lý thuyết hàm số',
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  _detailCard(),
                                  _actionButtons(),
                                  _deleteButton(),
                                ],
                              ),
                            ),
                          ),
                          _bottomBar(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          margin: const EdgeInsets.only(bottom: 13, left: 27),
          child: Row(
            children: [
              InkWell(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  margin: const EdgeInsets.only(right: 18),
                  width: 35,
                  height: 35,
                  child: Image.network(
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/97jpvx73_expires_30_days.png',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const Text(
                'Chi tiết tài liệu',
                style: TextStyle(
                  color: Color(0xFF072C56),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filePreview() {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: const Color(0xFFD9F0F4),
        ),
        padding: const EdgeInsets.symmetric(vertical: 42),
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: const Text(
                '📄',
                style: TextStyle(color: Color(0xFF000000), fontSize: 44),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: const Text(
                'Tóm tắt lý thuyết hàm số.pdf',
                style: TextStyle(
                  color: Color(0xFF072C56),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Text(
              '12 trang • 3,4 MB',
              style: TextStyle(color: Color(0xFF4A5B6B), fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailCard() {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xFFFFFFFF),
        ),
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow('Môn học', 'Toán'),
            _detailRow('Chuyên đề', 'Hàm số và đồ thị'),
            _detailRow('Loại', 'Lý thuyết'),
            _detailRow('Người đăng', 'Quản Trị'),
            _detailRow('Cập nhật', '05/09/2026'),
            _detailRow('Lượt xem', '1.248', hasBottomMargin: false),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool hasBottomMargin = true}) {
    return IntrinsicHeight(
      child: Container(
        margin: hasBottomMargin ? const EdgeInsets.only(bottom: 8) : null,
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(color: Color(0xFF4A5B6B), fontSize: 13),
            ),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF000000),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButtons() {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Row(
          children: [
            Expanded(
              child: _actionButton(
                label: 'Chỉnh sửa',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TaiLieu04ThemTaiLieu(),
                    ),
                  );
                },
                backgroundColor: const Color(0xFF0D99FF),
                textColor: const Color(0xFFFFFFFF),
                rightMargin: 10,
              ),
            ),
            Expanded(
              child: _actionButton(
                label: 'Ẩn',
                onTap: () {
                  print('Pressed');
                },
                backgroundColor: const Color(0xFFFFFFFF),
                textColor: const Color(0xFF072C56),
                bordered: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton({
    required String label,
    required VoidCallback onTap,
    required Color backgroundColor,
    required Color textColor,
    bool bordered = false,
    double rightMargin = 0,
  }) {
    return InkWell(
      onTap: onTap,
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            border: bordered
                ? Border.all(color: const Color(0xFF000000), width: 1)
                : null,
            borderRadius: BorderRadius.circular(15),
            color: backgroundColor,
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          margin: rightMargin == 0
              ? null
              : EdgeInsets.only(right: rightMargin),
          width: double.infinity,
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  color: textColor,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _deleteButton() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TaiLieu06XacNhanXoa(),
          ),
        );
      },
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: const Color(0xFFC0392B),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          width: double.infinity,
          child: const Column(
            children: [
              Text(
                'Xóa tài liệu',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomBar() {
    return IntrinsicHeight(
      child: Container(
        color: const Color(0xFFD8EFF4),
        padding: const EdgeInsets.only(top: 14, bottom: 14, left: 21, right: 21),
        width: double.infinity,
        child: Row(
          children: [
            _bottomIcon(
              'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/88yiyuqi_expires_30_days.png',
              size: 30,
              rightMargin: 41,
            ),
            _bottomIcon(
              'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1yupl05c_expires_30_days.png',
              size: 25,
            ),
            const Expanded(child: SizedBox(width: double.infinity)),
            _bottomIcon(
              'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fugsh6ox_expires_30_days.png',
              size: 30,
            ),
            const Expanded(child: SizedBox(width: double.infinity)),
            _bottomIcon(
              'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/n6qi0feh_expires_30_days.png',
              size: 30,
            ),
            const Expanded(child: SizedBox(width: double.infinity)),
            _bottomIcon(
              'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ugkv3wqe_expires_30_days.png',
              size: 30,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomIcon(String imageUrl, {required double size, double rightMargin = 0}) {
    return Container(
      margin: rightMargin == 0 ? null : EdgeInsets.only(right: rightMargin),
      width: size,
      height: size,
      child: Image.network(imageUrl, fit: BoxFit.fill),
    );
  }
}
