import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/taptrung/TaoPhienHoc.dart';
import 'package:ungdungonthi/giaodienhocsinh/taptrung/TapTrungMon.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';

class ChonMonHoc extends StatefulWidget {
  const ChonMonHoc({super.key});
  @override
  ChonMonHocState createState() => ChonMonHocState();
}

class ChonMonHocState extends State<ChonMonHoc> {
  void _openFocusSubject() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TapTrungMon()),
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
                    color: Color(0xFFEEF1F7),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              color: Color(0xFFFCFCFC),
                              padding: const EdgeInsets.symmetric(vertical: 19),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      left: 20,
                                      right: 10,
                                    ),
                                    child: StudentBackButton(
                                      icon: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/md93sqqp_expires_30_days.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Chế độ tập trung",
                                    style: TextStyle(
                                      color: Color(0xFF202124),
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      color: Color(0xFF007979),
                                      padding: const EdgeInsets.only(top: 14),
                                      width: double.infinity,
                                      child: Column(
                                        children: [
                                          IntrinsicHeight(
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 37,
                                                left: 16,
                                                right: 16,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "D-256",
                                                    style: TextStyle(
                                                      color: Color(0xFFFFFFFF),
                                                      fontSize: 15,
                                                    ),
                                                  ),
                                                  Text(
                                                    "06/10/2026",
                                                    style: TextStyle(
                                                      color: Color(0xFFFFFFFF),
                                                      fontSize: 15,
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 41,
                                                    height: 18,
                                                    child: SizedBox(),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 69,
                                            ),
                                            child: Text(
                                              "0:00:00",
                                              style: TextStyle(
                                                color: Color(0xFFFFFFFF),
                                                fontSize: 45,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      color: Color(0xFFFFF5F8),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 32,
                                      ),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                            onTap: _openFocusSubject,
                                            child: IntrinsicHeight(
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                  top: 12,
                                                  bottom: 12,
                                                  left: 26,
                                                  right: 26,
                                                ),
                                                width: double.infinity,
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            right: 27,
                                                          ),
                                                      width: 46,
                                                      height: 48,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/crwojjbk_expires_30_days.png",
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                    Text(
                                                      "Ngữ Văn",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFE36A6A,
                                                        ),
                                                        fontSize: 22,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        width: double.infinity,
                                                        child: SizedBox(),
                                                      ),
                                                    ),
                                                    Text(
                                                      "0:00:00",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFEE9D9D,
                                                        ),
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: _openFocusSubject,
                                            child: IntrinsicHeight(
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                  top: 12,
                                                  bottom: 12,
                                                  left: 26,
                                                  right: 26,
                                                ),
                                                width: double.infinity,
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            right: 27,
                                                          ),
                                                      width: 46,
                                                      height: 48,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/k7i7mkib_expires_30_days.png",
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                    Text(
                                                      "Toán",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFE36A6A,
                                                        ),
                                                        fontSize: 22,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        width: double.infinity,
                                                        child: SizedBox(),
                                                      ),
                                                    ),
                                                    Text(
                                                      "0:00:00",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFEE9D9D,
                                                        ),
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: _openFocusSubject,
                                            child: IntrinsicHeight(
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                  top: 12,
                                                  bottom: 12,
                                                  left: 26,
                                                  right: 26,
                                                ),
                                                margin: const EdgeInsets.only(
                                                  bottom: 244,
                                                ),
                                                width: double.infinity,
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            right: 27,
                                                          ),
                                                      width: 46,
                                                      height: 48,
                                                      child: Image.network(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/8iaad4q7_expires_30_days.png",
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                    Text(
                                                      "Tiếng Anh",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFE36A6A,
                                                        ),
                                                        fontSize: 22,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        width: double.infinity,
                                                        child: SizedBox(),
                                                      ),
                                                    ),
                                                    Text(
                                                      "0:00:00",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFEE9D9D,
                                                        ),
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const TaoPhienHoc(),
                                                ),
                                              );
                                            },
                                            child: IntrinsicHeight(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  color: Color(0xFFEF5DA8),
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 18,
                                                    ),
                                                margin: const EdgeInsets.only(
                                                  left: 30,
                                                  right: 19,
                                                ),
                                                width: double.infinity,
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      "Tạo phiên học",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFFFFFFF,
                                                        ),
                                                        fontSize: 22,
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
