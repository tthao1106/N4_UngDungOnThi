import 'package:flutter/material.dart';
class ThongKe06HeThong extends StatefulWidget {
	const ThongKe06HeThong({super.key});
	@override
	ThongKe06HeThongState createState() => ThongKe06HeThongState();
}
class ThongKe06HeThongState extends State<ThongKe06HeThong> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/skt3jf76_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Thống kê hệ thống",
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
																			padding: const EdgeInsets.only( bottom: 2),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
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
																															color: Color(0x33000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tổng quan",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																															color: Color(0x33000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Trường học",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																															color: Color(0x33000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tài khoản",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																									Expanded(
																										child: InkWell(
																											onTap: () { print('Pressed'); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0x33000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Nội dung",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																															color: Color(0x33000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Học tập",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFF0D99FF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Hệ thống",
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
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(16),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 29),
																								margin: const EdgeInsets.only( right: 16),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/163we9eg_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2, left: 25, right: 25),
																											child: Text(
																												"98%",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 16,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 24),
																											child: Text(
																												"ổn định",
																												style: TextStyle(
																													color: Color(0xFF757575),
																													fontSize: 9,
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
																											margin: const EdgeInsets.only( bottom: 6),
																											child: Text(
																												"Sức khỏe hệ thống",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 16,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													margin: const EdgeInsets.only( bottom: 6),
																													child: Row(
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(4),
																																	color: Color(0xFF168763),
																																),
																																margin: const EdgeInsets.only( right: 6),
																																width: 8,
																																height: 8,
																																child: SizedBox(),
																															),
																															Text(
																																"Hoạt động tốt",
																																style: TextStyle(
																																	color: Color(0xFF168763),
																																	fontSize: 12,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														]
																													),
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Tính trên 30 ngày gần nhất, cập nhật 5 phút trước.",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 11,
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF168763),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 15, bottom: 15, left: 17, right: 17),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(5),
																											color: Color(0xFF168763),
																										),
																										margin: const EdgeInsets.only( right: 8),
																										width: 10,
																										height: 10,
																										child: SizedBox(),
																									),
																									Text(
																										"Thời gian hoạt động",
																										style: TextStyle(
																											color: Color(0xFF1E3A2F),
																											fontSize: 14,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										child: Text(
																											"99,95%",
																											style: TextStyle(
																												color: Color(0xFF0D6B46),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"↑ tốt",
																										style: TextStyle(
																											color: Color(0xFF168763),
																											fontSize: 11,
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
																					color: Color(0xFF168763),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 15, bottom: 15, left: 17, right: 17),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(5),
																											color: Color(0xFF168763),
																										),
																										margin: const EdgeInsets.only( right: 8),
																										width: 10,
																										height: 10,
																										child: SizedBox(),
																									),
																									Text(
																										"Đồng bộ Firebase",
																										style: TextStyle(
																											color: Color(0xFF1E3A2F),
																											fontSize: 14,
																										),
																									),
																								]
																							),
																						),
																					),
																					Text(
																						"Bình thường",
																						style: TextStyle(
																							color: Color(0xFF0D6B46),
																							fontSize: 14,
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
																					color: Color(0xFFE2B800),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFDF7D6),
																			),
																			padding: const EdgeInsets.only( top: 15, bottom: 15, left: 17, right: 17),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(5),
																											color: Color(0xFFE2B800),
																										),
																										margin: const EdgeInsets.only( right: 8),
																										width: 10,
																										height: 10,
																										child: SizedBox(),
																									),
																									Text(
																										"Lỗi trong 24 giờ",
																										style: TextStyle(
																											color: Color(0xFF5A4A00),
																											fontSize: 14,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										child: Text(
																											"2",
																											style: TextStyle(
																												color: Color(0xFFB45309),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"cần xem",
																										style: TextStyle(
																											color: Color(0xFFB45309),
																											fontSize: 11,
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
																					color: Color(0xFF0D99FF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFD9F0F4),
																			),
																			padding: const EdgeInsets.only( top: 15, bottom: 15, left: 17, right: 17),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(5),
																											color: Color(0xFF0D99FF),
																										),
																										margin: const EdgeInsets.only( right: 8),
																										width: 10,
																										height: 10,
																										child: SizedBox(),
																									),
																									Text(
																										"Người dùng đang online",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 14,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										child: Text(
																											"187",
																											style: TextStyle(
																												color: Color(0xFF0A3694),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"người",
																										style: TextStyle(
																											color: Color(0xFF0D99FF),
																											fontSize: 11,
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
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(16),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 6),
																														width: 16,
																														height: 16,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/tyjymaa8_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Dung lượng lưu trữ",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 14,
																															fontWeight: FontWeight.bold,
																														),
																													),
																												]
																											),
																										),
																									),
																									Text(
																										"12,4 / 50 GB",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 12,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFEEF1F7),
																							),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(5),
																											gradient: LinearGradient(
																												begin: Alignment(-1, -1),
																												end: Alignment(-1, 1),
																												colors: [
																													Color(0xFF0D99FF),
																													Color(0xFF36C6F4),
																												],
																											),
																										),
																										width: 82,
																										height: 10,
																										child: SizedBox(),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Đã dùng 24,8%",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 11,
																										),
																									),
																									Text(
																										"Còn 37,6 GB trống",
																										style: TextStyle(
																											color: Color(0xFF4A9CBF),
																											fontSize: 11,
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 6),
																														width: 16,
																														height: 16,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/um7upd4u_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Lỗi gần đây",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 14,
																															fontWeight: FontWeight.bold,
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
																													borderRadius: BorderRadius.circular(10),
																													color: Color(0xFFFDECEA),
																												),
																												padding: const EdgeInsets.only( top: 3, bottom: 3, left: 8, right: 8),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"2 lỗi",
																															style: TextStyle(
																																color: Color(0xFFE5471B),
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
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x33E5471B),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFF8F6),
																							),
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 8, right: 8),
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Row(
																																children: [
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(4),
																																			color: Color(0xFFE5471B),
																																		),
																																		margin: const EdgeInsets.only( right: 6),
																																		width: 8,
																																		height: 8,
																																		child: SizedBox(),
																																	),
																																	Text(
																																		"Đồng bộ kết quả thất bại",
																																		style: TextStyle(
																																			color: Color(0xFF2D1B1B),
																																			fontSize: 13,
																																			fontWeight: FontWeight.bold,
																																		),
																																	),
																																]
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 106),
																														child: Text(
																															"06/10 23:40",
																															style: TextStyle(
																																color: Color(0xFF9CA3AF),
																																fontSize: 11,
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
																									color: Color(0x33E2B800),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFBF0),
																							),
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 8, right: 8),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Row(
																																children: [
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(4),
																																			color: Color(0xFFE2B800),
																																		),
																																		margin: const EdgeInsets.only( right: 6),
																																		width: 8,
																																		height: 8,
																																		child: SizedBox(),
																																	),
																																	Text(
																																		"Hết thời gian chờ khi tải đề",
																																		style: TextStyle(
																																			color: Color(0xFF2D2800),
																																			fontSize: 13,
																																			fontWeight: FontWeight.bold,
																																		),
																																	),
																																]
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 125),
																														child: Text(
																															"06/10 18:12",
																															style: TextStyle(
																																color: Color(0xFF9CA3AF),
																																fontSize: 11,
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
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 22, right: 22),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6uj2ggu7_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3k0cpxdy_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/m2bx0s92_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/42gwkaw8_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/v8mv81es_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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