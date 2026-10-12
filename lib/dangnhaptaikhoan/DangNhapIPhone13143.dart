import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone13142.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIPhone13144.dart';  
class DangNhapIPhone13143 extends StatefulWidget {
	const DangNhapIPhone13143({super.key});
	@override
	DangNhapIPhone13143State createState() => DangNhapIPhone13143State();
}
class DangNhapIPhone13143State extends State<DangNhapIPhone13143> {
	String textField1 = '';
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
											padding: const EdgeInsets.only( top: 71),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 25, right: 25),
														height: 177,
														width: double.infinity,
														child: Image.network(
															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ysltkxmp_expires_30_days.png",
															fit: BoxFit.fill,
														)
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 15),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Quên mật khẩu?",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 36,
																			fontWeight: FontWeight.bold,
																		),
																	),
																]
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 52, left: 31, right: 16),
														width: double.infinity,
														child: Text(
															"Nhập email của bạn chúng tôi sẽ gửi liên kết đặt lại mật khẩu",
															style: TextStyle(
																color: Color(0xFF528869),
																fontSize: 20,
															),
															textAlign: TextAlign.center,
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
															margin: const EdgeInsets.only( bottom: 15, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 25, right: 20),
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ozngn8eu_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				alignment: Alignment.center,
																				margin: const EdgeInsets.only( right: 4),
																				width: double.infinity,
																				child: TextField(
																					style: TextStyle(
																						color: Color(0xFF000000),
																						fontSize: 16,
																					),
																					onChanged: (value) { 
																						setState(() { textField1 = value; });
																					},
																					decoration: InputDecoration(
																						hintText: "Email   ",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 18),
																						border: InputBorder.none,
																						focusedBorder: InputBorder.none,
																						filled: false,
																					),
																				),
																			),
																		),
																	),
																]
															),
														),
													),
													InkWell(
														onTap: () { print('Pressed'); },
														child: IntrinsicHeight(
															child: Container(
																decoration: BoxDecoration(
																	border: Border.all(
																		color: Color(0xFF000000),
																		width: 1,
																	),
																	borderRadius: BorderRadius.circular(10),
																	color: Color(0xFF0E4974),
																),
																padding: const EdgeInsets.symmetric(vertical: 15),
																margin: const EdgeInsets.only( bottom: 55, left: 40, right: 40),
																width: double.infinity,
																child: Column(
																	children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => DangNhapIPhone13144(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        "Gửi liên kết",
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
																	
																	]
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Column(
																children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => DangNhapIPhone13142(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "Quay lại trang đăng nhập",
                                      style: TextStyle(
                                        color: Color(0xFF0E4974),
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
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