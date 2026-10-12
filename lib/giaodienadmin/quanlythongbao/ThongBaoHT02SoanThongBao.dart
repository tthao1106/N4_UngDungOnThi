import 'package:flutter/material.dart';
class ThongBaoHT02SoanThongBao extends StatefulWidget {
	const ThongBaoHT02SoanThongBao({super.key});
	@override
	ThongBaoHT02SoanThongBaoState createState() => ThongBaoHT02SoanThongBaoState();
}
class ThongBaoHT02SoanThongBaoState extends State<ThongBaoHT02SoanThongBao> {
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
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qpezhw8e_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Soạn thông báo",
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
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Tiêu đề",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 13,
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
																								borderRadius: BorderRadius.circular(12),
																								color: Color(0xFFFFFFFF),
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
																									hintText: "Nhập tiêu đề thông báo",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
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
																							"Nội dung",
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
																										margin: const EdgeInsets.only( bottom: 81),
																										child: Text(
																											"Nhập nội dung gửi tới người dùng...",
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
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Đối tượng nhận",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 13,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(16),
																														color: Color(0xFF0D99FF),
																													),
																													padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																													margin: const EdgeInsets.only( right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Tất cả",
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
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(16),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 15, right: 15),
																													margin: const EdgeInsets.only( right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Học sinh",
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
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(16),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 15, right: 15),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Giáo viên",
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
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(16),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 15, right: 15),
																													margin: const EdgeInsets.only( right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Trưởng bộ môn",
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
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(16),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 15, right: 15),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Quản trị viên",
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
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Phạm vi trường",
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
																							padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Tất cả 24 trường",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 14,
																										),
																									),
																									Text(
																										"▾",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 14,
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
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Thời gian gửi",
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
																							padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Gửi ngay",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 14,
																										),
																									),
																									Text(
																										"▾",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 14,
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
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xem lại và gửi",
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