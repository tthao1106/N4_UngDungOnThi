import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131426.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone131427.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone13143.dart';



class DangNhapIPhone13142 extends StatefulWidget {
  const DangNhapIPhone13142({super.key});
  @override
  DangNhapIPhone13142State createState() => DangNhapIPhone13142State();
}

class DangNhapIPhone13142State extends State<DangNhapIPhone13142> {
  String textField1 = '';
  String textField2 = '';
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
                    color: Color(0xFFF6F3F0),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              padding: const EdgeInsets.only(top: 68),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    width: 280,
                                    height: 280,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fg77nrb1_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 11),
                                    child: Text(
                                      "Welcome back!",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 36,
                                        fontWeight: FontWeight.bold,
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
                                        bottom: 20,
                                        left: 15,
                                        right: 15,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 17,
                                              right: 20,
                                            ),
                                            width: 25,
                                            height: 23,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/46g8cj5f_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.only(
                                                  right: 4,
                                                ),
                                                width: double.infinity,
                                                child: TextField(
                                                  style: TextStyle(
                                                    color: Color(0xFF000000),
                                                    fontSize: 16,
                                                  ),
                                                  onChanged: (value) {
                                                    setState(() {
                                                      textField1 = value;
                                                    });
                                                  },
                                                  decoration: InputDecoration(
                                                    hintText:
                                                        "Email / Số điện thoại  ",
                                                    isDense: true,
                                                    contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 18,
                                                        ),
                                                    border: InputBorder.none,
                                                    focusedBorder:
                                                        InputBorder.none,
                                                    filled: false,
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
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFFFFFFF),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 12,
                                        bottom: 12,
                                        left: 17,
                                        right: 17,
                                      ),
                                      margin: const EdgeInsets.only(
                                        bottom: 10,
                                        left: 13,
                                        right: 13,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              right: 17,
                                            ),
                                            width: 30,
                                            height: 30,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/spu39y0u_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Text(
                                            "Mật khẩu",
                                            style: TextStyle(
                                              color: Color(0xFF000000),
                                              fontSize: 16,
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          Container(
                                            width: 30,
                                            height: 30,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5hne8oi0_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 23,
                                        left: 20,
                                        right: 20,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              right: 15,
                                            ),
                                            width: 20,
                                            height: 20,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kbl2te2r_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Text(
                                            "Nhớ tài khoản",
                                            style: TextStyle(
                                              color: Color(0xFF17449E),
                                              fontSize: 15,
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => DangNhapIPhone13143(),
                                                ),
                                              );
                                            },
                                            child: Text(
                                              "Quên mật khẩu?",
                                              style: TextStyle(
                                                color: Color(0xFF17449F),
                                                fontSize: 15,
                                            ),
                                          ),
                                      ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => DangNhapIPhone131427(),
                                        ),
                                      );
              
                                    },
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xFF000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            25,
                                          ),
                                          color: Color(0xFF0D4973),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 15,
                                        ),
                                        margin: const EdgeInsets.only(
                                          bottom: 20,
                                          left: 43,
                                          right: 43,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          children: [
                                            Text(
                                              "Đăng nhập",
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
                                        bottom: 53,
                                        left: 13,
                                        right: 13,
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
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d69l2w08_expires_30_days.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              alignment: Alignment.center,
                                              margin: const EdgeInsets.only(
                                                right: 4,
                                              ),
                                              width: double.infinity,
                                              child: InkWell(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          DangNhapIPhone131426(),
                                                    ),
                                                  );
                                                },
                                                child: const Center(
                                                  child: Text(
                                                    "Đăng nhập với Google",
                                                    style: TextStyle(
                                                      color: Color(0xFF0E4974),
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 48),
                                    child: Text(
                                      "Bạn chưa có tài khoản? Liên hệ quản trị viên",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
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
