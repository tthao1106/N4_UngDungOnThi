import 'package:flutter/material.dart';
class De02BoLocDeThi extends StatefulWidget {
	const De02BoLocDeThi({super.key});
	@override
	De02BoLocDeThiState createState() => De02BoLocDeThiState();
}
class De02BoLocDeThiState extends State<De02BoLocDeThi> {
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
															padding: const EdgeInsets.only( top: 468),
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
																			padding: const EdgeInsets.only( top: 24, bottom: 24, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 3),
																										child: Text(
																											"Bộ lọc",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 18,
																												fontWeight: FontWeight.bold,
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qmqpksac_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Môn học",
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
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 8),
																																child: Row(
																																	children: [
																																		InkWell(
																																			onTap: () { print('Pressed'); },
																																			child: IntrinsicWidth(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(14),
																																							color: Color(0xFF144497),
																																						),
																																						padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																																						margin: const EdgeInsets.only( right: 8),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Text(
																																									"Toán",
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
																																						padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																						margin: const EdgeInsets.only( right: 8),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Text(
																																									"Ngữ văn",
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
																																							border: Border.all(
																																								color: Color(0xFF174D94),
																																								width: 1,
																																							),
																																							borderRadius: BorderRadius.circular(14),
																																							color: Color(0xFFFFFFFF),
																																						),
																																						padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																						margin: const EdgeInsets.only( right: 8),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Text(
																																									"Tiếng Anh",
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
																																						padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Text(
																																									"Vật lí",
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
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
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
																																					padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																					margin: const EdgeInsets.only( right: 8),
																																					child: Column(
																																						crossAxisAlignment: CrossAxisAlignment.start,
																																						children: [
																																							Text(
																																								"Hóa học",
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
																																						border: Border.all(
																																							color: Color(0xFF174D94),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(14),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																					margin: const EdgeInsets.only( right: 8),
																																					child: Column(
																																						crossAxisAlignment: CrossAxisAlignment.start,
																																						children: [
																																							Text(
																																								"Sinh học",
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
																																						border: Border.all(
																																							color: Color(0xFF174D94),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(14),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																					child: Column(
																																						crossAxisAlignment: CrossAxisAlignment.start,
																																						children: [
																																							Text(
																																								"Lịch sử",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Loại đề",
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
																																	padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																	margin: const EdgeInsets.only( right: 8),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Đề thi",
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
																																	padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Đề ôn",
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
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Trạng thái",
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
																																	padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																	margin: const EdgeInsets.only( right: 8),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Đã xuất bản",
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
																																	padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Bản nháp",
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
																							padding: const EdgeInsets.symmetric(vertical: 6),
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
																																"Xóa lọc",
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
																													child: Column(
																														children: [
																															Text(
																																"Áp dụng (6 đề)",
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