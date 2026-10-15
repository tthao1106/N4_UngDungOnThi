import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/thongbao/CaiDatThongBao.dart';
import 'package:ungdungonthi/giaodienhocsinh/thongbao/ChiTietThongBao.dart';

class ThongBao extends StatefulWidget {
  const ThongBao({super.key});
  @override
  ThongBaoState createState() => ThongBaoState();
}

class ThongBaoState extends State<ThongBao> {
  bool _importantOnly = false;

  void _openDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChiTietThongBao()),
    );
  }

  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CaiDatThongBao()),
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
                    color: Color(0xFFFFFFFF),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment(-1, -1),
                                  end: Alignment(-1, 1),
                                  colors: [
                                    Color(0xFFFFFFFF),
                                    Color(0xB0F3EBEB),
                                  ],
                                ),
                              ),
                              padding: const EdgeInsets.only(top: 42),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 22,
                                        left: 7,
                                        right: 21,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 16,
                                            ),
                                            width: 24,
                                            height: 24,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ufikmt8e_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 18,
                                            ),
                                            child: Text(
                                              "Thông báo",
                                              style: TextStyle(
                                                color: Color(0xFF16202E),
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: _openSettings,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Container(
                                              width: 30,
                                              height: 30,
                                              child: Image.network(
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/auhgka6m_expires_30_days.png",
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 28,
                                        left: 19,
                                        right: 19,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    color: Color(0xFF4587E0),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 11,
                                                      ),
                                                  margin: const EdgeInsets.only(
                                                    right: 11,
                                                  ),
                                                  width: double.infinity,
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              left: 22,
                                                              right: 10,
                                                            ),
                                                        child: Text(
                                                          "Tất cả",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFFFFFFFF,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      IntrinsicWidth(
                                                        child: IntrinsicHeight(
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                  top: 4,
                                                                  bottom: 4,
                                                                  left: 3,
                                                                  right: 3,
                                                                ),
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  right: 2,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              image: DecorationImage(
                                                                image: NetworkImage(
                                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/9zansi5q_expires_30_days.png",
                                                                ),
                                                                fit:
                                                                    BoxFit.fill,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  "12",
                                                                  style: TextStyle(
                                                                    color: Color(
                                                                      0xFFFFFFFF,
                                                                    ),
                                                                    fontSize:
                                                                        10,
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
                                          ),
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  color: Color(0x8AD2D2D2),
                                                ),
                                                margin: const EdgeInsets.only(
                                                  right: 11,
                                                ),
                                                width: double.infinity,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            top: 12,
                                                            bottom: 12,
                                                            right: 2,
                                                          ),
                                                      child: Text(
                                                        "Chưa đọc",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            top: 1,
                                                          ),
                                                      width: 18,
                                                      height: 17,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/phk7nqae_expires_30_days.png",
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: InkWell(
                                              onTap: () => setState(
                                                () => _importantOnly =
                                                    !_importantOnly,
                                              ),
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    color: Color(0x8AD2D2D2),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 10,
                                                      ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        "Quan trọng",
                                                        style: TextStyle(
                                                          color: _importantOnly
                                                              ? Color(
                                                                  0xFF16202E,
                                                                )
                                                              : Color(
                                                                  0xFF5B6472,
                                                                ),
                                                          fontSize: 18,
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
                                  Container(
                                    margin: const EdgeInsets.only(
                                      bottom: 20,
                                      left: 24,
                                    ),
                                    child: Text(
                                      "Hôm nay",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: InkWell(
                                      onTap: _openDetails,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: Color(0xFFFFFFFF),
                                        ),
                                        padding: const EdgeInsets.only(
                                          left: 13,
                                          right: 13,
                                        ),
                                        margin: const EdgeInsets.only(
                                          bottom: 4,
                                          left: 23,
                                          right: 23,
                                        ),
                                        width: double.infinity,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              onTap: _openDetails,
                                              child: IntrinsicWidth(
                                                child: IntrinsicHeight(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                      color: Color(0xDEFFE2F5),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: 5,
                                                          bottom: 5,
                                                          left: 6,
                                                          right: 6,
                                                        ),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          top: 12,
                                                          right: 20,
                                                        ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          width: 43,
                                                          height: 43,
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/oznzdlb1_expires_30_days.png",
                                                            fit: BoxFit.fill,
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
                                                  margin: const EdgeInsets.only(
                                                    top: 18,
                                                    bottom: 18,
                                                    right: 33,
                                                  ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 9,
                                                            ),
                                                        child: Text(
                                                          "Nhắc lịch học",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: double.infinity,
                                                        child: Text(
                                                          "Bạn có lịch học Toán sau 30 phút.",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF5B6472,
                                                            ),
                                                            fontSize: 14,
                                                          ),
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
                                                  margin: const EdgeInsets.only(
                                                    top: 22,
                                                    right: 8,
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 15,
                                                            ),
                                                        child: Text(
                                                          "10:00",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF5B6472,
                                                            ),
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 10,
                                                        height: 10,
                                                        child: Image.network(
                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/grr9o1tn_expires_30_days.png",
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                top: 32,
                                              ),
                                              width: 19,
                                              height: 19,
                                              child: Image.network(
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/owpy2fmp_expires_30_days.png",
                                                fit: BoxFit.fill,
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
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xB8E7F4FC),
                                      ),
                                      padding: const EdgeInsets.only(
                                        left: 13,
                                        right: 13,
                                      ),
                                      margin: const EdgeInsets.only(
                                        bottom: 3,
                                        left: 23,
                                        right: 23,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                            onTap: _openDetails,
                                            child: IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                    color: Color(0xDEDBEAFF),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 4,
                                                        bottom: 4,
                                                        left: 5,
                                                        right: 5,
                                                      ),
                                                  margin: const EdgeInsets.only(
                                                    top: 12,
                                                    right: 19,
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        width: 44,
                                                        height: 44,
                                                        child: Image.network(
                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/y9spq8d2_expires_30_days.png",
                                                          fit: BoxFit.fill,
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
                                                margin: const EdgeInsets.only(
                                                  top: 18,
                                                  bottom: 18,
                                                  right: 27,
                                                ),
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 10,
                                                          ),
                                                      child: Text(
                                                        "Bài tập mới",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Giáo viên đã đăng bài tập “Hàm số” cho môn Toán.",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 14,
                                                        ),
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
                                                margin: const EdgeInsets.only(
                                                  top: 22,
                                                  right: 6,
                                                ),
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 15,
                                                          ),
                                                      child: Text(
                                                        "08:30",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 10,
                                                      height: 10,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1bukvbyt_expires_30_days.png",
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 32,
                                            ),
                                            width: 19,
                                            height: 19,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/vb0fdpwn_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFFFFFFF),
                                      ),
                                      padding: const EdgeInsets.only(
                                        left: 13,
                                        right: 13,
                                      ),
                                      margin: const EdgeInsets.only(
                                        bottom: 23,
                                        left: 23,
                                        right: 23,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                            onTap: _openDetails,
                                            child: IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                    color: Color(0xF0FFF5E2),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 7,
                                                        bottom: 7,
                                                        left: 8,
                                                        right: 8,
                                                      ),
                                                  margin: const EdgeInsets.only(
                                                    top: 12,
                                                    right: 19,
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        width: 39,
                                                        height: 39,
                                                        child: Image.network(
                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/e5zusmvi_expires_30_days.png",
                                                          fit: BoxFit.fill,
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
                                                margin: const EdgeInsets.only(
                                                  top: 14,
                                                  bottom: 14,
                                                  right: 21,
                                                ),
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 7,
                                                          ),
                                                      child: Text(
                                                        "Nhắc lịch học",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Bạn đã hoàn thành bài kiểm tra “Tiếng anh”. Điểm: 8.5/10.",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 14,
                                                        ),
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
                                                margin: const EdgeInsets.only(
                                                  top: 22,
                                                  right: 8,
                                                ),
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 15,
                                                          ),
                                                      child: Text(
                                                        "07:15",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 10,
                                                      height: 10,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/wqf7nnq9_expires_30_days.png",
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 32,
                                            ),
                                            width: 19,
                                            height: 19,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fzowx45w_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                      bottom: 12,
                                      left: 20,
                                    ),
                                    child: Text(
                                      "Hôm qua",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xB8E7F4FC),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 12,
                                        bottom: 12,
                                        left: 13,
                                        right: 13,
                                      ),
                                      margin: const EdgeInsets.only(
                                        bottom: 3,
                                        left: 21,
                                        right: 21,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                            onTap: _openDetails,
                                            child: IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                    color: Color(0xDEEFDBFF),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 3,
                                                        bottom: 3,
                                                        left: 4,
                                                        right: 4,
                                                      ),
                                                  margin: const EdgeInsets.only(
                                                    right: 18,
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        width: 46,
                                                        height: 46,
                                                        child: Image.network(
                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zezcab3g_expires_30_days.png",
                                                          fit: BoxFit.fill,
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
                                                margin: const EdgeInsets.only(
                                                  right: 21,
                                                ),
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 9,
                                                            left: 1,
                                                          ),
                                                      child: Text(
                                                        "Nhắc ôn tập",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Đã đến lúc ôn lại các câu sai của môn Toán học.",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          IntrinsicWidth(
                                            child: IntrinsicHeight(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 7,
                                                        ),
                                                    child: Text(
                                                      "Hôm qua, 20:00",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF5B6472,
                                                        ),
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          left: 72,
                                                        ),
                                                    width: 19,
                                                    height: 19,
                                                    child: Image.network(
                                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ep6y5h1d_expires_30_days.png",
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
                                  IntrinsicWidth(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: Color(0xB8E7F4FC),
                                        ),
                                        padding: const EdgeInsets.only(
                                          top: 12,
                                          bottom: 12,
                                          left: 13,
                                          right: 13,
                                        ),
                                        margin: const EdgeInsets.only(
                                          bottom: 33,
                                          left: 23,
                                          right: 23,
                                        ),
                                        width: double.infinity,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              onTap: _openDetails,
                                              child: IntrinsicWidth(
                                                child: IntrinsicHeight(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                      color: Color(0xDEDDFFDB),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: 4,
                                                          bottom: 4,
                                                          left: 5,
                                                          right: 5,
                                                        ),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          right: 17,
                                                        ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          width: 44,
                                                          height: 44,
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/44hhvy3q_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  margin: const EdgeInsets.only(
                                                    right: 6,
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 9,
                                                              right: 13,
                                                            ),
                                                        child: Text(
                                                          "Chế độ tập trung",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 157,
                                                        child: Text(
                                                          "Bạn đã hoàn thành phiên tập trung 25 phút.",
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF5B6472,
                                                            ),
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 8,
                                                          ),
                                                      child: Text(
                                                        "Hôm qua, 20:00",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5B6472,
                                                          ),
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            left: 72,
                                                          ),
                                                      width: 19,
                                                      height: 19,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/v3gpigqa_expires_30_days.png",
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
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      color: Color(0xFFFFFFFF),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: InkWell(
                                              onTap: () =>
                                                  navigateToStudentSection(
                                                    context,
                                                    StudentSection.home,
                                                  ),
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 7,
                                                      ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 4,
                                                            ),
                                                        width: 56,
                                                        height: 32,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/riml4los_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(
                                                        "Trang chủ",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF49454F,
                                                          ),
                                                          fontSize: 12,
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
                                              onTap: () =>
                                                  navigateToStudentSection(
                                                    context,
                                                    StudentSection.exams,
                                                  ),
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 7,
                                                      ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 4,
                                                            ),
                                                        width: 56,
                                                        height: 32,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/i2b8huou_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(
                                                        "Đề thi",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF49454F,
                                                          ),
                                                          fontSize: 12,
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
                                              onTap: () =>
                                                  navigateToStudentSection(
                                                    context,
                                                    StudentSection.schedule,
                                                  ),
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 7,
                                                      ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 4,
                                                            ),
                                                        width: 56,
                                                        height: 32,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/slafowin_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(
                                                        "Lịch học",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF49454F,
                                                          ),
                                                          fontSize: 12,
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
                                              onTap: () =>
                                                  navigateToStudentSection(
                                                    context,
                                                    StudentSection.documents,
                                                  ),
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 7,
                                                      ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 4,
                                                            ),
                                                        width: 56,
                                                        height: 32,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tb1tmmvx_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(
                                                        "Tài liệu",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF49454F,
                                                          ),
                                                          fontSize: 12,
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
                                              onTap: () =>
                                                  navigateToStudentSection(
                                                    context,
                                                    StudentSection.profile,
                                                  ),
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 7,
                                                      ),
                                                  width: double.infinity,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 4,
                                                            ),
                                                        width: 56,
                                                        height: 32,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/2t9tbyvq_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      Text(
                                                        "Cá nhân",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF49454F,
                                                          ),
                                                          fontSize: 12,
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
