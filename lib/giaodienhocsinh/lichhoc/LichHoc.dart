import 'package:flutter/material.dart';
class LichHoc extends StatefulWidget {
	const LichHoc({super.key});
	@override
	LichHocState createState() => LichHocState();
}
class LichHocState extends State<LichHoc> {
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
										color: Color(0xFFFFFFFF),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																gradient: LinearGradient(
																	begin: Alignment(-1, -1),
																	end: Alignment(-1, 1),
																	colors: [
																		Color(0xFFFFFFFF),
																		Color(0xB0F3EBEB),
																	],
																),
															),
															padding: const EdgeInsets.only( top: 45),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 10, left: 11, right: 11),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 36),
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/dfkwej5a_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Lịch học",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(12),
																										color: Color(0xFFFC8888),
																									),
																									padding: const EdgeInsets.only( top: 6, bottom: 6, left: 5, right: 5),
																									child: Row(
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 9),
																												width: 24,
																												height: 24,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/047zleu5_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																											Text(
																												"  Thêm lịch học",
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(16),
																				color: Color(0xFFEEEEEE),
																			),
																			padding: const EdgeInsets.only( top: 12, right: 10),
																			margin: const EdgeInsets.only( bottom: 13, left: 7, right: 7),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 21, left: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Container(
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gsya02t1_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Text(
																										"Tháng 10, 2026",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 16,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Container(
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/dy4x8g43_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 24, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 38),
																											width: double.infinity,
																											child: Text(
																												"T2",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 37),
																											width: double.infinity,
																											child: Text(
																												"T3",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 41),
																											width: double.infinity,
																											child: Text(
																												"T4",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 44),
																											width: double.infinity,
																											child: Text(
																												"T5",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 44),
																											width: double.infinity,
																											child: Text(
																												"T6",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 38),
																											width: double.infinity,
																											child: Text(
																												"T7",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"CN",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 11,
																													fontWeight: FontWeight.bold,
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
																							margin: const EdgeInsets.only( bottom: 8, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 39),
																										child: Text(
																											"28",
																											style: TextStyle(
																												color: Color(0xFFBEBEBE),
																												fontSize: 11,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 37),
																										child: Text(
																											"29",
																											style: TextStyle(
																												color: Color(0xFFBEBEBE),
																												fontSize: 11,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"30",
																										style: TextStyle(
																											color: Color(0xFFBEBEBE),
																											fontSize: 11,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Text(
																										"1",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 11,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Text(
																										"2",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 11,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Text(
																										"3",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 11,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Text(
																										"4",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 11,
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
																								margin: const EdgeInsets.only( bottom: 32, left: 20),
																								child: Stack(
																									clipBehavior: Clip.none,
																									children: [
																										Column(
																											children: [
																												IntrinsicWidth(
																													child: IntrinsicHeight(
																														child: Stack(
																															clipBehavior: Clip.none,
																															children: [
																																Column(
																																	children: [
																																		Container(
																																			width: 279,
																																			height: 221,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/i2y08uw1_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																																Positioned(
																																	top: 93,
																																	left: 0,
																																	child: IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					IntrinsicWidth(
																																						child: IntrinsicHeight(
																																							child: Row(
																																								children: [
																																									Container(
																																										margin: const EdgeInsets.only( right: 261),
																																										child: Text(
																																											"12",
																																											style: TextStyle(
																																												color: Color(0xFF000000),
																																												fontSize: 11,
																																												fontWeight: FontWeight.bold,
																																											),
																																										),
																																									),
																																									Container(
																																										margin: const EdgeInsets.only( right: 41),
																																										child: Text(
																																											"17",
																																											style: TextStyle(
																																												color: Color(0xFF000000),
																																												fontSize: 11,
																																												fontWeight: FontWeight.bold,
																																											),
																																										),
																																									),
																																									Text(
																																										"18",
																																										style: TextStyle(
																																											color: Color(0xFF000000),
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
																																),
																																Positioned(
																																	bottom: 65,
																																	left: 0,
																																	child: IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				transform: Matrix4.translationValues(-2, 0, 0),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						IntrinsicWidth(
																																							child: IntrinsicHeight(
																																								child: Row(
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( right: 261),
																																											child: Text(
																																												"19",
																																												style: TextStyle(
																																													color: Color(0xFF000000),
																																													fontSize: 11,
																																													fontWeight: FontWeight.bold,
																																												),
																																											),
																																										),
																																										Container(
																																											margin: const EdgeInsets.only( right: 40),
																																											child: Text(
																																												"24",
																																												style: TextStyle(
																																													color: Color(0xFF000000),
																																													fontSize: 11,
																																													fontWeight: FontWeight.bold,
																																												),
																																											),
																																										),
																																										Text(
																																											"25",
																																											style: TextStyle(
																																												color: Color(0xFF000000),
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
																																	),
																																),
																																Positioned(
																																	bottom: 11,
																																	left: 0,
																																	child: IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				transform: Matrix4.translationValues(-1, 0, 0),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						IntrinsicWidth(
																																							child: IntrinsicHeight(
																																								child: Row(
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( right: 261),
																																											child: Text(
																																												"26",
																																												style: TextStyle(
																																													color: Color(0xFF000000),
																																													fontSize: 11,
																																													fontWeight: FontWeight.bold,
																																												),
																																											),
																																										),
																																										Container(
																																											margin: const EdgeInsets.only( right: 45),
																																											child: Text(
																																												"31",
																																												style: TextStyle(
																																													color: Color(0xFF000000),
																																													fontSize: 11,
																																													fontWeight: FontWeight.bold,
																																												),
																																											),
																																										),
																																										Text(
																																											"1",
																																											style: TextStyle(
																																												color: Color(0xFFBEBEBE),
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
																																	),
																																),
																															]
																														),
																													),
																												),
																											]
																										),
																										Positioned(
																											top: 28,
																											right: 0,
																											width: 37,
																											height: 37,
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(9),
																													color: Color(0xFFFF9698),
																												),
																												transform: Matrix4.translationValues(14, 0, 0),
																												width: 37,
																												height: 37,
																												child: SizedBox(),
																											),
																										),
																										Positioned(
																											top: 38,
																											left: 2,
																											child: IntrinsicWidth(
																												child: IntrinsicHeight(
																													child: Container(
																														padding: const EdgeInsets.only( left: 266),
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Row(
																																			children: [
																																				Container(
																																					margin: const EdgeInsets.only( right: 42),
																																					child: Text(
																																						"10",
																																						style: TextStyle(
																																							color: Color(0xFFFFFFFF),
																																							fontSize: 11,
																																							fontWeight: FontWeight.bold,
																																						),
																																					),
																																				),
																																				Text(
																																					"11",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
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
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 17, bottom: 17, right: 12),
																			margin: const EdgeInsets.only( bottom: 30, left: 7, right: 7),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 31, left: 19),
																						child: Text(
																							"Lịch học sắp tới",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 18,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFF1F6F8),
																							),
																							padding: const EdgeInsets.all(5),
																							margin: const EdgeInsets.only( bottom: 12, left: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFE0E0),
																													),
																													padding: const EdgeInsets.only( top: 11, bottom: 11, left: 9, right: 9),
																													margin: const EdgeInsets.only( right: 22),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 24,
																																height: 25,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3vi777gc_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7),
																														child: Text(
																															"Làm đề trắc nghiệm",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 21),
																														child: Text(
																															"Hôm nay • 8:30 - 10:00",
																															style: TextStyle(
																																color: Color(0xFF5B6472),
																																fontSize: 10,
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										width: 19,
																										height: 19,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/imu3z54d_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFF1F7F8),
																							),
																							padding: const EdgeInsets.all(5),
																							margin: const EdgeInsets.only( bottom: 11, left: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFDAF3FF),
																													),
																													padding: const EdgeInsets.only( top: 10, bottom: 10, left: 4, right: 4),
																													margin: const EdgeInsets.only( right: 21),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 29,
																																height: 29,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/qaa1o8bx_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7),
																														child: Text(
																															"Ôn tập lý thuyết",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Hôm nay • 13:30 - 15:00",
																														style: TextStyle(
																															color: Color(0xFF5B6472),
																															fontSize: 10,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										width: 19,
																										height: 19,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zfam1jwz_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFF1F7F8),
																							),
																							padding: const EdgeInsets.all(5),
																							margin: const EdgeInsets.only( left: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFDE0),
																													),
																													padding: const EdgeInsets.only( top: 9, bottom: 9, left: 4, right: 4),
																													margin: const EdgeInsets.only( right: 22),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 30,
																																height: 30,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/lgxmu0gc_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 8, right: 42),
																														child: Text(
																															"Làm bài tập",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Ngày mai • 07:00 - 08:30",
																														style: TextStyle(
																															color: Color(0xFF5B6472),
																															fontSize: 10,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										width: 19,
																										height: 19,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5onee2i1_expires_30_days.png",
																											fit: BoxFit.fill,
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
																			color: Color(0xFFFFFFFF),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/r80ofxu1_expires_30_days.png",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/8pumknsh_expires_30_days.png",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1s4tzz7n_expires_30_days.png",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/u35knppu_expires_30_days.png",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/unibfblf_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Cá nhân",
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