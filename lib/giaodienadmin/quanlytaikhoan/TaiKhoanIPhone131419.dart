import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131411.dart';
class TaiKhoanIPhone131419 extends StatefulWidget {
	const TaiKhoanIPhone131419({super.key});
	@override
	TaiKhoanIPhone131419State createState() => TaiKhoanIPhone131419State();
}
class TaiKhoanIPhone131419State extends State<TaiKhoanIPhone131419> {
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
											padding: const EdgeInsets.only( top: 36),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 11, left: 27, right: 46),
																width: double.infinity,
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 11),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rjd24lpy_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Thêm tài khoản quản trị viên",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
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
															padding: const EdgeInsets.only( top: 17),
															margin: const EdgeInsets.only( bottom: 31, left: 19, right: 19),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 1),
																			width: double.infinity,
																			child: Column(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 3, bottom: 3, left: 8, right: 8),
																												margin: const EdgeInsets.only( right: 8),
																												decoration: BoxDecoration(
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/o3yg7d5z_expires_30_days.png"),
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
																									Container(
																										color: Color(0xFFD9D9D9),
																										margin: const EdgeInsets.only( right: 7),
																										width: 89,
																										height: 2,
																										child: SizedBox(),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																												decoration: BoxDecoration(
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sug27cc2_expires_30_days.png"),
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
																								]
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 3),
																			width: double.infinity,
																			child: Column(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 72),
																										child: Text(
																											"Điền thông tin",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 10,
																												fontWeight: FontWeight.bold,
																											),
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
																			"Tài khoản đăng nhập",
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
																					hintText: "Nhập tài khoản",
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
																			"Mật khẩu",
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
																			padding: const EdgeInsets.symmetric(vertical: 5),
																			margin: const EdgeInsets.only( bottom: 52, left: 16, right: 16),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 23),
																						child: Text(
																							"Nhập mật khẩu",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 8),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/s18tsyk6_expires_30_days.png",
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
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Column(
																children: [
																	InkWell(
																		onTap: () { 
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => TaiKhoanIPhone131411()));
                                     },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0xFF728EE9),
																					),
																					padding: const EdgeInsets.only( top: 11, bottom: 11, left: 58, right: 58),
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