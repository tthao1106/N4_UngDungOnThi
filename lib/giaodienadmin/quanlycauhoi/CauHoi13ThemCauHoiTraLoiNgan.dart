import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi10ChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi16ThemCauHoiThanhCong.dart';
class CauHoi13ThemCauHoiTraLoiNgan extends StatefulWidget {
	const CauHoi13ThemCauHoiTraLoiNgan({super.key});
	@override
	CauHoi13ThemCauHoiTraLoiNganState createState() => CauHoi13ThemCauHoiTraLoiNganState();
}
class CauHoi13ThemCauHoiTraLoiNganState extends State<CauHoi13ThemCauHoiTraLoiNgan> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/c9kxyjhp_expires_30_days.png",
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
																						"Toán › Hàm số và đồ thị › Vận dụng",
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
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFFFDE8CF),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												margin: const EdgeInsets.only( right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Trả lời ngắn",
																															style: TextStyle(
																																color: Color(0xFFB45309),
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
																										"Phần III · đáp án là số",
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
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Nội dung câu hỏi",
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
																														margin: const EdgeInsets.only( bottom: 81),
																														child: Text(
																															"Nhập nội dung câu hỏi (hỗ trợ công thức)",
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
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 4),
																														child: Text(
																															"Đáp án đúng",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Tối đa 4 ký tự: chữ số, dấu “−” và dấu phẩy “,”. Ví dụ: −1,5",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: InkWell(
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
																																	padding: const EdgeInsets.symmetric(vertical: 12),
																																	margin: const EdgeInsets.only( right: 10),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"-",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 24,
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
																																	padding: const EdgeInsets.symmetric(vertical: 12),
																																	margin: const EdgeInsets.only( right: 10),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"1",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 24,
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
																																	padding: const EdgeInsets.symmetric(vertical: 12),
																																	margin: const EdgeInsets.only( right: 10),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				",",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 24,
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
																																	padding: const EdgeInsets.symmetric(vertical: 12),
																																	margin: const EdgeInsets.only( right: 10),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"5",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 24,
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
																														child: Container(
																															width: double.infinity,
																															child: Text(
																																"4/4 ký tự",
																																style: TextStyle(
																																	color: Color(0xFF6B7280),
																																	fontSize: 12,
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
																					InkWell(
																						onTap: () { print('Pressed'); },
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
																								padding: const EdgeInsets.all(13),
																								margin: const EdgeInsets.only( bottom: 12),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Expanded(
																											child: Container(
																												margin: const EdgeInsets.only( right: 31),
																												width: double.infinity,
																												child: Text(
																													"Chấp nhận các đáp án đúng: -1,5; -1,50; -1,500; -1,5000",
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 13,
																													),
																												),
																											),
																										),
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(11),
																											),
																											width: 40,
																											height: 22,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(11),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7gbaslwo_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 172),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Lời giải chi tiết (không bắt buộc)",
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
																															"Nhập lời giải / hướng dẫn giải",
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
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi10ChonLoaiCauHoi()),); },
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
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi16ThemCauHoiThanhCong()),); },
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
