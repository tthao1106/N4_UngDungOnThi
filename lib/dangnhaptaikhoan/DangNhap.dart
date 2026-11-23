import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/ChonRole.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone13142.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131424.dart';
class DangNhap extends StatefulWidget {
	const DangNhap({super.key});
	@override
	DangNhapState createState() => DangNhapState();
}
class DangNhapState extends State<DangNhap> {

  Widget ButtonForAll(String text, VoidCallback onPressed,{
    Color backgroundColor = Colors.white,
    Color textColor = Colors.black,
    Color borderColor = Colors.black,
  }) 
  {
    return SizedBox(
      width: double.infinity,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 15),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderColor, width: 1)
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        
      )
    );
  }
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Container(
        color: Color(0xFFF6F3F0),
        margin: EdgeInsets.only(top: 20),
        width: double.infinity,
        child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          Image.asset('assets/images/login_logo.png', width: 320, height: 320),
          SizedBox(height: 15),
          Container(child: Text("Ứng dụng ôn thi THPTQG", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25))),
          SizedBox(height:20),
          ButtonForAll('Đăng ký tài khoản', () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => DangNhapIPhone131424()));
          }),
          SizedBox(height: 20),
          ButtonForAll('Đăng nhập', () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => DangNhapIPhone13142()));
          }, backgroundColor: Color(0xFFCCFBFA), textColor: Color(0xFF007979), borderColor: Color(0xFF007979)),
        ],)
        )
      )
		);
	}
}