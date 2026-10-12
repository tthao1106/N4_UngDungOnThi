import 'package:flutter/material.dart';
class ThongKeBoLocThongKe extends StatefulWidget {
	const ThongKeBoLocThongKe({super.key});
	@override
	ThongKeBoLocThongKeState createState() => ThongKeBoLocThongKeState();
}
class ThongKeBoLocThongKeState extends State<ThongKeBoLocThongKe> {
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
																			padding: const EdgeInsets.only( top: 32, bottom: 8),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 24, right: 18),
																						width: 38,
																						height: 36,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wjneaukj_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Bộ lọc thống kê",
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
																			padding: const EdgeInsets.only( top: 8, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 14, left: 15),
																						child: Text(
																							"Chọn thời gian và phạm vi để xem thống kê.",
																							style: TextStyle(
																								color: Color(0xFF6C7C89),
																								fontSize: 13,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 16, bottom: 16, right: 16),
																							margin: const EdgeInsets.only( bottom: 14, left: 15),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 12, left: 16),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"Khoảng thời gian",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 12, left: 16),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 8),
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
																																							color: Color(0xFFDDE5EB),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(10),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 11),
																																					margin: const EdgeInsets.only( right: 8),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"7 ngày gần nhất",
																																								style: TextStyle(
																																									color: Color(0xFF344B60),
																																									fontSize: 12,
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
																																						color: Color(0xFF0B86D7),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 11),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"30 ngày gần nhất",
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
																																							color: Color(0xFFDDE5EB),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(10),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 11),
																																					margin: const EdgeInsets.only( right: 8),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Tháng này",
																																								style: TextStyle(
																																									color: Color(0xFF344B60),
																																									fontSize: 12,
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
																																							color: Color(0xFFDDE5EB),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(10),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 11),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Tùy chọn",
																																								style: TextStyle(
																																									color: Color(0xFF344B60),
																																									fontSize: 12,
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
																											margin: const EdgeInsets.only( bottom: 12, left: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 7),
																																			child: Text(
																																				"Từ ngày",
																																				style: TextStyle(
																																					color: Color(0xFF6C7C89),
																																					fontSize: 12,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					border: Border.all(
																																						color: Color(0xFFDDE5EB),
																																						width: 1,
																																					),
																																					borderRadius: BorderRadius.circular(10),
																																					color: Color(0xFFFFFFFF),
																																				),
																																				padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"09/09/2026",
																																							style: TextStyle(
																																								color: Color(0xFF072C56),
																																								fontSize: 13,
																																							),
																																						),
																																						Container(
																																							decoration: BoxDecoration(
																																								borderRadius: BorderRadius.circular(10),
																																							),
																																							width: 16,
																																							height: 16,
																																							child: ClipRRect(
																																								borderRadius: BorderRadius.circular(10),
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/x42cw122_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							)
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
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 7),
																																			child: Text(
																																				"Đến ngày",
																																				style: TextStyle(
																																					color: Color(0xFF6C7C89),
																																					fontSize: 12,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					border: Border.all(
																																						color: Color(0xFFDDE5EB),
																																						width: 1,
																																					),
																																					borderRadius: BorderRadius.circular(10),
																																					color: Color(0xFFFFFFFF),
																																				),
																																				padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"08/10/2026",
																																							style: TextStyle(
																																								color: Color(0xFF072C56),
																																								fontSize: 13,
																																							),
																																						),
																																						Container(
																																							decoration: BoxDecoration(
																																								borderRadius: BorderRadius.circular(10),
																																							),
																																							width: 16,
																																							height: 16,
																																							child: ClipRRect(
																																								borderRadius: BorderRadius.circular(10),
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vxyqrwdh_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							)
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
																									Container(
																										margin: const EdgeInsets.only( left: 16),
																										child: Text(
																											"Đổi ngày để chọn một khoảng thời gian tùy chỉnh.",
																											style: TextStyle(
																												color: Color(0xFF6C7C89),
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
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(16),
																							margin: const EdgeInsets.only( bottom: 14, left: 15),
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
																													Text(
																														"Phạm vi thống kê",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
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
																														margin: const EdgeInsets.only( bottom: 7),
																														child: Text(
																															"Trường học",
																															style: TextStyle(
																																color: Color(0xFF6C7C89),
																																fontSize: 12,
																															),
																														),
																													),
																													IntrinsicHeight(
																														child: Container(
																															decoration: BoxDecoration(
																																border: Border.all(
																																	color: Color(0xFFDDE5EB),
																																	width: 1,
																																),
																																borderRadius: BorderRadius.circular(10),
																																color: Color(0xFFFFFFFF),
																															),
																															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																															width: double.infinity,
																															child: Row(
																																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																children: [
																																	Text(
																																		"Tất cả trường",
																																		style: TextStyle(
																																			color: Color(0xFF072C56),
																																			fontSize: 13,
																																		),
																																	),
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																		),
																																		width: 16,
																																		height: 16,
																																		child: ClipRRect(
																																			borderRadius: BorderRadius.circular(10),
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/53hnz4e2_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		)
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
																													Container(
																														margin: const EdgeInsets.only( bottom: 7),
																														child: Text(
																															"Môn học",
																															style: TextStyle(
																																color: Color(0xFF6C7C89),
																																fontSize: 12,
																															),
																														),
																													),
																													IntrinsicHeight(
																														child: Container(
																															decoration: BoxDecoration(
																																border: Border.all(
																																	color: Color(0xFFDDE5EB),
																																	width: 1,
																																),
																																borderRadius: BorderRadius.circular(10),
																																color: Color(0xFFFFFFFF),
																															),
																															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																															width: double.infinity,
																															child: Row(
																																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																children: [
																																	Text(
																																		"Tất cả môn học",
																																		style: TextStyle(
																																			color: Color(0xFF072C56),
																																			fontSize: 13,
																																		),
																																	),
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																		),
																																		width: 16,
																																		height: 16,
																																		child: ClipRRect(
																																			borderRadius: BorderRadius.circular(10),
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/p0rvbz1d_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		)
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFD9F0F4),
																							),
																							padding: const EdgeInsets.all(12),
																							margin: const EdgeInsets.only( bottom: 29, left: 15),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(10),
																										),
																										margin: const EdgeInsets.only( right: 10),
																										width: 18,
																										height: 18,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(10),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7bx5a3f3_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"Bộ lọc áp dụng cho cả 6 nhóm thống kê và báo cáo được xuất.",
																												style: TextStyle(
																													color: Color(0xFF344B60),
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.symmetric(vertical: 13),
																			width: double.infinity,
																			child: Column(
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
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
																															color: Color(0xFFDDE5EB),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 14, bottom: 14, left: 34, right: 34),
																													margin: const EdgeInsets.only( right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Đặt lại",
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
																										),
																									),
																									Expanded(
																										child: InkWell(
																											onTap: () { print('Pressed'); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFF0B86D7),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 14),
																													width: double.infinity,
																													child: Row(
																														mainAxisAlignment: MainAxisAlignment.center,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																),
																																margin: const EdgeInsets.only( right: 8),
																																width: 18,
																																height: 18,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(12),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/b2frfp1u_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Áp dụng bộ lọc",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
																																	fontSize: 14,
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
																					Text(
																						"Thống kê toàn hệ thống THPT",
																						style: TextStyle(
																							color: Color(0xFF6C7C89),
																							fontSize: 11,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFFD9F0F4),
																			padding: const EdgeInsets.only( top: 9, bottom: 9, left: 17, right: 17),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gx4srzy5_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/u987milr_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zgq3hit3_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fls6878a_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/br4p1nf0_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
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