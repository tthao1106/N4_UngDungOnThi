import 'package:flutter/material.dart';
class ThemLichHoc extends StatefulWidget {
	const ThemLichHoc({super.key});
	@override
	ThemLichHocState createState() => ThemLichHocState();
}
class ThemLichHocState extends State<ThemLichHoc> {
	String textField1 = '';
	String textField2 = '';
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
															padding: const EdgeInsets.only( top: 33),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 17, left: 11, right: 11),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/huxnqvi1_expires_30_days.png",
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
																						margin: const EdgeInsets.only( right: 55),
																						child: Text(
																							"Thêm lịch học",
																							style: TextStyle(
																								color: Color(0xFF16202E),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					InkWell(
																						onTap: () => Navigator.pop(context),
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(12),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 7, bottom: 7, left: 8, right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											InkWell(
																												onTap: () {
																													Navigator.pop(context);
																												},
																												child: Container(
																													width: 24,
																													height: 24,
																													child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/huxnqvi1_expires_30_days.png",
																													fit: BoxFit.fill,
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 15, left: 25, right: 25),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 4),
																								margin: const EdgeInsets.only( bottom: 15, left: 11),
																								child: Row(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 8),
																											child: Text(
																												"Tên lịch học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: 8,
																											height: 8,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/oanncilm_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x805B6472),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF9B9B9B),
																									fontSize: 13,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField1 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Ví dụ: Ôn tập Hàm số",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 11, bottom: 11, left: 16, right: 16),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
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
																			margin: const EdgeInsets.only( bottom: 15, left: 25, right: 25),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 4),
																								margin: const EdgeInsets.only( bottom: 15, left: 12),
																								child: Row(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 7),
																											child: Text(
																												"Môn học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: 8,
																											height: 8,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/q29fepyv_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x805B6472),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 4, bottom: 4, left: 16, right: 16),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 21),
																										width: 29,
																										height: 29,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/622ku4gc_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Text(
																										"Toán",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/9s87xigt_expires_30_days.png",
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
																			margin: const EdgeInsets.only( bottom: 15, left: 26, right: 26),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 3),
																								margin: const EdgeInsets.only( bottom: 16, left: 12),
																								child: Row(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 10),
																											child: Text(
																												"Ngày học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: 8,
																											height: 8,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ksmueod2_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0x805B6472),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( left: 16, right: 23),
																										width: 27,
																										height: 27,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/r5abz5wc_expires_30_days.png",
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
																													),
																													onChanged: (value) { 
																														setState(() { textField2 = value; });
																													},
																													decoration: InputDecoration(
																														hintText: "10/10/2026",
																														isDense: true,
																														contentPadding: const EdgeInsets.symmetric(vertical: 12),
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 15, left: 25, right: 25),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 3),
																								margin: const EdgeInsets.only( bottom: 16, left: 11),
																								child: Row(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 12),
																											child: Text(
																												"Thời gian",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: 8,
																											height: 8,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/r2tilps7_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													border: Border.all(
																														color: Color(0x805B6472),
																														width: 1,
																													),
																													borderRadius: BorderRadius.circular(10),
																													color: Color(0xFFFFFFFF),
																												),
																												padding: const EdgeInsets.symmetric(vertical: 12),
																												margin: const EdgeInsets.only( right: 25),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 9, left: 9),
																																	child: Row(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( right: 19),
																																				width: 28,
																																				height: 28,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/qpa4pi7o_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																			Text(
																																				"08:00",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 15,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Text(
																																			"Bắt đầu",
																																			style: TextStyle(
																																				color: Color(0xFF5B6472),
																																				fontSize: 15,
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
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													border: Border.all(
																														color: Color(0x805B6472),
																														width: 1,
																													),
																													borderRadius: BorderRadius.circular(10),
																													color: Color(0xFFFFFFFF),
																												),
																												padding: const EdgeInsets.symmetric(vertical: 12),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 9, left: 9),
																																	child: Row(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( right: 19),
																																				width: 28,
																																				height: 28,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4b5b9a7y_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																			Text(
																																				"09:30",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 15,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Text(
																																			"Kết thúc",
																																			style: TextStyle(
																																				color: Color(0xFF5B6472),
																																				fontSize: 15,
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
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				padding: const EdgeInsets.only( right: 43),
																				margin: const EdgeInsets.only( bottom: 24, left: 25),
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.symmetric(vertical: 4),
																									margin: const EdgeInsets.only( bottom: 16, left: 10),
																									child: Row(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 12),
																												child: Text(
																													"Loại lịch",
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 18,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																											Container(
																												width: 8,
																												height: 8,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/d7i9tjrc_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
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
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFDAF3FF),
																													),
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 4, right: 4),
																													margin: const EdgeInsets.only( right: 6),
																													child: Column(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( bottom: 6),
																																width: 40,
																																height: 40,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gb9rf4x1_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Text(
																																"Học lý thuyết",
																																style: TextStyle(
																																	color: Color(0xFF0065EE),
																																	fontSize: 11,
																																	fontWeight: FontWeight.bold,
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
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFE0E0),
																													),
																													padding: const EdgeInsets.only( top: 10, bottom: 10, left: 13, right: 13),
																													margin: const EdgeInsets.only( right: 6),
																													child: Column(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( bottom: 11),
																																width: 32,
																																height: 33,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/qnooqyxv_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Text(
																																"Làm bài tập",
																																style: TextStyle(
																																	color: Color(0xFFE800D5),
																																	fontSize: 11,
																																	fontWeight: FontWeight.bold,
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
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFC9FFEE),
																													),
																													padding: const EdgeInsets.only( top: 10, bottom: 10, left: 14, right: 14),
																													child: Column(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( bottom: 9),
																																width: 36,
																																height: 36,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/hakehzp7_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Text(
																																"Làm đề thi",
																																style: TextStyle(
																																	color: Color(0xFF1DA367),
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
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 21, left: 30, right: 30),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 19),
																						child: Text(
																							"Ghi chú",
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
																								border: Border.all(
																									color: Color(0x805B6472),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 13, left: 5),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 72),
																										child: Text(
																											"Nhập ghi chú...",
																											style: TextStyle(
																												color: Color(0xFF9B9B9B),
																												fontSize: 13,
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFF9698),
																			),
																			margin: const EdgeInsets.only( bottom: 22, left: 25, right: 25),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 70, right: 6),
																						width: 36,
																						height: 36,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/s31jaxdq_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						" Lưu lịch học",
																						style: TextStyle(
																							color: Color(0xFFFFFFFF),
																							fontSize: 18,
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