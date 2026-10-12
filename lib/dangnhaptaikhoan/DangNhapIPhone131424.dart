import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131425.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131426.dart';

class DangNhapIPhone131424 extends StatefulWidget {
  const DangNhapIPhone131424({super.key});
  @override
  DangNhapIPhone131424State createState() => DangNhapIPhone131424State();
}

class DangNhapIPhone131424State extends State<DangNhapIPhone131424> {
  String textField1 = '';
  String textField2 = '';
  String textField3 = '';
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
                                  bottom: 82,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(right: 23),
                                      width: 35,
                                      height: 35,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/eujcwrqh_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Tạo tài khoản",
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 24,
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
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xFF000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xFFFFFFFF),
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 30,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: TextField(
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    textField1 = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Họ và tên",
                                  isDense: true,
                                  contentPadding: const EdgeInsets.only(
                                    top: 15,
                                    bottom: 15,
                                    left: 29,
                                    right: 29,
                                  ),
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  filled: false,
                                ),
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xFF000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xFFFFFFFF),
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 30,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: TextField(
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    textField2 = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Email / Số điện thoại",
                                  isDense: true,
                                  contentPadding: const EdgeInsets.only(
                                    top: 15,
                                    bottom: 15,
                                    left: 29,
                                    right: 29,
                                  ),
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  filled: false,
                                ),
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xFF000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xFFFFFFFF),
                              ),
                              padding: const EdgeInsets.only(
                                top: 12,
                                bottom: 12,
                                left: 29,
                                right: 29,
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 33,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Mật khẩu",
                                    style: TextStyle(
                                      color: Color(0xFF000000),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lp9tkkir_expires_30_days.png",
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
                                border: Border.all(
                                  color: Color(0xFF000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xFFFFFFFF),
                              ),
                              padding: const EdgeInsets.only(
                                top: 12,
                                bottom: 12,
                                left: 29,
                                right: 29,
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 20,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Nhập lại mật khẩu",
                                    style: TextStyle(
                                      color: Color(0xFF000000),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/adoowrc3_expires_30_days.png",
                                      fit: BoxFit.fill,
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
                                  bottom: 47,
                                  left: 27,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(right: 13),
                                      width: 20,
                                      height: 20,
                                      child: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/jyd1l4i5_expires_30_days.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Container(
                                      width: 248,
                                      child: Text(
                                        "Tôi đồng ý với điều khoản sử dụng và chính sách bảo mật",
                                        style: TextStyle(
                                          color: Color(0xFF000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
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
                              Navigator.push(context,MaterialPageRoute(builder: (context) => DangNhapIPhone131425()),);
                            },
                            child: IntrinsicHeight(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xFF000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(25),
                                  color: Color(0xFF0D4973),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 15,
                                ),
                                margin: const EdgeInsets.only(
                                  bottom: 20,
                                  left: 45,
                                  right: 45,
                                ),
                                width: double.infinity,
                                child: Column(
                                  children: [
                                    Text(
                                      "Đăng ký",
                                      style: TextStyle(
                                        color: Color(0xFFFFFFFF),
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
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xFF000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xFFFFFFFF),
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 48,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      left: 29,
                                      right: 23,
                                    ),
                                    width: 35,
                                    height: 35,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2bhc5642_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.only(right: 4),
                                      width: double.infinity,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => DangNhapIPhone131426(),
                                            ),
                                          );
                                        },
                                        child: const Center(
                                          child: Text(
                                            "Đăng nhập với Google",
                                            style: TextStyle(
                                              color: Color(0xFF0E4974),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
