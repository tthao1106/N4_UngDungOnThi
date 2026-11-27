import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/models/admin/admin_exam.dart';

class De19XemDeToan extends StatefulWidget {
  const De19XemDeToan({super.key, this.exam});

  final AdminExam? exam;

  @override
  De19XemDeToanState createState() => De19XemDeToanState();
}

class De19XemDeToanState extends State<De19XemDeToan> {
  @override
  Widget build(BuildContext context) {
    final exam = widget.exam;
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
                                      width: double.infinity,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              openAdminMenuItem(
                                                context,
                                                const De01DanhSachDeThi(),
                                              );
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                top: 36,
                                                left: 27,
                                              ),
                                              width: 35,
                                              height: 35,
                                              child: Image.network(
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4zgc3mre_expires_30_days.png",
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 41,
                                            ),
                                            child: Text(
                                              "Xem đề",
                                              style: TextStyle(
                                                color: Color(0xFF072C56),
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 53,
                                            ),
                                            width: 157,
                                            height: 1,
                                            child: SizedBox(),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 41,
                                            ),
                                            width: 24,
                                            height: 24,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/exjy5d59_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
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
                                        left: 20,
                                        right: 20,
                                      ),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          IntrinsicHeight(
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 10,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          color: Color(
                                                            0xFFE5E7EB,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              3,
                                                            ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 10,
                                                            ),
                                                        width: double.infinity,
                                                        child: Row(
                                                          children: [
                                                            Expanded(
                                                              child: InkWell(
                                                                onTap: () {
                                                                  print(
                                                                    'Pressed',
                                                                  );
                                                                },
                                                                child: IntrinsicHeight(
                                                                  child: Container(
                                                                    decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                      color: Color(
                                                                        0xFFFFFFFF,
                                                                      ),
                                                                    ),
                                                                    padding:
                                                                        const EdgeInsets.symmetric(
                                                                          vertical:
                                                                              8,
                                                                        ),
                                                                    margin:
                                                                        const EdgeInsets.only(
                                                                          right:
                                                                              2,
                                                                        ),
                                                                    width: double
                                                                        .infinity,
                                                                    child: Column(
                                                                      children: [
                                                                        Text(
                                                                          "Đề thi",
                                                                          style: TextStyle(
                                                                            color: Color(
                                                                              0xFF072C56,
                                                                            ),
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          8,
                                                                        ),
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets.symmetric(
                                                                        vertical:
                                                                            8,
                                                                      ),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Column(
                                                                    children: [
                                                                      Text(
                                                                        "Đáp án",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF6B7280,
                                                                          ),
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight:
                                                                              FontWeight.bold,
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
                                                  InkWell(
                                                    onTap: () {
                                                      print('Pressed');
                                                    },
                                                    child: IntrinsicWidth(
                                                      child: IntrinsicHeight(
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            border: Border.all(
                                                              color: Color(
                                                                0xFF000000,
                                                              ),
                                                              width: 1,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                            color: Color(
                                                              0xFFFFFFFF,
                                                            ),
                                                          ),
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 10,
                                                                bottom: 10,
                                                                left: 13,
                                                                right: 13,
                                                              ),
                                                          child: Row(
                                                            children: [
                                                              Container(
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 7,
                                                                    ),
                                                                child: Text(
                                                                  "Mã đề ${exam?.examId ?? '101'}",
                                                                  style: TextStyle(
                                                                    color: Color(
                                                                      0xFF072C56,
                                                                    ),
                                                                    fontSize:
                                                                        13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                    ),
                                                                width: 16,
                                                                height: 16,
                                                                child: ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        10,
                                                                      ),
                                                                  child: Image.network(
                                                                    "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/nhwcc3l5_expires_30_days.png",
                                                                    fit: BoxFit
                                                                        .fill,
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
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFFCBD5E1),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                color: Color(0xFFFFFFFF),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 17,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 186,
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
                                                            bottom: 8,
                                                            left: 17,
                                                            right: 17,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Expanded(
                                                            child: IntrinsicHeight(
                                                              child: Container(
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 10,
                                                                    ),
                                                                width: double
                                                                    .infinity,
                                                                child: Column(
                                                                  children: [
                                                                    Container(
                                                                      margin: const EdgeInsets.only(
                                                                        bottom:
                                                                            2,
                                                                      ),
                                                                      child: Text(
                                                                        "ĐỀ THI THỬ",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF000000,
                                                                          ),
                                                                          fontSize:
                                                                              11,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      exam?.examName
                                                                              .toUpperCase() ??
                                                                          "TỐT NGHIỆP THPT 2026",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF000000,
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
                                                            child: IntrinsicHeight(
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Container(
                                                                      margin: const EdgeInsets.only(
                                                                        bottom:
                                                                            2,
                                                                      ),
                                                                      child: Text(
                                                                        "Bài thi: ${exam?.subjectId ?? 'TOÁN'}",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF000000,
                                                                          ),
                                                                          fontSize:
                                                                              11,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      margin: const EdgeInsets.only(
                                                                        bottom:
                                                                            2,
                                                                      ),
                                                                      child: Text(
                                                                        "Thời gian làm bài: ${exam?.duration ?? 90} phút",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF000000,
                                                                          ),
                                                                          fontSize:
                                                                              11,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      "Mã đề: ${exam?.examId ?? '101'}",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF000000,
                                                                        ),
                                                                        fontSize:
                                                                            11,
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
                                                  Container(
                                                    color: Color(0xFFCBD5E1),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 17,
                                                        ),
                                                    height: 1,
                                                    width: double.infinity,
                                                    child: SizedBox(),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 37,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "PHẦN I. Câu trắc nghiệm nhiều phương án lựa chọn. Thí sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án.",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 30,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Câu 1. Cho hàm số y = x³ − 3x² + 2. Hàm số đồng biến trên khoảng nào dưới đây?",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                        ),
                                                    child: Text(
                                                      "A. (0; 2)     B. (−∞; 2)     C. (−1; 1)     D. (2; +∞)",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 38,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Câu 2. Tập nghiệm của bất phương trình log₂(x − 1) < 3 là",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                        ),
                                                    child: Text(
                                                      "A. (1; 9)     B. (−∞; 9)     C. (1; 10)     D. (9; +∞)",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 8,
                                                          ),
                                                      width: double.infinity,
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            "… (các câu 3 – 12)",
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
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 17,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "PHẦN II. Câu trắc nghiệm đúng sai. Thí sinh trả lời từ câu 13 đến câu 16. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng hoặc sai.",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 17,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Câu 13. Cho hàm số f(x) = x³ − 3x. Xét tính đúng sai của các mệnh đề sau:",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                        ),
                                                    child: Text(
                                                      "a) Hàm số có đạo hàm f′(x) = 3x² − 3.",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                          left: 17,
                                                        ),
                                                    child: Text(
                                                      "b) Hàm số đồng biến trên khoảng (−1; 1).",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 8,
                                                          ),
                                                      width: double.infinity,
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            "… (các ý c, d và câu 14 – 16)",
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
                                                          bottom: 8,
                                                          left: 17,
                                                          right: 38,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "PHẦN III. Câu trắc nghiệm trả lời ngắn. Thí sinh trả lời từ câu 17 đến câu 22.",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 17,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Câu 17. Tìm giá trị lớn nhất của hàm số y = −x² + 4x + 1 trên đoạn [0; 3].",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 11,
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          IntrinsicWidth(
                                            child: IntrinsicHeight(
                                              child: Row(
                                                children: [
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          right: 6,
                                                        ),
                                                    width: 18,
                                                    height: 18,
                                                    child: Image.network(
                                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2qg5256a_expires_30_days.png",
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                  Text(
                                                    "Trước",
                                                    style: TextStyle(
                                                      color: Color(0xFF072C56),
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Text(
                                            "Trang 1 / 3",
                                            style: TextStyle(
                                              color: Color(0xFF6B7280),
                                              fontSize: 13,
                                            ),
                                          ),
                                          IntrinsicWidth(
                                            child: IntrinsicHeight(
                                              child: Row(
                                                children: [
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          right: 8,
                                                        ),
                                                    child: Text(
                                                      "Sau",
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
                                                    width: 18,
                                                    height: 18,
                                                    child: Image.network(
                                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/orosogzu_expires_30_days.png",
                                                      fit: BoxFit.fill,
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
}
