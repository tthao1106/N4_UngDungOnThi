import 'package:flutter/material.dart';
class Chuong2Toan extends StatefulWidget {
	const Chuong2Toan({super.key});
	@override
	Chuong2ToanState createState() => Chuong2ToanState();
}
class Chuong2ToanState extends State<Chuong2Toan> {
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
										decoration: BoxDecoration(
											border: Border.all(
												color: Color(0xFF9747FF),
												width: 1,
											),
											borderRadius: BorderRadius.circular(5),
										),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											padding: const EdgeInsets.only( top: 1, bottom: 1, left: 21, right: 21),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0xFFE5E7EF),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(18),
																color: Color(0xFFFFFFFF),
																boxShadow: [
																	BoxShadow(
																		color: Color(0x12252B5C),
																		blurRadius: 24,
																		offset: Offset(0, 8),
																	),
																],
															),
															padding: const EdgeInsets.all(20),
															margin: const EdgeInsets.only( bottom: 11),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 6),
																											child: Text(
																												"CHƯƠNG 2",
																												style: TextStyle(
																													color: Color(0xFFACACAC),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 6),
																											width: double.infinity,
																											child: Text(
																												"Vectơ và hệ tọa độ trong không gian",
																												style: TextStyle(
																													color: Color(0xFF6155F5),
																													fontSize: 20,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"5 chuyên đề ",
																											style: TextStyle(
																												color: Color(0xFF70758A),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						width: 26,
																						height: 27,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/qkvd4z6q_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"20%",
																										style: TextStyle(
																											color: Color(0xFF5B67D9),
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(6),
																								color: Color(0xFFE8EAF2),
																							),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(6),
																											color: Color(0xFF5B67D9),
																										),
																										width: 59,
																										height: 10,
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.only( top: 21, bottom: 21, left: 20, right: 20),
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6),
																										child: Text(
																											"Vectơ trong không gian",
																											style: TextStyle(
																												color: Color(0xFF575757),
																												fontSize: 17,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"28/28 câu",
																										style: TextStyle(
																											color: Color(0xFF70758A),
																											fontSize: 10,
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
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"45%",
																														style: TextStyle(
																															color: Color(0xFF575757),
																															fontSize: 11,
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
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5D5FEF),
																														),
																														width: 138,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.only( top: 21, bottom: 21, left: 20, right: 20),
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6),
																										child: Text(
																											"Hệ tọa độ Oxyz",
																											style: TextStyle(
																												color: Color(0xFF575757),
																												fontSize: 17,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"28/28 câu",
																										style: TextStyle(
																											color: Color(0xFF70758A),
																											fontSize: 10,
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
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"45%",
																														style: TextStyle(
																															color: Color(0xFF575757),
																															fontSize: 11,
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
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5D5FEF),
																														),
																														width: 138,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.only( top: 21, bottom: 21, left: 20, right: 20),
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6),
																										child: Text(
																											"Biểu thức tọa độ của vectơ",
																											style: TextStyle(
																												color: Color(0xFF575757),
																												fontSize: 17,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"28/28 câu",
																										style: TextStyle(
																											color: Color(0xFF70758A),
																											fontSize: 10,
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
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"45%",
																														style: TextStyle(
																															color: Color(0xFF575757),
																															fontSize: 11,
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
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5B67D9),
																														),
																														width: 138,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.only( top: 21, bottom: 21, left: 20, right: 20),
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6),
																										child: Text(
																											"Tích vô hướng",
																											style: TextStyle(
																												color: Color(0xFF575757),
																												fontSize: 17,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"28/28 câu",
																										style: TextStyle(
																											color: Color(0xFF70758A),
																											fontSize: 10,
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
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"45%",
																														style: TextStyle(
																															color: Color(0xFF575757),
																															fontSize: 11,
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
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5B67D9),
																														),
																														width: 138,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.only( top: 17, bottom: 17, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6),
																										width: double.infinity,
																										child: Text(
																											"Các bài toán hình học không gian bằng tọa độ",
																											style: TextStyle(
																												color: Color(0xFF575757),
																												fontSize: 17,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"28/28 câu",
																										style: TextStyle(
																											color: Color(0xFF70758A),
																											fontSize: 10,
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
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"45%",
																														style: TextStyle(
																															color: Color(0xFF575757),
																															fontSize: 11,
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
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5B67D9),
																														),
																														width: 138,
																														height: 10,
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
																	color: Color(0xFFE5E7EF),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(18),
																color: Color(0xFFFFFFFF),
																boxShadow: [
																	BoxShadow(
																		color: Color(0x12252B5C),
																		blurRadius: 24,
																		offset: Offset(0, 8),
																	),
																],
															),
															padding: const EdgeInsets.all(20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 6),
																											child: Text(
																												"CHƯƠNG 2",
																												style: TextStyle(
																													color: Color(0xFFACACAC),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 6),
																											width: double.infinity,
																											child: Text(
																												"Vectơ và hệ tọa độ trong không gian",
																												style: TextStyle(
																													color: Color(0xFF6155F5),
																													fontSize: 20,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"5 chuyên đề ",
																											style: TextStyle(
																												color: Color(0xFF70758A),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						width: 26,
																						height: 27,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/kgiyaicq_expires_30_days.png",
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
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"20%",
																										style: TextStyle(
																											color: Color(0xFF5B67D9),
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(6),
																								color: Color(0xFFE8EAF2),
																							),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(6),
																											color: Color(0xFF5B67D9),
																										),
																										width: 59,
																										height: 10,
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