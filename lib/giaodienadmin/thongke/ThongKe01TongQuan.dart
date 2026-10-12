import 'package:flutter/material.dart';
class ThongKe01TongQuan extends StatefulWidget {
	const ThongKe01TongQuan({super.key});
	@override
	ThongKe01TongQuanState createState() => ThongKe01TongQuanState();
}
class ThongKe01TongQuanState extends State<ThongKe01TongQuan> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mjtnc60q_expires_30_days.png",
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
															margin: const EdgeInsets.only( bottom: 111, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( bottom: 2),
																			margin: const EdgeInsets.only( bottom: 10),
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFF0D99FF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tổng quan",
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Hệ thống",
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
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
																										borderRadius: BorderRadius.circular(12),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 10, bottom: 10, left: 15, right: 15),
																									child: Row(
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 9),
																												child: Text(
																													"📅 30 ngày gần nhất",
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 13,
																													),
																												),
																											),
																											Text(
																												"▾",
																												style: TextStyle(
																													color: Color(0xFF757575),
																													fontSize: 12,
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
																										borderRadius: BorderRadius.circular(12),
																										color: Color(0xFFD9F0F4),
																									),
																									padding: const EdgeInsets.only( top: 9, bottom: 9, left: 14, right: 14),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"⬇ Xuất báo cáo",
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
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"24",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"Trường học",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 2, bottom: 2, left: 8, right: 8),
																													margin: const EdgeInsets.only( left: 12),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"+2 tháng này",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFFDF7D6),
																								),
																								padding: const EdgeInsets.only( top: 12, bottom: 12, left: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"1.284",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Tài khoản",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 2, bottom: 2, left: 8, right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"+8,4%",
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
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFF6E4F6),
																								),
																								padding: const EdgeInsets.only( top: 12, bottom: 12, left: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"18.420",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Lượt làm bài",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 2, bottom: 2, left: 8, right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"+12,1%",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFD9F0F4),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"76%",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"Tỉ lệ hoàn thành",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFF8D7D3),
																													),
																													padding: const EdgeInsets.only( top: 2, bottom: 2, left: 8, right: 8),
																													margin: const EdgeInsets.only( left: 12),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"−1,8%",
																																style: TextStyle(
																																	color: Color(0xFFC0392B),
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
																			padding: const EdgeInsets.all(14),
																			margin: const EdgeInsets.only( bottom: 10),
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
																									Text(
																										"Lượt làm bài theo tuần",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 14,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"4 tuần gần nhất",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 11,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( bottom: 1),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 25),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 19),
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 19),
																																			child: Text(
																																				"6k",
																																				style: TextStyle(
																																					color: Color(0xFF757575),
																																					fontSize: 10,
																																				),
																																			),
																																		),
																																		Text(
																																			"4k",
																																			style: TextStyle(
																																				color: Color(0xFF757575),
																																				fontSize: 10,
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
																																			color: Color(0xFFE5E7EB),
																																			margin: const EdgeInsets.only( bottom: 5),
																																			height: 1,
																																			width: double.infinity,
																																			child: SizedBox(),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				padding: const EdgeInsets.only( bottom: 2),
																																				width: double.infinity,
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						IntrinsicHeight(
																																							child: Container(
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.end,
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( right: 3),
																																											width: 9,
																																											height: 9,
																																											child: Image.network(
																																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/j4t1e90l_expires_30_days.png",
																																												fit: BoxFit.fill,
																																											)
																																										),
																																									]
																																								),
																																							),
																																						),
																																						IntrinsicHeight(
																																							child: Container(
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.end,
																																									children: [
																																										IntrinsicWidth(
																																											child: IntrinsicHeight(
																																												child: Container(
																																													margin: const EdgeInsets.only( right: 9),
																																													child: Stack(
																																														clipBehavior: Clip.none,
																																														children: [
																																															Column(
																																																children: [
																																																	Container(
																																																		color: Color(0xFF0D99FF),
																																																		width: 95,
																																																		height: 14,
																																																		child: SizedBox(),
																																																	),
																																																]
																																															),
																																															Positioned(
																																																bottom: 0,
																																																left: 0,
																																																width: 9,
																																																height: 9,
																																																child: Container(
																																																	transform: Matrix4.translationValues(-3, 2, 0),
																																																	width: 9,
																																																	height: 9,
																																																	child: Image.network(
																																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0m0rqzlc_expires_30_days.png",
																																																		fit: BoxFit.fill,
																																																	)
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
																																								width: double.infinity,
																																								child: Column(
																																									children: [
																																										Container(
																																											color: Color(0xFF0D99FF),
																																											width: 95,
																																											height: 12,
																																											child: SizedBox(),
																																										),
																																									]
																																								),
																																							),
																																						),
																																						Container(
																																							margin: const EdgeInsets.only( left: 98),
																																							width: 9,
																																							height: 9,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/8bmqaxam_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																						IntrinsicWidth(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									margin: const EdgeInsets.only( left: 7),
																																									child: Stack(
																																										clipBehavior: Clip.none,
																																										children: [
																																											Column(
																																												children: [
																																													Container(
																																														color: Color(0xFF0D99FF),
																																														width: 95,
																																														height: 10,
																																														child: SizedBox(),
																																													),
																																												]
																																											),
																																											Positioned(
																																												bottom: 0,
																																												left: 0,
																																												width: 9,
																																												height: 9,
																																												child: Container(
																																													transform: Matrix4.translationValues(-3, 2, 0),
																																													width: 9,
																																													height: 9,
																																													child: Image.network(
																																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/f0iebm9a_expires_30_days.png",
																																														fit: BoxFit.fill,
																																													)
																																												),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Container(
																																							color: Color(0xFFE5E7EB),
																																							height: 1,
																																							width: double.infinity,
																																							child: SizedBox(),
																																						),
																																					]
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
																											margin: const EdgeInsets.only( bottom: 25),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 20),
																														child: Text(
																															"2k",
																															style: TextStyle(
																																color: Color(0xFF757575),
																																fontSize: 10,
																															),
																														),
																													),
																													Expanded(
																														child: Container(
																															color: Color(0xFFE5E7EB),
																															height: 1,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.symmetric(vertical: 6),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 17),
																														child: Text(
																															"0",
																															style: TextStyle(
																																color: Color(0xFF757575),
																																fontSize: 10,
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
																																			color: Color(0xFFE5E7EB),
																																			margin: const EdgeInsets.only( bottom: 4, left: 7, right: 7),
																																			height: 1,
																																			width: double.infinity,
																																			child: SizedBox(),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Tuần 1",
																																							style: TextStyle(
																																								color: Color(0xFF757575),
																																								fontSize: 10,
																																							),
																																						),
																																						Text(
																																							"Tuần 2",
																																							style: TextStyle(
																																								color: Color(0xFF757575),
																																								fontSize: 10,
																																							),
																																						),
																																						Text(
																																							"Tuần 3",
																																							style: TextStyle(
																																								color: Color(0xFF757575),
																																								fontSize: 10,
																																							),
																																						),
																																						Text(
																																							"Tuần 4",
																																							style: TextStyle(
																																								color: Color(0xFF757575),
																																								fontSize: 10,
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
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(15),
																						),
																						margin: const EdgeInsets.only( right: 12),
																						width: 52,
																						height: 52,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(15),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d7d4us9m_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"Sức khỏe hệ thống 98%",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Hoạt động ổn định • 2 lỗi trong 24 giờ qua",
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
																					Text(
																						"›",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 22,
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/syr0bhgm_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/nbcx86lx_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ivu5n8n0_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/549vep6c_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/72d3u6ex_expires_30_days.png",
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