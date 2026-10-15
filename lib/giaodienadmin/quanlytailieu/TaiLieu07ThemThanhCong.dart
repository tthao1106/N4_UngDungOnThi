import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu03DanhSachTaiLieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu04ThemTaiLieu.dart';

class TaiLieu07ThemThanhCong extends StatefulWidget {
  const TaiLieu07ThemThanhCong({super.key});
  @override
  TaiLieu07ThemThanhCongState createState() => TaiLieu07ThemThanhCongState();
}

class TaiLieu07ThemThanhCongState extends State<TaiLieu07ThemThanhCong> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    color: Color(0xFFF6F4F0),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicWidth(
                            child: IntrinsicHeight(
                              child: Container(
                                margin: const EdgeInsets.only(
                                  bottom: 13,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.maybePop(context);
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/te5rwx0j_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Thêm tài liệu",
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
                          ),
                          IntrinsicHeight(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 130,
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 48,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TaiLieu03DanhSachTaiLieu(),
                                        ),
                                      );
                                    },
                                    child: IntrinsicWidth(
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              48,
                                            ),
                                            color: Color(0xFFD4E8D1),
                                          ),
                                          padding: const EdgeInsets.only(
                                            top: 19,
                                            bottom: 19,
                                            left: 26,
                                            right: 26,
                                          ),
                                          margin: const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "✓",
                                                style: TextStyle(
                                                  color: Color(0xFF168763),
                                                  fontSize: 48,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: Text(
                                      "Thêm tài liệu thành công",
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: Text(
                                      "Tài liệu đã hiện thị trong chuyên đề Hàm số và đồ thị.",
                                      style: TextStyle(
                                        color: Color(0xFF4A5B6B),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    width: 100,
                                    height: 12,
                                    child: SizedBox(),
                                  ),
                                  _actionButton(
                                    label: 'Về danh sách tài liệu',
                                    backgroundColor: Color(0xFF0D99FF),
                                    textColor: Color(0xFFFFFFFF),
                                    margin: const EdgeInsets.only(
                                      bottom: 12,
                                      left: 30,
                                      right: 30,
                                    ),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TaiLieu03DanhSachTaiLieu(),
                                        ),
                                      );
                                    },
                                  ),
                                  _actionButton(
                                    label: 'Thêm tài liệu khác',
                                    backgroundColor: Color(0xFFFFFFFF),
                                    textColor: Color(0xFF072C56),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 30,
                                    ),
                                    outlined: true,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TaiLieu04ThemTaiLieu(),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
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

  Widget _actionButton({
    required String label,
    required Color backgroundColor,
    required Color textColor,
    required EdgeInsetsGeometry margin,
    required VoidCallback onTap,
    bool outlined = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            border: outlined
                ? Border.all(color: Color(0xFF000000), width: 1)
                : null,
            borderRadius: BorderRadius.circular(15),
            color: backgroundColor,
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          margin: margin,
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
}
