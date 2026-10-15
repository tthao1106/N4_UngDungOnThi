import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De09ChonCauHoiChonChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De11XemNhanhCauHoi.dart';

class De07SoanDeTongQuanToan extends StatefulWidget {
  const De07SoanDeTongQuanToan({super.key});
  @override
  De07SoanDeTongQuanToanState createState() => De07SoanDeTongQuanToanState();
}

class De07SoanDeTongQuanToanState extends State<De07SoanDeTongQuanToan> {
  Widget _buildStep({
    required String number,
    required String title,
    required bool isActive,
    required bool isDone,
  }) {
    final Color stepColor = (isActive || isDone)
        ? const Color(0xFF144497)
        : const Color(0xFF9AA6BD);

    return Expanded(
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            margin: const EdgeInsets.only(right: 3),
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFF144497)
                  : isDone
                  ? const Color(0xFFDBE6FB)
                  : const Color(0xFFFFFFFF),
              border: Border.all(color: stepColor, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              number,
              style: TextStyle(
                color: isActive ? Colors.white : stepColor,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: stepColor,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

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
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 27,
                                              right: 18,
                                            ),
                                            width: 35,
                                            height: 35,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/y468mo88_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Text(
                                            "Soạn đề",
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
                                            "Đề thi thử THPT 2026 – Toán (Đề 01)",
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
                                              padding: const EdgeInsets.only(
                                                left: 6,
                                                right: 6,
                                              ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  _buildStep(
                                                    number: "1",
                                                    title: "Thông tin",
                                                    isActive: false,
                                                    isDone: true,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  _buildStep(
                                                    number: "2",
                                                    title: "Cấu trúc",
                                                    isActive: false,
                                                    isDone: true,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  _buildStep(
                                                    number: "3",
                                                    title: "Chọn câu",
                                                    isActive: true,
                                                    isDone: false,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  _buildStep(
                                                    number: "4",
                                                    title: "Xem lại",
                                                    isActive: false,
                                                    isDone: false,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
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
                                                    vertical: 15,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
                                              ),
                                              width: double.infinity,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  IntrinsicWidth(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 8,
                                                              left: 15,
                                                              right: 15,
                                                            ),
                                                        width: double.infinity,
                                                        child: Row(
                                                          children: [
                                                            Expanded(
                                                              child: Text(
                                                                "Đã chọn 15/22 câu",
                                                                style: const TextStyle(
                                                                  color: Color(
                                                                    0xFF072C56,
                                                                  ),
                                                                  fontSize: 15,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 8,
                                                            ),
                                                            Flexible(
                                                              child: Text(
                                                                "6,0 / 10,0 điểm",
                                                                textAlign:
                                                                    TextAlign
                                                                        .end,
                                                                style: const TextStyle(
                                                                  color: Color(
                                                                    0xFF168763,
                                                                  ),
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              3,
                                                            ),
                                                        color: Color(
                                                          0xFFE5E7EB,
                                                        ),
                                                      ),
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 8,
                                                            left: 15,
                                                            right: 15,
                                                          ),
                                                      width: double.infinity,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    3,
                                                                  ),
                                                              color:
                                                                  const Color(
                                                                    0xFF14AE5C,
                                                                  ),
                                                            ),
                                                            width:
                                                                double.infinity,
                                                            height: 6,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          left: 15,
                                                          right: 32,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Còn thiếu 7 câu mới có thể chuyển sang bước xem lại.",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFB45309,
                                                        ),
                                                        fontSize: 12,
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
                                                  color: Color(0xFF174D94),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                color: Color(0xFFFFFFFF),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 15,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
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
                                                            left: 15,
                                                            right: 15,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        children: [
                                                          InkWell(
                                                            onTap: () {
                                                              print('Pressed');
                                                            },
                                                            child: IntrinsicWidth(
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          18,
                                                                        ),
                                                                    color: Color(
                                                                      0xFFDBE6FB,
                                                                    ),
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets.only(
                                                                        top: 9,
                                                                        bottom:
                                                                            9,
                                                                        left:
                                                                            16,
                                                                        right:
                                                                            16,
                                                                      ),
                                                                  margin:
                                                                      const EdgeInsets.only(
                                                                        right:
                                                                            12,
                                                                      ),
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        "I",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF072C56,
                                                                          ),
                                                                          fontSize:
                                                                              14,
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
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 12,
                                                                    ),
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
                                                                        "Phần I – Nhiều lựa chọn",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF072C56,
                                                                          ),
                                                                          fontSize:
                                                                              15,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      "12 câu · 3,0 điểm",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF6B7280,
                                                                        ),
                                                                        fontSize:
                                                                            12,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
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
                                                                    0xFFD4E8D1,
                                                                  ),
                                                                ),
                                                                padding:
                                                                    const EdgeInsets.only(
                                                                      top: 3,
                                                                      bottom: 3,
                                                                      left: 10,
                                                                      right: 10,
                                                                    ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      "12/12",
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
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            3,
                                                          ),
                                                      color: Color(0xFF14AE5C),
                                                    ),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 10,
                                                          left: 15,
                                                          right: 45,
                                                        ),
                                                    height: 6,
                                                    width: double.infinity,
                                                    child: SizedBox(),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 10,
                                                          left: 15,
                                                        ),
                                                    child: Text(
                                                      "Đã đủ câu",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF6B7280,
                                                        ),
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 15,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                            child: InkWell(
                                                              onTap: () {
                                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const De11XemNhanhCauHoi()));
                                                              },
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    border: Border.all(
                                                                      color: Color(
                                                                        0xFF144497,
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
                                                                      const EdgeInsets.symmetric(
                                                                        vertical:
                                                                            9,
                                                                      ),
                                                                  margin:
                                                                      const EdgeInsets.only(
                                                                        right:
                                                                            8,
                                                                      ),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Container(
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        margin: const EdgeInsets.only(
                                                                          right:
                                                                              6,
                                                                        ),
                                                                        width:
                                                                            16,
                                                                        height:
                                                                            16,
                                                                        child: ClipRRect(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                          child: Image.network(
                                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/oza2cfkb_expires_30_days.png",
                                                                            fit:
                                                                                BoxFit.fill,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "Xem các câu",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF144497,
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
                                                                          10,
                                                                        ),
                                                                    color: Color(
                                                                      0xFFE5E7EB,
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
                                                                        "Đã đủ câu",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF9AA6BD,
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
                                                    vertical: 15,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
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
                                                            left: 15,
                                                            right: 15,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        children: [
                                                          InkWell(
                                                            onTap: () {
                                                              print('Pressed');
                                                            },
                                                            child: IntrinsicWidth(
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          18,
                                                                        ),
                                                                    color: Color(
                                                                      0xFFDBE6FB,
                                                                    ),
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets.only(
                                                                        top: 9,
                                                                        bottom:
                                                                            9,
                                                                        left:
                                                                            14,
                                                                        right:
                                                                            14,
                                                                      ),
                                                                  margin:
                                                                      const EdgeInsets.only(
                                                                        right:
                                                                            12,
                                                                      ),
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        "II",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF072C56,
                                                                          ),
                                                                          fontSize:
                                                                              14,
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
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 12,
                                                                    ),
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
                                                                        "Phần II – Đúng sai",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF072C56,
                                                                          ),
                                                                          fontSize:
                                                                              15,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      "4 câu · 4,0 điểm",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF6B7280,
                                                                        ),
                                                                        fontSize:
                                                                            12,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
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
                                                                      top: 3,
                                                                      bottom: 3,
                                                                      left: 10,
                                                                      right: 10,
                                                                    ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      "3/4",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFFB45309,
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
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              3,
                                                            ),
                                                        color: Color(
                                                          0xFFE5E7EB,
                                                        ),
                                                      ),
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 10,
                                                            left: 15,
                                                            right: 45,
                                                          ),
                                                      width: double.infinity,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            decoration:
                                                                BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        3,
                                                                      ),
                                                                  color: Color(
                                                                    0xFFF59E0B,
                                                                  ),
                                                                ),
                                                            width: 217,
                                                            height: 6,
                                                            child: SizedBox(),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 10,
                                                          left: 15,
                                                        ),
                                                    child: Text(
                                                      "Còn thiếu 1 câu",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFB45309,
                                                        ),
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 15,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                            child: InkWell(
                                                               onTap: () {
                                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const De11XemNhanhCauHoi()));
                                                              },
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    border: Border.all(
                                                                      color: Color(
                                                                        0xFF144497,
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
                                                                      const EdgeInsets.symmetric(
                                                                        vertical:
                                                                            9,
                                                                      ),
                                                                  margin:
                                                                      const EdgeInsets.only(
                                                                        right:
                                                                            8,
                                                                      ),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Container(
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        margin: const EdgeInsets.only(
                                                                          right:
                                                                              6,
                                                                        ),
                                                                        width:
                                                                            16,
                                                                        height:
                                                                            16,
                                                                        child: ClipRRect(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                          child: Image.network(
                                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fsv0rey2_expires_30_days.png",
                                                                            fit:
                                                                                BoxFit.fill,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "Xem các câu",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF144497,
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
                                                            child: InkWell(
                                                              onTap: () {
                                                               Navigator.push(context, MaterialPageRoute(builder: (context) => const De09ChonCauHoiChonChuyenDe()));
                                                              },
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          10,
                                                                        ),
                                                                    color: Color(
                                                                      0xFF144497,
                                                                    ),
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets.symmetric(
                                                                        vertical:
                                                                            8,
                                                                      ),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Container(
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        margin: const EdgeInsets.only(
                                                                          right:
                                                                              6,
                                                                        ),
                                                                        width:
                                                                            16,
                                                                        height:
                                                                            16,
                                                                        child: ClipRRect(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                          child: Image.network(
                                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/yggwu2lq_expires_30_days.png",
                                                                            fit:
                                                                                BoxFit.fill,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Flexible(
                                                                        child: Text(
                                                                          "Chọn từ ngân hàng",
                                                                          style: const TextStyle(
                                                                            color: Color(
                                                                              0xFFFFFFFF,
                                                                            ),
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
                                                                          maxLines:
                                                                              1,
                                                                          overflow:
                                                                              TextOverflow.ellipsis,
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
                                                ],
                                              ),
                                            ),
                                          ),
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
                                                    vertical: 15,
                                                  ),
                                              margin: const EdgeInsets.only(
                                                bottom: 29,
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
                                                            left: 15,
                                                            right: 15,
                                                          ),
                                                      width: double.infinity,
                                                      child: Row(
                                                        children: [
                                                          InkWell(
                                                            onTap: () {
                                                              print('Pressed');
                                                            },
                                                            child: IntrinsicWidth(
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          18,
                                                                        ),
                                                                    color: Color(
                                                                      0xFFDBE6FB,
                                                                    ),
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets.only(
                                                                        top: 9,
                                                                        bottom:
                                                                            9,
                                                                        left:
                                                                            12,
                                                                        right:
                                                                            12,
                                                                      ),
                                                                  margin:
                                                                      const EdgeInsets.only(
                                                                        right:
                                                                            12,
                                                                      ),
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        "III",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF072C56,
                                                                          ),
                                                                          fontSize:
                                                                              14,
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
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 12,
                                                                    ),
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
                                                                        "Phần III – Trả lời ngắn",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF072C56,
                                                                          ),
                                                                          fontSize:
                                                                              15,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      "6 câu · 3,0 điểm",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF6B7280,
                                                                        ),
                                                                        fontSize:
                                                                            12,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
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
                                                                    0xFFE5E7EB,
                                                                  ),
                                                                ),
                                                                padding:
                                                                    const EdgeInsets.only(
                                                                      top: 3,
                                                                      bottom: 3,
                                                                      left: 10,
                                                                      right: 10,
                                                                    ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      "0/6",
                                                                      style: TextStyle(
                                                                        color: Color(
                                                                          0xFF6B7280,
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
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            3,
                                                          ),
                                                      color: Color(0xFFE5E7EB),
                                                    ),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 10,
                                                          left: 15,
                                                          right: 45,
                                                        ),
                                                    height: 6,
                                                    width: double.infinity,
                                                    child: SizedBox(),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 10,
                                                          left: 15,
                                                        ),
                                                    child: Text(
                                                      "Chưa chọn câu nào",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF6B7280,
                                                        ),
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ),
                                                  IntrinsicHeight(
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 15,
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
                                                                          10,
                                                                        ),
                                                                    color: Color(
                                                                      0xFF144497,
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
                                                                            8,
                                                                      ),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Container(
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        margin: const EdgeInsets.only(
                                                                          right:
                                                                              6,
                                                                        ),
                                                                        width:
                                                                            16,
                                                                        height:
                                                                            16,
                                                                        child: ClipRRect(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                          child: Image.network(
                                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zodo0ggd_expires_30_days.png",
                                                                            fit:
                                                                                BoxFit.fill,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "Từ ngân hàng",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFFFFFFFF,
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
                                                            child: InkWell(
                                                              onTap: () {
                                                                print(
                                                                  'Pressed',
                                                                );
                                                              },
                                                              child: IntrinsicHeight(
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                    border: Border.all(
                                                                      color: Color(
                                                                        0xFF144497,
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
                                                                      const EdgeInsets.symmetric(
                                                                        vertical:
                                                                            9,
                                                                      ),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Container(
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        margin: const EdgeInsets.only(
                                                                          right:
                                                                              6,
                                                                        ),
                                                                        width:
                                                                            16,
                                                                        height:
                                                                            16,
                                                                        child: ClipRRect(
                                                                          borderRadius: BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                          child: Image.network(
                                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/dme4nkcp_expires_30_days.png",
                                                                            fit:
                                                                                BoxFit.fill,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "Ngẫu nhiên",
                                                                        style: TextStyle(
                                                                          color: Color(
                                                                            0xFF144497,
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
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {
                                                print('Pressed');
                                              },
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Color(0xFF159D31),
                                                      width: 1,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    color: Color(0xFFFFFFFF),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 13,
                                                      ),
                                                  margin: const EdgeInsets.only(
                                                    right: 16,
                                                  ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        "Lưu nháp",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF0B7124,
                                                          ),
                                                          fontSize: 16,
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
                                            child: InkWell(
                                              onTap: () {
                                                print('Pressed');
                                              },
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    color: Color(0xFFCBD5E1),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                      ),
                                                  width: double.infinity,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 11,
                                                            ),
                                                        child: Text(
                                                          "Tiếp tục",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFFFFFFFF,
                                                            ),
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                        width: 18,
                                                        height: 18,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kie58rwy_expires_30_days.png",
                                                            fit: BoxFit.fill,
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
class De07SoanDeTongQuanToanState extends State<De07SoanDeTongQuanToan > {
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
																			padding: const EdgeInsets.only( top: 36),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
														key: const ValueKey('admin-exam-back'),
														onTap: () => Navigator.maybePop(context),
														child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/y468mo88_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Soạn đề",
																						style: TextStyle(
																							color: Color(0xFF072C56),
																							fontSize: 20,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 17, left: 27),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Text(
																						"Đề thi thử THPT 2026 – Toán (Đề 01)",
																						style: TextStyle(
																							color: Color(0xFF144497),
																							fontSize: 13,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uraure49_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Thông tin",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/h1prg93f_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Cấu trúc",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFF072C56),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"3",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														Text(
																															"Chọn câu",
																															style: TextStyle(
																																color: Color(0xFF072C56),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF9AA6BD),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"4",
																																				style: TextStyle(
																																					color: Color(0xFF9AA6BD),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														Text(
																															"Xem lại",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 15),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 2),
																															child: Text(
																																"Đã chọn 15/22 câu",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 15,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: 83,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"6,0 / 10,0 điểm",
																															style: TextStyle(
																																color: Color(0xFF168763),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(3),
																												color: Color(0xFFE5E7EB),
																											),
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														width: 216,
																														height: 6,
																														child: SizedBox(),
																													),
																												]
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( left: 15, right: 32),
																										width: double.infinity,
																										child: Text(
																											"Còn thiếu 7 câu mới có thể chuyển sang bước xem lại.",
																											style: TextStyle(
																												color: Color(0xFFB45309),
																												fontSize: 12,
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 15),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDBE6FB),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 16, right: 16),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"I",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 14,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần I – Nhiều lựa chọn",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"12 câu · 3,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 12,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFD4E8D1),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"12/12",
																																			style: TextStyle(
																																				color: Color(0xFF168763),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(3),
																											color: Color(0xFF14AE5C),
																										),
																										margin: const EdgeInsets.only( bottom: 10, left: 15, right: 45),
																										height: 6,
																										width: double.infinity,
																										child: SizedBox(),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 15),
																										child: Text(
																											"Đã đủ câu",
																											style: TextStyle(
																												color: Color(0xFF6B7280),
																												fontSize: 12,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.symmetric(horizontal: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF144497),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 9),
																																	margin: const EdgeInsets.only( right: 8),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/oza2cfkb_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Xem các câu",
																																				style: TextStyle(
																																					color: Color(0xFF144497),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFE5E7EB),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 8),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"Đã đủ câu",
																																				style: TextStyle(
																																					color: Color(0xFF9AA6BD),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 15),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDBE6FB),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 14, right: 14),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"II",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 14,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần II – Đúng sai",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"4 câu · 4,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 12,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFFDE8CF),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"3/4",
																																			style: TextStyle(
																																				color: Color(0xFFB45309),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(3),
																												color: Color(0xFFE5E7EB),
																											),
																											margin: const EdgeInsets.only( bottom: 10, left: 15, right: 45),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFF59E0B),
																														),
																														width: 217,
																														height: 6,
																														child: SizedBox(),
																													),
																												]
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 15),
																										child: Text(
																											"Còn thiếu 1 câu",
																											style: TextStyle(
																												color: Color(0xFFB45309),
																												fontSize: 12,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.symmetric(horizontal: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF144497),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 9),
																																	margin: const EdgeInsets.only( right: 8),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fsv0rey2_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Xem các câu",
																																				style: TextStyle(
																																					color: Color(0xFF144497),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFF144497),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 8),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/yggwu2lq_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Chọn từ ngân hàng",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 15),
																							margin: const EdgeInsets.only( bottom: 29),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDBE6FB),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 12, right: 12),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"III",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 14,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần III – Trả lời ngắn",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"6 câu · 3,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 12,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFE5E7EB),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"0/6",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(3),
																											color: Color(0xFFE5E7EB),
																										),
																										margin: const EdgeInsets.only( bottom: 10, left: 15, right: 45),
																										height: 6,
																										width: double.infinity,
																										child: SizedBox(),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 15),
																										child: Text(
																											"Chưa chọn câu nào",
																											style: TextStyle(
																												color: Color(0xFF6B7280),
																												fontSize: 12,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.symmetric(horizontal: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFF144497),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 8),
																																	margin: const EdgeInsets.only( right: 8),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zodo0ggd_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Từ ngân hàng",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF144497),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 9),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/dme4nkcp_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Ngẫu nhiên",
																																				style: TextStyle(
																																					color: Color(0xFF144497),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF159D31),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Lưu nháp",
																												style: TextStyle(
																													color: Color(0xFF0B7124),
																													fontSize: 16,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					Expanded(
																						child: InkWell(
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFCBD5E1),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 11),
																												child: Text(
																													"Tiếp tục",
																													style: TextStyle(
																														color: Color(0xFFFFFFFF),
																														fontSize: 16,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kie58rwy_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																]
															),
														),
													),
												],
											)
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
