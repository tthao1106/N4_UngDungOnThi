import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhap32DatLaiMatKhauThanhCong.dart';
class DangNhapIPhone13144 extends StatefulWidget {
	const DangNhapIPhone13144({super.key});
	@override
	DangNhapIPhone13144State createState() => DangNhapIPhone13144State();
}
class DangNhapIPhone13144State extends State<DangNhapIPhone13144> {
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
											padding: const EdgeInsets.only( top: 36),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Container(
														margin: const EdgeInsets.only( left: 27),
														width: 35,
														height: 35,
														child: Image.network(
															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/var7xk93_expires_30_days.png",
															fit: BoxFit.fill,
														)
													),
													Container(
														margin: const EdgeInsets.only( bottom: 10, left: 25, right: 25),
														height: 177,
														width: double.infinity,
														child: Image.network(
															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vucptaku_expires_30_days.png",
															fit: BoxFit.fill,
														)
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 10),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Đặt lại mật khẩu",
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
														margin: const EdgeInsets.only( bottom: 45, left: 46, right: 46),
														width: double.infinity,
														child: Text(
															"Tạo mật khẩu mới cho tài khoản của bạn",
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
															padding: const EdgeInsets.only( top: 12, bottom: 12, left: 25, right: 25),
															margin: const EdgeInsets.only( bottom: 31, left: 19, right: 19),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Mật khẩu mới",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 16,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ozs4jj3z_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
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
															padding: const EdgeInsets.only( top: 12, bottom: 12, left: 25, right: 25),
															margin: const EdgeInsets.only( bottom: 43, left: 19, right: 19),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Nhập lại mật khẩu",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 16,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qsksetdd_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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
																margin: const EdgeInsets.only( bottom: 48, left: 45, right: 45),
																width: double.infinity,
																child: Column(
																	children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => DangNhap32DatLaiMatKhauThanhCong(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        "Đặt lại",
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