import 'package:flutter/material.dart';
class TaiLieu03DanhSachTaiLieu extends StatefulWidget {
	const TaiLieu03DanhSachTaiLieu({super.key});
	@override
	TaiLieu03DanhSachTaiLieuState createState() => TaiLieu03DanhSachTaiLieuState();
}
class TaiLieu03DanhSachTaiLieuState extends State<TaiLieu03DanhSachTaiLieu> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6wd696ja_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Hàm số và đồ thị",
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
															margin: const EdgeInsets.only( bottom: 207, left: 15, right: 15),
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
																										borderRadius: BorderRadius.circular(16),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 8),
																									margin: const EdgeInsets.only( right: 8),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Lý thuyết",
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
																										borderRadius: BorderRadius.circular(16),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 8),
																									margin: const EdgeInsets.only( right: 8),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Công thức",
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
																												"PDF",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Tóm tắt lý thuyết hàm số",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Lý thuyết • 12 trang • 05/09/2026",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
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
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Hoạt động",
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Bảng công thức đạo hàm",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Công thức • 2 trang • 05/09/2026",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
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
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Hoạt động",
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Các dạng bài khảo sát hàm số",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"PDF • 24 trang • 02/09/2026",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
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
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Hoạt động",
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Bài giảng tương giao đồ thị",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Video • 18 phút • 28/08/2026",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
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
																									color: Color(0xFFEEF1F7),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Đang ẩn",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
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
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Mẹo xét tính đơn điệu nhanh",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Lý thuyết • 4 trang • 20/08/2026",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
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
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Hoạt động",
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
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.end,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				padding: const EdgeInsets.only( top: 8, bottom: 8, left: 17, right: 17),
																				margin: const EdgeInsets.only( right: 20),
																				decoration: BoxDecoration(
																					image: DecorationImage(
																						image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/iydcsdk1_expires_30_days.png"),
																						fit: BoxFit.fill
																					),
																				),
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Text(
																							"+",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 32,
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
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 21, right: 21),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/49en0d5f_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/a9yqveff_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cn8i4stb_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0ghi5wgi_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/c8e0pch0_expires_30_days.png",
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