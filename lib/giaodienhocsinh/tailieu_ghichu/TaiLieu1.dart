import 'package:flutter/material.dart';
class TaiLieu1 extends StatefulWidget {
	const TaiLieu1({super.key});
	@override
	TaiLieu1State createState() => TaiLieu1State();
}
class TaiLieu1State extends State<TaiLieu1> {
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
															padding: const EdgeInsets.only( top: 50),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12, left: 11, right: 11),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( top: 31, right: 1),
																						width: 24,
																						height: 24,
																						child: SizedBox(),
																					),
																					Container(
																						margin: const EdgeInsets.only( top: 12, right: 2),
																						width: 6,
																						height: 12,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/92kpj1wm_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 5),
																												width: double.infinity,
																												child: Row(
																													mainAxisAlignment: MainAxisAlignment.spaceBetween,
																													children: [
																														Container(
																															width: 90,
																															height: 38,
																															child: SizedBox(),
																														),
																														Text(
																															"Tài liệu",
																															style: TextStyle(
																																color: Color(0xFF16202E),
																																fontSize: 18,
																																fontWeight: FontWeight.bold,
																															),
																														),
																														InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(12),
																																			color: Color(0xF7FB7679),
																																		),
																																		padding: const EdgeInsets.only( top: 10, bottom: 10, left: 8, right: 8),
																																		child: Row(
																																			children: [
																																				Container(
																																					margin: const EdgeInsets.only( right: 3),
																																					width: 17,
																																					height: 17,
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ehdxeqii_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				),
																																				Text(
																																					"Ghi chú",
																																					style: TextStyle(
																																						color: Color(0xFFF2EDED),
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
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Stack(
																													clipBehavior: Clip.none,
																													children: [
																														Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.only( left: 4, right: 4),
																																		width: double.infinity,
																																		child: Row(
																																			mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																			children: [
																																				Text(
																																					"Tất cả",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 12,
																																					),
																																				),
																																				Text(
																																					"Toán",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 12,
																																					),
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Stack(
																																							clipBehavior: Clip.none,
																																							children: [
																																								Column(
																																									children: [
																																										IntrinsicWidth(
																																											child: IntrinsicHeight(
																																												child: Row(
																																													children: [
																																														Container(
																																															margin: const EdgeInsets.only( right: 50),
																																															child: Text(
																																																"Lý",
																																																style: TextStyle(
																																																	color: Color(0xFF000000),
																																																	fontSize: 12,
																																																),
																																															),
																																														),
																																														IntrinsicWidth(
																																															child: IntrinsicHeight(
																																																child: Stack(
																																																	clipBehavior: Clip.none,
																																																	children: [
																																																		Column(
																																																			children: [
																																																				IntrinsicWidth(
																																																					child: IntrinsicHeight(
																																																						child: Row(
																																																							children: [
																																																								Container(
																																																									margin: const EdgeInsets.only( right: 32),
																																																									child: Text(
																																																										"Hóa",
																																																										style: TextStyle(
																																																											color: Color(0xFF000000),
																																																											fontSize: 12,
																																																										),
																																																									),
																																																								),
																																																								InkWell(
																																																									onTap: () { print('Pressed'); },
																																																									child: IntrinsicWidth(
																																																										child: IntrinsicHeight(
																																																											child: Container(
																																																												decoration: BoxDecoration(
																																																													borderRadius: BorderRadius.circular(17),
																																																													color: Color(0xFFECECEC),
																																																												),
																																																												padding: const EdgeInsets.only( top: 9, bottom: 9, left: 7, right: 7),
																																																												child: Column(
																																																													crossAxisAlignment: CrossAxisAlignment.start,
																																																													children: [
																																																														Text(
																																																															"Tin Học",
																																																															style: TextStyle(
																																																																color: Color(0xFF000000),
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
																																																		Positioned(
																																																			top: 0,
																																																			bottom: 0,
																																																			left: 0,
																																																			width: 59,
																																																			child: Container(
																																																				decoration: BoxDecoration(
																																																					borderRadius: BorderRadius.circular(17),
																																																					color: Color(0xFFECECEC),
																																																				),
																																																				transform: Matrix4.translationValues(-19, 0, 0),
																																																				width: 59,
																																																				child: SizedBox(),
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
																																									top: 0,
																																									bottom: 0,
																																									left: 0,
																																									width: 59,
																																									child: Container(
																																										decoration: BoxDecoration(
																																											borderRadius: BorderRadius.circular(17),
																																											color: Color(0xFFECECEC),
																																										),
																																										transform: Matrix4.translationValues(-24, 0, 0),
																																										width: 59,
																																										child: SizedBox(),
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
																															top: 0,
																															bottom: 0,
																															left: 0,
																															width: 59,
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(17),
																																	color: Color(0xFFFC7779),
																																),
																																transform: Matrix4.translationValues(-9, 0, 0),
																																width: 59,
																																child: SizedBox(),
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 25, left: 27, right: 27),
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
																								padding: const EdgeInsets.only( left: 9, right: 9),
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 11),
																											width: 16,
																											height: 16,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/imem3r8y_expires_30_days.png",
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
																															color: Color(0xFF9B9B9B),
																															fontSize: 13,
																															fontWeight: FontWeight.bold,
																														),
																														onChanged: (value) { 
																															setState(() { textField1 = value; });
																														},
																														decoration: InputDecoration(
																															hintText: "Tìm tài liệu...",
																															isDense: true,
																															contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFFBFBEBE),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(9),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 2, left: 6, right: 6),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											width: 37,
																											height: 37,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tn59hxek_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
																			margin: const EdgeInsets.only( bottom: 11, left: 21, right: 21),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																							margin: const EdgeInsets.only( bottom: 11),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 42,
																										height: 42,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h40u4kvn_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 27),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Tóm tắt công thức Toán 12.pdf",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1),
																															child: Text(
																																"Toán học • 2.4 MB • 10/10//2026 ",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 13,
																																),
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 4),
																										width: 20,
																										height: 20,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xky0jo03_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/28d7bds1_expires_30_days.png",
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
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.all(6),
																							margin: const EdgeInsets.only( bottom: 11),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 8),
																										width: 47,
																										height: 47,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6lkq3ct3_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 30),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 8),
																															child: Text(
																																"Đề thi thử Toán 12.doc",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 2),
																															child: Text(
																																"Toán học • 1.4 MB • 01/10//2026 ",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 13,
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
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																padding: const EdgeInsets.only( bottom: 1),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			width: 25,
																																			height: 25,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/jbzpkg7h_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 23),
																																			width: 24,
																																			height: 24,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/cxeimy7l_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 12, right: 12),
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 12),
																										width: 38,
																										height: 38,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/d72350vt_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 48),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Bảng công thức Vật Lý.xlxs",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Text(
																															"Vật lý • 0.9 MB • 02/10//2026 ",
																															style: TextStyle(
																																color: Color(0xFF5B6472),
																																fontSize: 13,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																padding: const EdgeInsets.only( bottom: 1),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			width: 25,
																																			height: 25,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/f9am9rix_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 23),
																																			width: 24,
																																			height: 24,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/n9vbt1ox_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 42,
																										height: 42,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5wne8xfg_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 5, right: 33),
																														child: Text(
																															"Lý thuyết Dao động.pdf ",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 13,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Vật lý • 3.1 MB • 05/10//2026 ",
																														style: TextStyle(
																															color: Color(0xFF5B6472),
																															fontSize: 13,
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
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	Container(
																																		width: 25,
																																		height: 25,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/z9rc4o53_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( left: 23),
																																		width: 24,
																																		height: 24,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/afh5tsd0_expires_30_days.png",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 42,
																										height: 42,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/u94y67q5_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 33),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Hóa học hữu cơ.pdf",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1),
																															child: Text(
																																"Hóa học • 2.0 MB • 10/10//2026 ",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 13,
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
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	Container(
																																		width: 25,
																																		height: 25,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5tl1xs7t_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( left: 23),
																																		width: 24,
																																		height: 24,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gqr02d45_expires_30_days.png",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.all(6),
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 47,
																										height: 47,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/a7ttchkm_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 35),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Tài liệu ôn thi Hóa học.doc",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1),
																															child: Text(
																																"Hóa học • 1.5 MB • 01/10//2026 ",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 13,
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
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																padding: const EdgeInsets.only( bottom: 1),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			width: 25,
																																			height: 25,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/9mmr6bhk_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 23),
																																			width: 24,
																																			height: 24,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/t59ey5tu_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 42,
																										height: 42,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/jd37r2m7_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 40),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Tin học cơ bản.pdf ",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1),
																															child: Text(
																																"Tin học • 3.1 MB • 05/10//2026 ",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 13,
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
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	Container(
																																		width: 25,
																																		height: 25,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/lhaw1rs2_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( left: 23),
																																		width: 24,
																																		height: 24,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/o8lw71ak_expires_30_days.png",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 6, bottom: 6, left: 11, right: 11),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 42,
																										height: 42,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/r4v6qn3p_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 33),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Ôn tập Ngữ văn 12.pdf",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1),
																															child: Text(
																																"Ngữ văn • 2.0 MB • 10/10//2026 ",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 13,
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
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	Container(
																																		width: 25,
																																		height: 25,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/68hwyu3l_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( left: 23),
																																		width: 24,
																																		height: 24,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gnwucb3s_expires_30_days.png",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(13),
																								color: Color(0xFFFCFCFC),
																							),
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 12, right: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 12),
																										width: 38,
																										height: 38,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/7ywywuae_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 26),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Bảng công thức Toán 12.xlxs",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Text(
																															"Toán học • 0.9 MB • 02/10//2026 ",
																															style: TextStyle(
																																color: Color(0xFF5B6472),
																																fontSize: 13,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																padding: const EdgeInsets.only( bottom: 1),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			width: 25,
																																			height: 25,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/vtrobizz_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 23),
																																			width: 24,
																																			height: 24,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/l2gt3k0l_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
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