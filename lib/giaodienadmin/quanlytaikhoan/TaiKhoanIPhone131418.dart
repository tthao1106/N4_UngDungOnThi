import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131412.dart';
class TaiKhoanIPhone131418 extends StatefulWidget {
	const TaiKhoanIPhone131418({super.key});
	@override
	TaiKhoanIPhone131418State createState() => TaiKhoanIPhone131418State();
}
class TaiKhoanIPhone131418State extends State<TaiKhoanIPhone131418> {
	String textField1 = '';
	String textField2 = '';
	String textField3 = '';
	String textField4 = '';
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
															padding: const EdgeInsets.only( top: 36),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 11, left: 27, right: 27),
																				width: double.infinity,
																				child: Row(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
                                            InkWell(
                                              onTap: (){
                                                Navigator.pop(context);
                                              },
                                              child: 
																						Container(
																							margin: const EdgeInsets.only( right: 11),
																							width: 35,
																							height: 35,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2yxnfbuc_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
                                            ),
                                            Expanded(child: 
																						Container(
																							margin: const EdgeInsets.only( top: 3, right: 11),
																							child: Text(
																								"Thêm tài khoản học sinh",
																								style: TextStyle(
																									color: Color(0xFF072C56),
																									fontSize: 20,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
                                            ),
																						Container(
																							width: 35,
																							height: 35,
																							child: SizedBox(),
																						),
																					]
																				),
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x992540D8),
																					width: 2,
																				),
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 13),
																			margin: const EdgeInsets.only( bottom: 31, left: 19, right: 19),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 1, left: 40, right: 25),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 3, bottom: 3, left: 8, right: 8),
																												margin: const EdgeInsets.only( right: 8),
																												decoration: BoxDecoration(
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vdgmlxrb_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"1",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 15,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											color: Color(0xFFD9D9D9),
																											margin: const EdgeInsets.only( right: 7),
																											height: 2,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																												margin: const EdgeInsets.only( right: 7),
																												decoration: BoxDecoration(
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/shx3twz4_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"2",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 15,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											color: Color(0xFFD9D9D9),
																											margin: const EdgeInsets.only( right: 4),
																											height: 2,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																												decoration: BoxDecoration(
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zjnvz4hz_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"3",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 15,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 7, left: 19, right: 19),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Điền thông tin",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 10,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"Thông tin đăng nhập",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 10,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"Xác nhận",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 10,
																											fontWeight: FontWeight.bold,
																										),
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 13, left: 25),
																						child: Text(
																							"Họ và tên",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x80000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0x40D9D9D9),
																							),
																							margin: const EdgeInsets.only( bottom: 16, left: 16, right: 16),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField1 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Nhập họ và tên",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 13, left: 25),
																						child: Text(
																							"Email",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x80000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0x40D9D9D9),
																							),
																							margin: const EdgeInsets.only( bottom: 20, left: 16, right: 16),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField2 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Nhập Email",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 10, left: 25),
																						child: Text(
																							"Số điện thoại",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x80000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0x40D9D9D9),
																							),
																							margin: const EdgeInsets.only( bottom: 20, left: 16, right: 16),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField3 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Nhập số điện thoại",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 16, left: 25),
																						child: Text(
																							"Tỉnh / TP",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x80000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0x40D9D9D9),
																							),
																							margin: const EdgeInsets.only( bottom: 20, left: 16, right: 16),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField4 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Nhập Tỉnh / TP",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 13, left: 25),
																						child: Text(
																							"Trường",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x80000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0x40D9D9D9),
																							),
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																							margin: const EdgeInsets.only( bottom: 52, left: 16, right: 16),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Chọn trường ",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 16,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Container(
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ck17b7dw_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	InkWell(
																		onTap: () { 
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=> const TaiKhoanIPhone131412()));
                                     },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0xFF728EE9),
																					),
																					padding: const EdgeInsets.only( top: 11, bottom: 11, left: 58, right: 58),
																					margin: const EdgeInsets.only( bottom: 48),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Tiếp theo",
																								style: TextStyle(
																									color: Color(0xFF0E2C97),
																									fontSize: 18,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						]
																					),
																				),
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