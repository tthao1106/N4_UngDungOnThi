import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131427.dart';
class DangNhapIPhone131425 extends StatefulWidget {
	const DangNhapIPhone131425({super.key});
	@override
	DangNhapIPhone131425State createState() => DangNhapIPhone131425State();
}
class DangNhapIPhone131425State extends State<DangNhapIPhone131425> {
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
															padding: const EdgeInsets.only( top: 102),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 13),
																		width: 150,
																		height: 150,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xke7uwkz_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 13),
																		child: Text(
																			"Nhập mã xác thực ",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 24,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 23),
																		width: 210,
																		child: Text(
																			"Mã gồm 6 số đã được gửi đến ...............................",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 15,
																			),
																			textAlign: TextAlign.center,
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 23, left: 25, right: 25),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x61000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( right: 7),
																							height: 60,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x61000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( right: 7),
																							height: 60,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x61000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( right: 7),
																							height: 60,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x61000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( right: 7),
																							height: 60,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x61000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( right: 7),
																							height: 60,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x61000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							height: 60,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 30),
																		child: Text(
																			"Mã hết hạn sau 05:00",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 15,
																			),
																		),
																	),
																	InkWell(
																		onTap: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context) => DangNhapIPhone131427()),);
                            },
																		child: IntrinsicWidth(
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
																					padding: const EdgeInsets.only( top: 10, bottom: 10, left: 64, right: 64),
																					margin: const EdgeInsets.only( bottom: 23),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [

																							Text(
																								"Xác nhận",
																								style: TextStyle(
																									color: Color(0xFFFFFFFF),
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
																	Container(
																		margin: const EdgeInsets.only( bottom: 13),
																		child: Text(
																			"Gửi lại mã",
																			style: TextStyle(
																				color: Color(0xFF0E4974),
																				fontSize: 13,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 48),
																		child: Text(
																			"Đổi Email hoặc số điện thoại",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 15,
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