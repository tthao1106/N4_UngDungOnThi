import 'package:flutter/material.dart';
class De11XemNhanhCauHoi extends StatefulWidget {
	const De11XemNhanhCauHoi({super.key});
	@override
	De11XemNhanhCauHoiState createState() => De11XemNhanhCauHoiState();
}
class De11XemNhanhCauHoiState extends State<De11XemNhanhCauHoi> {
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
															color: Color(0x80000000),
															padding: const EdgeInsets.only( top: 408),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.only(
																					topLeft: Radius.circular(24),
																					topRight: Radius.circular(24),
																				),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 24),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 14, left: 20, right: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 2),
																											width: double.infinity,
																											child: Text(
																												"Xem nhanh câu hỏi",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											height: 1,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										width: 22,
																										height: 22,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rs4i4jp8_expires_30_days.png",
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
																								margin: const EdgeInsets.only( bottom: 14, left: 20, right: 20),
																								width: double.infinity,
																								child: Row(
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFD4E8D1),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													margin: const EdgeInsets.only( right: 6),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Đúng sai",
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
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFFDE8CF),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													margin: const EdgeInsets.only( right: 6),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Vận dụng",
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
																										Container(
																											margin: const EdgeInsets.only( right: 6),
																											width: 145,
																											height: 1,
																											child: SizedBox(),
																										),
																										Text(
																											"#Q-0112",
																											style: TextStyle(
																												color: Color(0xFF6B7280),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 14, left: 20, right: 41),
																						width: double.infinity,
																						child: Text(
																							"Cho hàm số y = x⁴ − 4x² + 1. Xét tính đúng sai của các mệnh đề sau.",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF168763),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFD4E8D1),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 14, left: 20, right: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 11),
																										child: Text(
																											"a)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 13,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Hàm số có ba điểm cực trị.",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFF14AE5C),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Đúng",
																															style: TextStyle(
																																color: Color(0xFFFFFFFF),
																																fontSize: 12,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFD92D20),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFDECEA),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 14, left: 20, right: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 12),
																										child: Text(
																											"b)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 13,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Hàm số đồng biến trên khoảng (0; +∞).",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFFD92D20),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Sai",
																															style: TextStyle(
																																color: Color(0xFFFFFFFF),
																																fontSize: 12,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF168763),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFD4E8D1),
																							),
																							padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 14, left: 20, right: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 11),
																										child: Text(
																											"c)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 13,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Giá trị cực tiểu của hàm số bằng −3.",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFF14AE5C),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Đúng",
																															style: TextStyle(
																																color: Color(0xFFFFFFFF),
																																fontSize: 12,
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
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFFD92D20),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xFFFDECEA),
																								),
																								padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																								margin: const EdgeInsets.only( bottom: 14, left: 20, right: 20),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 11),
																											child: Text(
																												"d)",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( right: 22),
																											child: Text(
																												"Đồ thị hàm số cắt trục hoành tại 2 điểm.",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFD92D20),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Sai",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
																																	fontSize: 12,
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
																							padding: const EdgeInsets.symmetric(vertical: 4),
																							margin: const EdgeInsets.symmetric(horizontal: 20),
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
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFEFD7D7),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 13),
																													margin: const EdgeInsets.only( right: 12),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Đóng",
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
																											onTap: () { print('Pressed'); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xD10B7024),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 12),
																													width: double.infinity,
																													child: Row(
																														mainAxisAlignment: MainAxisAlignment.center,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																),
																																margin: const EdgeInsets.only( right: 8),
																																width: 18,
																																height: 18,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(10),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3oy89j9y_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Chọn câu này",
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