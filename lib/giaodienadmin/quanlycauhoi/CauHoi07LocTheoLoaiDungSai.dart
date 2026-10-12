import 'package:flutter/material.dart';
class CauHoi07LocTheoLoaiDungSai extends StatefulWidget {
	const CauHoi07LocTheoLoaiDungSai({super.key});
	@override
	CauHoi07LocTheoLoaiDungSaiState createState() => CauHoi07LocTheoLoaiDungSaiState();
}
class CauHoi07LocTheoLoaiDungSaiState extends State<CauHoi07LocTheoLoaiDungSai> {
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
																margin: const EdgeInsets.only( bottom: 17, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ox5mpn86_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Danh sách câu hỏi",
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
													Container(
														margin: const EdgeInsets.only( bottom: 12, left: 27),
														child: Text(
															"Toán › Hàm số và đồ thị › Vận dụng",
															style: TextStyle(
																color: Color(0xFF144497),
																fontSize: 13,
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
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFFFFFF),
															),
															margin: const EdgeInsets.only( bottom: 10, left: 16, right: 16),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 15, right: 8),
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/oy0nwwt5_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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
																						fontSize: 15,
																						fontWeight: FontWeight.bold,
																					),
																					onChanged: (value) { 
																						setState(() { textField1 = value; });
																					},
																					decoration: InputDecoration(
																						hintText: "Tìm kiếm câu hỏi...",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 11),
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
															margin: const EdgeInsets.only( bottom: 15, left: 16, right: 16),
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
																							color: Color(0xFF174D94),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(14),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.only( top: 7, bottom: 7, left: 13, right: 13),
																					margin: const EdgeInsets.only( right: 8),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Tất cả",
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
																							color: Color(0xFF174D94),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(14),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 7),
																					margin: const EdgeInsets.only( right: 8),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Nhiều lựa chọn",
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(14),
																						color: Color(0xFF144497),
																					),
																					padding: const EdgeInsets.only( top: 6, bottom: 6, left: 12, right: 12),
																					margin: const EdgeInsets.only( right: 8),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Đúng sai",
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
																							color: Color(0xFF174D94),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(14),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 7),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Trả lời ngắn",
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
															margin: const EdgeInsets.only( bottom: 235, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, right: 12),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 9, left: 12),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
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
																									Text(
																										"#Q-0148",
																										style: TextStyle(
																											color: Color(0xFF6B7280),
																											fontSize: 11,
																										),
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 8, left: 12),
																						width: double.infinity,
																						child: Text(
																							"Cho hàm số f(x) = x³ − 3x. Xét tính đúng sai của các mệnh đề sau.",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( left: 12),
																						child: Text(
																							"Cập nhật 28/09/2026",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
																								fontSize: 11,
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
																				color: Color(0xFFFDF7D6),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, right: 12),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 9, left: 12),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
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
																									Text(
																										"#Q-0126",
																										style: TextStyle(
																											color: Color(0xFF6B7280),
																											fontSize: 11,
																										),
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 8, left: 12),
																						width: double.infinity,
																						child: Text(
																							"Cho hàm số y = (x − 1)/(x + 2). Xét tính đúng sai của các mệnh đề sau.",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( left: 12),
																						child: Text(
																							"Cập nhật 18/09/2026",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
																								fontSize: 11,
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
																				color: Color(0xFFF6E4F6),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, right: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 9, left: 12),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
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
																									Text(
																										"#Q-0118",
																										style: TextStyle(
																											color: Color(0xFF6B7280),
																											fontSize: 11,
																										),
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 8, left: 12),
																						width: double.infinity,
																						child: Text(
																							"Một vật chuyển động có vận tốc v(t) = 3t² − 6t. Xét các mệnh đề sau.",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( left: 12),
																						child: Text(
																							"Cập nhật 15/09/2026",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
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
															margin: const EdgeInsets.only( bottom: 13),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.end,
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 70,
																		height: 70,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cax476x2_expires_30_days.png",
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