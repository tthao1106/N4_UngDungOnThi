import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi18NguVanDanhSachCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi35NguVanThemCauHoiThanhCong.dart';
class CauHoi20NguVanThemCauHoiViet extends StatefulWidget {
	const CauHoi20NguVanThemCauHoiViet({super.key});
	@override
	CauHoi20NguVanThemCauHoiVietState createState() => CauHoi20NguVanThemCauHoiVietState();
}
class CauHoi20NguVanThemCauHoiVietState extends State<CauHoi20NguVanThemCauHoiViet> {
	String textField1 = '';
	String textField2 = '';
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
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFF6F4F0),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 36),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
																						onTap: () { Navigator.maybePop(context); },
																						child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/b1cwawre_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					),
																					Text(
																						"Thêm câu hỏi",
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 17, left: 27),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Text(
																						"Ngữ văn › Thơ hiện đại › Vận dụng",
																						style: TextStyle(
																							color: Color(0xFF144497),
																							fontSize: 13,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFFD6F0F0),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												margin: const EdgeInsets.only( right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Viết",
																															style: TextStyle(
																																color: Color(0xFF0F766E),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Text(
																										"Bài viết nghị luận",
																										style: TextStyle(
																											color: Color(0xFF6B7280),
																											fontSize: 12,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Dạng bài",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF0F766E),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFD6F0F0),
																																),
																																padding: const EdgeInsets.only( top: 13, bottom: 13, left: 13),
																																margin: const EdgeInsets.only( right: 11),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Nghị luận xã hội",
																																				style: TextStyle(
																																					color: Color(0xFF0F766E),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"≈200 chữ · 2,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFFCBD5E1),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFFFFFFF),
																																),
																																padding: const EdgeInsets.only( top: 13, bottom: 13, left: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Nghị luận văn học",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"≈600 chữ · 4,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Đề bài",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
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
																												color: Color(0x40D9D9D9),
																											),
																											padding: const EdgeInsets.only( top: 12, left: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 51),
																														child: Text(
																															"Nhập đề bài (yêu cầu viết)",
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 12),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 8),
																															child: Text(
																																"Dung lượng",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 14,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																alignment: Alignment.center,
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF000000),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0x40D9D9D9),
																																),
																																width: double.infinity,
																																child: TextField(
																																	style: TextStyle(
																																		color: Color(0xFF000000),
																																		fontSize: 14,
																																	),
																																	onChanged: (value) { 
																																		setState(() { textField1 = value; });
																																	},
																																	decoration: InputDecoration(
																																		hintText: "≈ 200 chữ",
																																		isDense: true,
																																		contentPadding: const EdgeInsets.only( top: 12, bottom: 12, left: 15, right: 15),
																																		border: InputBorder.none,
																																		focusedBorder: InputBorder.none,
																																		filled: false,
																																	),
																																),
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
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 8),
																															child: Text(
																																"Điểm tối đa",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 14,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																alignment: Alignment.center,
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF000000),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0x40D9D9D9),
																																),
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
																																		hintText: "2,0",
																																		isDense: true,
																																		contentPadding: const EdgeInsets.only( top: 12, bottom: 12, left: 15, right: 15),
																																		border: InputBorder.none,
																																		focusedBorder: InputBorder.none,
																																		filled: false,
																																	),
																																),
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
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 10),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Text(
																											"Hướng dẫn chấm (barem)",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																										Container(
																											width: 80,
																											height: 1,
																											child: SizedBox(),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFD4E8D1),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Tổng: 2,0 / 2,0",
																																style: TextStyle(
																																	color: Color(0xFF168763),
																																	fontSize: 11,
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
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Xác định đúng vấn đề nghị luận",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"0,25đ",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 13,
																											fontWeight: FontWeight.bold,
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
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Triển khai vấn đề (lập luận, dẫn chứng)",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"1,0đ",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 13,
																											fontWeight: FontWeight.bold,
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
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Chính tả, ngữ pháp, diễn đạt",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"0,25đ",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 13,
																											fontWeight: FontWeight.bold,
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
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Sáng tạo",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"0,5đ",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 13,
																											fontWeight: FontWeight.bold,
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
																										color: Color(0xFF174D94),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 11),
																								margin: const EdgeInsets.only( bottom: 77),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.center,
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(10),
																											),
																											margin: const EdgeInsets.only( right: 6),
																											width: 16,
																											height: 16,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(10),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/y6szu9ei_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Thêm tiêu chí",
																											style: TextStyle(
																												color: Color(0xFF144497),
																												fontSize: 13,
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
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi18NguVanDanhSachCauHoi()),); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFEFD7D7),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Column(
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
																					Expanded(
																						child: InkWell(
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi35NguVanThemCauHoiThanhCong()),); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xD10B7024),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Column(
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
