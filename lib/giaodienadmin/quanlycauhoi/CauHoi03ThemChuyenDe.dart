import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi02DanhSachChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi04ThemChuyenDeThanhCong.dart';
class CauHoi03ThemChuyenDe extends StatefulWidget {
	const CauHoi03ThemChuyenDe({super.key});
	@override
	CauHoi03ThemChuyenDeState createState() => CauHoi03ThemChuyenDeState();
}
class CauHoi03ThemChuyenDeState extends State<CauHoi03ThemChuyenDe> {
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
											padding: const EdgeInsets.only( top: 36),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 39, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			onTap: () { Navigator.maybePop(context); },
																			child: Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/yno95ypk_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		),
																		Text(
																			"Thêm chuyên đề",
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
																	color: Color(0xFF174D94),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 19, bottom: 19, right: 16),
															margin: const EdgeInsets.only( bottom: 30, left: 19, right: 19),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 11, left: 25),
																		child: Text(
																			"Môn học",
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
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 16, left: 16),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Toán",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 14,
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/y3w5amwu_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 11, left: 25),
																		child: Text(
																			"Tên chuyên đề",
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
																			margin: const EdgeInsets.only( bottom: 16, left: 16),
																			width: double.infinity,
																			child: TextField(
																				style: TextStyle(
																					color: Color(0xFF7A7A7A),
																					fontSize: 14,
																				),
																				onChanged: (value) { 
																					setState(() { textField1 = value; });
																				},
																				decoration: InputDecoration(
																					hintText: "Nhập tên chuyên đề",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 11, bottom: 11, left: 14, right: 14),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 11, left: 25),
																		child: Text(
																			"Mô tả (không bắt buộc)",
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
																			padding: const EdgeInsets.only( top: 12, left: 14),
																			margin: const EdgeInsets.only( left: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 61),
																						child: Text(
																							"Nhập mô tả ngắn về chuyên đề",
																							style: TextStyle(
																								color: Color(0xFF7A7A7A),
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
															margin: const EdgeInsets.only( bottom: 48, left: 47, right: 47),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi02DanhSachChuyenDe()),); },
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
																					padding: const EdgeInsets.only( top: 10, bottom: 10, left: 44, right: 44),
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
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi04ThemChuyenDeThanhCong()),); },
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
