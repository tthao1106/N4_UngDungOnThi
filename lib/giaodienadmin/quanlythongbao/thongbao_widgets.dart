import 'package:flutter/material.dart';

const kNavy = Color(0xFF072C56);
const kBlue = Color(0xFF0D99FF);
const kGrey = Color(0xFF4A5B6B);
const kBg = Color(0xFFF6F4F0);

/// Khung trang chung của các màn hình thông báo:
/// nền kem + nút quay lại + tiêu đề + nội dung cuộn được.
class ThongBaoPage extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? floatingActionButton;
  final Widget? bottomBar;

  const ThongBaoPage({
    super.key,
    required this.title,
    required this.child,
    this.floatingActionButton,
    this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: floatingActionButton,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: kBg,
                width: double.infinity,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 27, bottom: 13),
                        child: Row(
                          children: [
                            InkWell(
                              onTap: () => Navigator.maybePop(context),
                              child: const SizedBox(
                                width: 35,
                                height: 35,
                                child: Icon(Icons.arrow_back, color: kNavy),
                              ),
                            ),
                            const SizedBox(width: 18),
                            Text(
                              title,
                              style: const TextStyle(
                                color: kNavy,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      child,
                    ],
                  ),
                ),
              ),
            ),
            if (bottomBar != null) bottomBar!,
          ],
        ),
      ),
    );
  }
}

/// Nút bo tròn: màu xanh (mặc định) hoặc viền đen (outlined).
class ThongBaoButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool outlined;
  final EdgeInsetsGeometry margin;

  const ThongBaoButton({
    super.key,
    required this.text,
    this.onTap,
    this.outlined = false,
    this.margin = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: margin,
        padding: const EdgeInsets.symmetric(vertical: 14),
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: outlined ? Border.all(color: Colors.black, width: 1) : null,
          borderRadius: BorderRadius.circular(15),
          color: outlined ? Colors.white : kBlue,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: outlined ? kNavy : Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

/// Chip bo tròn (bộ lọc, đối tượng nhận).
class ThongBaoChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const ThongBaoChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 14 : 15,
          vertical: selected ? 7 : 8,
        ),
        decoration: BoxDecoration(
          border: selected ? null : Border.all(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(16),
          color: selected ? kBlue : Colors.white,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : kNavy,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}