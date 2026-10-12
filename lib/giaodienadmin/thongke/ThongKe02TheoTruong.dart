import 'package:flutter/material.dart';
class ThongKe02TheoTruong extends StatefulWidget {
	const ThongKe02TheoTruong({super.key});
	@override
	ThongKe02TheoTruongState createState() => ThongKe02TheoTruongState();
}
class ThongKe02TheoTruongState extends State<ThongKe02TheoTruong> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fwbyk18w_expires_30_days.png",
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
															margin: const EdgeInsets.only( bottom: 125, left: 15, right: 15),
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFF0D99FF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Trường học",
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
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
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
																								padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																								margin: const EdgeInsets.only( right: 8),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Tất cả trường",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 12,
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
																					Expanded(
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
																								padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Điểm trung bình",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 12,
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
																								padding: const EdgeInsets.symmetric(vertical: 10),
																								margin: const EdgeInsets.only( right: 8),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2, left: 10),
																											child: Text(
																												"22",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 10),
																											child: Text(
																												"Đang hoạt động",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFF8D7D3),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 10),
																								margin: const EdgeInsets.only( right: 9),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2, left: 10),
																											child: Text(
																												"2",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 10),
																											child: Text(
																												"Tạm khóa",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFFDF7D6),
																								),
																								padding: const EdgeInsets.only( top: 10, bottom: 10, left: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"7,2",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Điểm TB",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x1A000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF6E4F6),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 7),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 2, right: 59),
																														child: Text(
																															"THPT Minh Khai",
																															style: TextStyle(
																																color: Color(0xFF1A1A1A),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"TP.HCM • 1.420 HS toàn trường",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													Text(
																														"7,8",
																														style: TextStyle(
																															color: Color(0xFF0E4974),
																															fontSize: 20,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Text(
																														"Điểm TB",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(4),
																												color: Color(0xFFE9D5EA),
																											),
																											margin: const EdgeInsets.only( bottom: 3),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														color: Color(0xFF0D99FF),
																														width: 272,
																														height: 7,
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
																														"Hoàn thành 82% bài được giao",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
																															fontSize: 10,
																														),
																													),
																													Text(
																														"82%",
																														style: TextStyle(
																															color: Color(0xFF0D99FF),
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x1A000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF8EDED),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 7),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 2, right: 43),
																														child: Text(
																															"THPT Nguyễn Du",
																															style: TextStyle(
																																color: Color(0xFF1A1A1A),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Hà Nội • 1.250 HS toàn trường",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													Text(
																														"7,5",
																														style: TextStyle(
																															color: Color(0xFF0E4974),
																															fontSize: 20,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Text(
																														"Điểm TB",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(4),
																												color: Color(0xFFF0DADA),
																											),
																											margin: const EdgeInsets.only( bottom: 3),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														color: Color(0xFF0D99FF),
																														width: 252,
																														height: 7,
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
																														"Hoàn thành 76% bài được giao",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
																															fontSize: 10,
																														),
																													),
																													Text(
																														"76%",
																														style: TextStyle(
																															color: Color(0xFF0D99FF),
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x1A000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 7),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 2, right: 56),
																														child: Text(
																															"THPT Trần Phú",
																															style: TextStyle(
																																color: Color(0xFF1A1A1A),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Hà Nội • 1.100 HS toàn trường",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													Text(
																														"7,2",
																														style: TextStyle(
																															color: Color(0xFF0E4974),
																															fontSize: 20,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Text(
																														"Điểm TB",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(4),
																												color: Color(0xFFC8E8C4),
																											),
																											margin: const EdgeInsets.only( bottom: 3),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														color: Color(0xFF0D99FF),
																														width: 236,
																														height: 7,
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
																														"Hoàn thành 71% bài được giao",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
																															fontSize: 10,
																														),
																													),
																													Text(
																														"71%",
																														style: TextStyle(
																															color: Color(0xFF0D99FF),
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x1A000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 7),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 2, right: 58),
																														child: Text(
																															"THPT Lê Quý Đôn",
																															style: TextStyle(
																																color: Color(0xFF1A1A1A),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Hải Phòng • 1.080 HS toàn trường",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													Text(
																														"6,9",
																														style: TextStyle(
																															color: Color(0xFF0E4974),
																															fontSize: 20,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Text(
																														"Điểm TB",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(4),
																												color: Color(0xFFC8E8C4),
																											),
																											margin: const EdgeInsets.only( bottom: 3),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														color: Color(0xFF0D99FF),
																														width: 213,
																														height: 7,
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
																														"Hoàn thành 64% bài được giao",
																														style: TextStyle(
																															color: Color(0xFF4A5B6B),
																															fontSize: 10,
																														),
																													),
																													Text(
																														"64%",
																														style: TextStyle(
																															color: Color(0xFF0D99FF),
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/hgyap3o3_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r6id8v2z_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ssa7apct_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1n765c0q_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5kxnslm3_expires_30_days.png",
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