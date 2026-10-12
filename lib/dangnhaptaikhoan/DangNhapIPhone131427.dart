import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TrangChu.dart';

class DangNhapIPhone131427 extends StatefulWidget {
  const DangNhapIPhone131427({super.key});
  @override
  DangNhapIPhone131427State createState() => DangNhapIPhone131427State();
}

class DangNhapIPhone131427State extends State<DangNhapIPhone131427> {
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              padding: const EdgeInsets.only(top: 171),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  IntrinsicWidth(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          bottom: 61,
                                        ),
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Column(
                                              children: [
                                                Container(
                                                  width: 120,
                                                  height: 120,
                                                  child: Image.network(
                                                    "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/bh7rop0k_expires_30_days.png",
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Positioned(
                                              bottom: 0,
                                              right: 0,
                                              width: 80,
                                              height: 80,
                                              child: Container(
                                                transform:
                                                    Matrix4.translationValues(
                                                      27,
                                                      40,
                                                      0,
                                                    ),
                                                width: 80,
                                                height: 80,
                                                child: Image.network(
                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/e0ry8udi_expires_30_days.png",
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 7),
                                    child: Text(
                                      "Tạo tài khoản thành công",
                                      style: TextStyle(
                                        color: Color(0xFF0C742A),
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 32),
                                    child: Text(
                                      "Chào mừng bạn!",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 24,
                                      ),
                                    ),
                                  ),

                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TrangChu(),
                                        ),
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(25),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: const Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(25),
                                        color: const Color(0xFF0D4973),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 54,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 13),
                                      child: const Text(
                                        "Bắt đầu học",
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 48),
                                    child: Text(
                                      "Để sau",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 15,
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
