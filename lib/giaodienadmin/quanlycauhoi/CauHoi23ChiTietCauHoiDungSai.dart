import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi15XacNhanXoaCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi30SuaCauHoiDungSai.dart';

class CauHoi23ChiTietCauHoiDungSai extends StatefulWidget {
  const CauHoi23ChiTietCauHoiDungSai({super.key});
  @override
  CauHoi23ChiTietCauHoiDungSaiState createState() =>
      CauHoi23ChiTietCauHoiDungSaiState();
}

class CauHoi23ChiTietCauHoiDungSaiState
    extends State<CauHoi23ChiTietCauHoiDungSai> {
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
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              color: Color(0xFFF6F4F0),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      padding: const EdgeInsets.only(top: 36),
                                      width: double.infinity,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              Navigator.maybePop(context);
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                left: 27,
                                                right: 18,
                                              ),
                                              width: 35,
                                              height: 35,
                                              child: Image.network(
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sj5nzifd_expires_30_days.png",
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            "Chi tiết câu hỏi",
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
                                  IntrinsicHeight(
                                    child: Container(
                                      padding: const EdgeInsets.only(
                                        top: 17,
                                        left: 27,
                                      ),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Toán › Hàm số và đồ thị › Vận dụng",
                                            style: TextStyle(
                                              color: Color(0xFF144497),
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      padding: const EdgeInsets.only(
                                        top: 18,
                                        right: 20,
                                      ),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFF174D94),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                color: Color(0xFFFFFFFF),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 17,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
                                                left: 20,
                                              ),
                                              width: double.infinity,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 10,
                                                            left: 17,
                                                            right: 17,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        children: [
                                                          IntrinsicWidth(
                                                            child: IntrinsicHeight(
                                                              child: Container(
                                                                decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        12,
                                                                      ),
                                                                  color: Color(
                                                                    0xFFD4E8D1,
                                                                  ),
                                                                ),
                                                                padding:
                                                                    const EdgeInsets.only(
                                                                      top: 4,
                                                                      bottom: 4,
                                                                      left: 10,
                                                                      right: 10,
                                                                    ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      "Đúng sai",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF168763,
                                                                        ),
                                                                        fontSize:
                                                                            11,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Container(
                                                              height: 1,
                                                              width: double
                                                                  .infinity,
                                                              child: SizedBox(),
                                                            ),
                                                          ),
                                                          Text(
                                                            "#Q-0148",
                                                            style: TextStyle(
                                                              color: Color(
                                                                0xFF6B7280,
                                                              ),
                                                              fontSize: 11,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 10,
                                                          left: 17,
                                                          right: 45,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Cho hàm số f(x) = x³ - 3x. Xét tính đúng sai của các mệnh đề sau.",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ),
                                                  _buildStatementRow(
                                                    'a)',
                                                    "Hàm số có đạo hàm f'(x) = 3x² − 3.",
                                                  ),
                                                  _buildStatementRow(
                                                    'b)',
                                                    "Hàm số đồng biến trên khoảng (-1; 1).",
                                                  ),
                                                  _buildStatementRow(
                                                    'c)',
                                                    "Hàm số đạt cực đại tại x = −1.",
                                                  ),
                                                  IntrinsicWidth(
                                                    child: _buildStatementRow(
                                                      'd)',
                                                      "Giá trị cực tiểu của hàm số bằng 2.",
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFFE6D98A),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Color(0xFFFDF7D6),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 15,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
                                                left: 20,
                                              ),
                                              width: double.infinity,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 6,
                                                          left: 15,
                                                        ),
                                                    child: Text(
                                                      "Lời giải",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF072C56,
                                                        ),
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          left: 15,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "f'(x) = 3x² − 3 = 0 ⇔ x = ±1. Hàm số nghịch biến trên (-1; 1), đạt cực đại tại x = -1 (f = 2) và cực tiểu tại x = 1 (f = -2).",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 13,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IntrinsicWidth(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                margin: const EdgeInsets.only(
                                                  bottom: 170,
                                                  left: 20,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            right: 10,
                                                          ),
                                                      child: Text(
                                                        "Cập nhật 28/09/2026 · Độ khó:",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF6B7280,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                    IntrinsicWidth(
                                                      child: IntrinsicHeight(
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                            color: Color(
                                                              0xFFFDE8CF,
                                                            ),
                                                          ),
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 4,
                                                                bottom: 4,
                                                                left: 10,
                                                                right: 10,
                                                              ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                "Vận dụng",
                                                                style: TextStyle(
                                                                  color: Color(
                                                                    0xFFB45309,
                                                                  ),
                                                                  fontSize: 11,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      color: Color(0xFFF6F4F0),
                                      padding: const EdgeInsets.only(
                                        top: 12,
                                        bottom: 28,
                                        left: 20,
                                        right: 20,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _buildFooterAction(
                                            label: 'Xóa',
                                            iconUrl:
                                                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/md7z2exk_expires_30_days.png',
                                            destructive: true,
                                            margin: const EdgeInsets.only(
                                              right: 16,
                                            ),
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const CauHoi15XacNhanXoaCauHoi(),
                                                ),
                                              );
                                            },
                                          ),
                                          _buildFooterAction(
                                            label: 'Sửa',
                                            iconUrl:
                                                'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/myo0h4bn_expires_30_days.png',
                                            destructive: false,
                                            margin: EdgeInsets.zero,
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const CauHoi30SuaCauHoiDungSai(),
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

  Widget _buildAnswerBadge(String label, Color color, double verticalPadding) {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color,
          ),
          padding: EdgeInsets.only(
            top: verticalPadding,
            bottom: verticalPadding,
            left: 10,
            right: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatementRow(String label, String statement) {
    final isCorrect = label == 'a)' || label == 'c)';
    final labelSpacing = label == 'b)' ? 12.0 : 11.0;
    final textSpacing = switch (label) {
      'a)' => 23.0,
      'b)' => 18.0,
      'd)' => 20.0,
      _ => 0.0,
    };
    final borderColor = isCorrect
        ? const Color(0xFF168763)
        : const Color(0xFFD92D20);
    final backgroundColor = isCorrect
        ? const Color(0xFFD4E8D1)
        : const Color(0xFFFDECEA);
    final answer = isCorrect ? 'Đúng' : 'Sai';
    final answerColor = isCorrect
        ? const Color(0xFF14AE5C)
        : const Color(0xFFD92D20);
    final rowMargin = label == 'd)'
        ? const EdgeInsets.symmetric(horizontal: 17)
        : const EdgeInsets.only(bottom: 10, left: 17, right: 17);
    final statementWidget = Text(
      statement,
      style: const TextStyle(color: Color(0xFF000000), fontSize: 13),
    );
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 1),
          borderRadius: BorderRadius.circular(10),
          color: backgroundColor,
        ),
        padding: const EdgeInsets.only(top: 9, bottom: 9, left: 13, right: 13),
        margin: rowMargin,
        width: double.infinity,
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.only(right: labelSpacing),
              child: Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF072C56),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (label == 'a)' || label == 'b)')
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: textSpacing),
                  width: double.infinity,
                  child: statementWidget,
                ),
              )
            else
              Container(
                margin: EdgeInsets.only(right: textSpacing),
                child: statementWidget,
              ),
            if (label == 'c)')
              const Expanded(child: SizedBox(width: double.infinity)),
            _buildAnswerBadge(answer, answerColor, label == 'd)' ? 4 : 3),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterAction({
    required String label,
    required String iconUrl,
    required bool destructive,
    required EdgeInsetsGeometry margin,
    required VoidCallback onTap,
  }) {
    final color = destructive
        ? const Color(0xFFFDECEA)
        : const Color(0xFF144497);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Container(
            decoration: BoxDecoration(
              border: destructive
                  ? Border.all(color: const Color(0xFFD92D20), width: 1)
                  : null,
              borderRadius: BorderRadius.circular(10),
              color: color,
            ),
            padding: EdgeInsets.symmetric(vertical: destructive ? 13 : 12),
            margin: margin,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.only(right: 8),
                  width: 18,
                  height: 18,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(iconUrl, fit: BoxFit.fill),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    color: destructive
                        ? const Color(0xFFB42318)
                        : const Color(0xFFFFFFFF),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
