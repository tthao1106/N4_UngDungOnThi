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
															padding: const EdgeInsets.symmetric(vertical: 61),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 10),
																		width: 280,
																		height: 280,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/7l6hgksg_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 58),
																		child: Text(
																			"Chào mừng!",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 36,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => DangNhapIPhone131424(),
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
																					borderRadius: BorderRadius.circular(25),
																					color: Color(0xFFFFFFFF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 12),
																				margin: const EdgeInsets.only( bottom: 23, left: 45, right: 45),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Tạo tài khoản",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 24,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => DangNhapIPhone13142(),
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
																					borderRadius: BorderRadius.circular(25),
																					color: Color(0xFFCFF6F8),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 12),
																				margin: const EdgeInsets.only( bottom: 180, left: 45, right: 45),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Đăng nhập",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 24,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ChonRole(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "Đăng nhập với tư cách khác",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 12,
																		),
																	),
																
                                  )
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