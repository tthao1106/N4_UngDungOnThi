import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131422.dart';
class TaiKhoanIPhone131423 extends StatefulWidget {
	const TaiKhoanIPhone131423({super.key});
	@override
	TaiKhoanIPhone131423State createState() => TaiKhoanIPhone131423State();
}
class TaiKhoanIPhone131423State extends State<TaiKhoanIPhone131423> {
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
											padding: const EdgeInsets.symmetric(vertical: 40),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 38, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 16),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/bbwoz461_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Chỉnh sửa thông tin",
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
															padding: const EdgeInsets.symmetric(vertical: 25),
															margin: const EdgeInsets.only( bottom: 26, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 13, left: 24),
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
																			margin: const EdgeInsets.only( bottom: 16, left: 15, right: 15),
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
																					hintText: "Nguyễn Văn A",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 16, right: 16),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 13, left: 24),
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
																			margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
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
																					hintText: "nguyenvana@gmail.com",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 16, right: 16),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 10, left: 24),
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
																			margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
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
																					hintText: "0123456789",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 16, right: 16),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 16, left: 24),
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
																			margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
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
																					hintText: "Hà Nội",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 16, right: 16),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 13, left: 24),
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
																			padding: const EdgeInsets.only( top: 10, bottom: 10, left: 16, right: 16),
																			margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"THPT Nguyễn Du",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/t3h97cqr_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 16, left: 24),
																		child: Text(
																			"Môn giảng dạy",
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
																			padding: const EdgeInsets.symmetric(vertical: 10),
																			margin: const EdgeInsets.only( bottom: 20, left: 11, right: 11),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 25),
																						child: Text(
																							"Toán",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 12),
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2re55r89_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( left: 24),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 11),
																							width: 24,
																							height: 24,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/z3hj9x2k_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Trưởng bộ môn ",
																							style: TextStyle(
																								color: Color(0xFF0E35C2),
																								fontSize: 15,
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
															margin: const EdgeInsets.symmetric(horizontal: 47),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	InkWell(
																		onTap: () { 
                                      Navigator.pop(context);
                                     },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0x33000000),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0xFFEFD6D6),
																					),
																					padding: const EdgeInsets.only( top: 10, bottom: 10, left: 45, right: 45),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Hủy",
																								style: TextStyle(
																									color: Color(0xFF3A1818),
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
																	InkWell(
																		// onTap: () { 
                                    //   Navigator.push(context, MaterialPageRoute(builder: (context) => TaiKhoanIPhone131422()));
                                    //  },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0xD10B7024),
																					),
																					padding: const EdgeInsets.only( top: 10, bottom: 10, left: 45, right: 45),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Lưu",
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