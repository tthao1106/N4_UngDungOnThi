import 'package:flutter/material.dart';
class TrangChuyenDeToan extends StatefulWidget {
	const TrangChuyenDeToan({super.key});
	@override
	TrangChuyenDeToanState createState() => TrangChuyenDeToanState();
}
class TrangChuyenDeToanState extends State<TrangChuyenDeToan> {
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
										color: Color(0xFFEEF1F7),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											padding: const EdgeInsets.only( left: 20, right: 20),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															width: double.infinity,
															child: Stack(
																clipBehavior: Clip.none,
																children: [
																	Column(
																		crossAxisAlignment: CrossAxisAlignment.start,
																		children: [
																			IntrinsicHeight(
																				child: Container(
																					width: double.infinity,
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Container(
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
																								margin: const EdgeInsets.only( bottom: 31),
																								height: 154,
																								width: double.infinity,
																								child: SizedBox(),
																							),
																							IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.symmetric(vertical: 179),
																									margin: const EdgeInsets.only( bottom: 31),
																									width: double.infinity,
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
																													margin: const EdgeInsets.only( bottom: 10),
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
																																										"CHƯƠNG 3",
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
																																										"Các số đặc trưng đo mức độ phân tán của mẫu số liệu",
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
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/jglzznro_expires_30_days.png",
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
																																										"CHƯƠNG 4",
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
																																										"Nguyên hàm và tích phân",
																																										style: TextStyle(
																																											color: Color(0xFF6155F5),
																																											fontSize: 20,
																																											fontWeight: FontWeight.bold,
																																										),
																																									),
																																								),
																																								Text(
																																									"6 chuyên đề ",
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
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/p7o3t37w_expires_30_days.png",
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
																									padding: const EdgeInsets.only( top: 20, left: 20),
																									width: double.infinity,
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												margin: const EdgeInsets.only( bottom: 116),
																												child: Text(
																													"CHƯƠNG 6",
																													style: TextStyle(
																														color: Color(0xFFACACAC),
																														fontSize: 15,
																														fontWeight: FontWeight.bold,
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
																	Positioned(
																		top: 164,
																		left: 0,
																		right: 0,
																		child: IntrinsicHeight(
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/734s43g2_expires_30_days.png",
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
																	),
																	Positioned(
																		bottom: 164,
																		left: 0,
																		right: 0,
																		child: IntrinsicHeight(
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
																																	"CHƯƠNG 5",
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
																																	"Phương trình mặt phẳng và đường thẳng trong không gian",
																																	style: TextStyle(
																																		color: Color(0xFF6155F5),
																																		fontSize: 20,
																																		fontWeight: FontWeight.bold,
																																	),
																																),
																															),
																															Text(
																																"6 chuyên đề ",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/dj5mmrz2_expires_30_days.png",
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
																	),
																	Positioned(
																		top: 121,
																		left: 0,
																		right: 0,
																		child: IntrinsicHeight(
																			child: Container(
																				color: Color(0xFFFCFCFC),
																				padding: const EdgeInsets.only( top: 20, bottom: 20, left: 20),
																				transform: Matrix4.translationValues(20, 0, 0),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 9),
																											width: 24,
																											height: 24,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/wfgf8e9h_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Text(
																											"Chuyên đề",
																											style: TextStyle(
																												color: Color(0xFF202124),
																												fontSize: 20,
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
																	),
																	Positioned(
																		bottom: 121,
																		left: 0,
																		right: 0,
																		child: IntrinsicHeight(
																			child: Container(
																				color: Color(0xFFFFFFFF),
																				transform: Matrix4.translationValues(20, 0, 0),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Row(
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																													margin: const EdgeInsets.only( right: 1),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(16),
																																),
																																margin: const EdgeInsets.only( bottom: 4),
																																width: 56,
																																height: 32,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(16),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/jhlq8n7s_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Trang chủ",
																																style: TextStyle(
																																	color: Color(0xFF49454F),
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
																													padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																													margin: const EdgeInsets.only( right: 1),
																													child: Column(
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(16),
																																),
																																margin: const EdgeInsets.only( bottom: 4),
																																width: 56,
																																height: 32,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(16),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/w9nnlfi8_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Đề thi",
																																style: TextStyle(
																																	color: Color(0xFF49454F),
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
																													padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																													child: Column(
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(16),
																																),
																																margin: const EdgeInsets.only( bottom: 4),
																																width: 56,
																																height: 32,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(16),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/qceuf2id_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Lịch học",
																																style: TextStyle(
																																	color: Color(0xFF49454F),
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
																													padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																													child: Column(
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(16),
																																),
																																margin: const EdgeInsets.only( bottom: 4),
																																width: 56,
																																height: 32,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(16),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/mxitm4hi_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Tài liệu",
																																style: TextStyle(
																																	color: Color(0xFF49454F),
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