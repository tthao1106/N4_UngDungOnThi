import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi14ChiTietCauHoiNhieuLuaChon.dart';
class CauHoi29SuaCauHoiNhieuLuaChon extends StatefulWidget {
	const CauHoi29SuaCauHoiNhieuLuaChon({super.key});
	@override
	CauHoi29SuaCauHoiNhieuLuaChonState createState() => CauHoi29SuaCauHoiNhieuLuaChonState();
}
class CauHoi29SuaCauHoiNhieuLuaChonState extends State<CauHoi29SuaCauHoiNhieuLuaChon> {
	String textField1 = '';
	String textField2 = '';
	String textField3 = '';
	String textField4 = '';
	String textField5 = '';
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
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			onTap: () { Navigator.maybePop(context); },
																			child: Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ws7nq11s_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		),
																		Text(
																			"Sửa câu hỏi",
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
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			alignment: Alignment.center,
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFD9F0F4),
																			),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: TextField(
																				style: TextStyle(
																					color: Color(0xFF072C56),
																					fontSize: 12,
																					fontWeight: FontWeight.bold,
																				),
																				onChanged: (value) { 
																					setState(() { textField1 = value; });
																				},
																				decoration: InputDecoration(
																					hintText: "Toán • Hàm số và đồ thị • Thông hiểu",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 14, right: 14),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Nội dung câu hỏi",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 13,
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
																								borderRadius: BorderRadius.circular(12),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 12, left: 15, right: 41),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 38),
																										width: double.infinity,
																										child: Text(
																											"Cho hàm số y = x³ − 3x + 1. Hàm số đồng biến trên khoảng nào dưới đây?",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							border: Border.all(
																								color: Color(0xFF757575),
																								width: 1,
																							),
																							borderRadius: BorderRadius.circular(11),
																							color: Color(0xFFFFFFFF),
																						),
																						margin: const EdgeInsets.only( left: 13, right: 10),
																						width: 22,
																						height: 22,
																						child: SizedBox(),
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
																										fontSize: 14,
																									),
																									onChanged: (value) { 
																										setState(() { textField2 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "A. (âˆ’1; 1)",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFDFF0DC),
																			),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(11),
																									color: Color(0xFF168763),
																								),
																								padding: const EdgeInsets.only( top: 3, bottom: 3, left: 5, right: 5),
																								margin: const EdgeInsets.only( left: 13, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"âœ“",
																											style: TextStyle(
																												color: Color(0xFFFFFFFF),
																												fontSize: 13,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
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
																										fontSize: 14,
																									),
																									onChanged: (value) { 
																										setState(() { textField3 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "B. (âˆ’âˆž; âˆ’1)",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							border: Border.all(
																								color: Color(0xFF757575),
																								width: 1,
																							),
																							borderRadius: BorderRadius.circular(11),
																							color: Color(0xFFFFFFFF),
																						),
																						margin: const EdgeInsets.only( left: 13, right: 10),
																						width: 22,
																						height: 22,
																						child: SizedBox(),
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
																										fontSize: 14,
																									),
																									onChanged: (value) { 
																										setState(() { textField4 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "C. (0; 2)",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							border: Border.all(
																								color: Color(0xFF757575),
																								width: 1,
																							),
																							borderRadius: BorderRadius.circular(11),
																							color: Color(0xFFFFFFFF),
																						),
																						margin: const EdgeInsets.only( left: 13, right: 10),
																						width: 22,
																						height: 22,
																						child: SizedBox(),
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
																										fontSize: 14,
																									),
																									onChanged: (value) { 
																										setState(() { textField5 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "D. (âˆ’2; 0)",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Lời giải / giải thích",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 13,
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
																								borderRadius: BorderRadius.circular(12),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 12, left: 15),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 41),
																										child: Text(
																											"y′ = 3x² − 3 > 0 ⇔ x < −1 hoặc x > 1.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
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
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi14ChiTietCauHoiNhieuLuaChon()),); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Lưu thay đổi",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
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
