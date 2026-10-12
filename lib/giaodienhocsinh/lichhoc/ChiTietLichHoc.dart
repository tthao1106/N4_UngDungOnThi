import 'package:flutter/material.dart';
class ChiTietLichHoc extends StatefulWidget {
	const ChiTietLichHoc({super.key});
	@override
	ChiTietLichHocState createState() => ChiTietLichHocState();
}
class ChiTietLichHocState extends State<ChiTietLichHoc> {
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
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 9, left: 11, right: 11),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3mckypew_expires_30_days.png",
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
																						margin: const EdgeInsets.only( right: 84),
																						child: Text(
																							"Lịch học",
																							style: TextStyle(
																								color: Color(0xFF16202E),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					InkWell(
																						onTap: () { print('Pressed'); },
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
																											Container(
																												width: 33,
																												height: 33,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/x8olmmi7_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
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
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 13),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 20),
																							width: 24,
																							height: 24,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fxes9hkx_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Container(
																							margin: const EdgeInsets.only( right: 22),
																							child: Text(
																								"Tháng 10, 2026",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Container(
																							width: 24,
																							height: 24,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/b5tf27gq_expires_30_days.png",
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
																			margin: const EdgeInsets.only( bottom: 21, left: 11, right: 11),
																			width: double.infinity,
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Row(
																						children: [
																							Expanded(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 49),
																										margin: const EdgeInsets.only( right: 9),
																										width: double.infinity,
																										child: Column(
																											children: [
																												Container(
																													margin: const EdgeInsets.only( bottom: 11),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0tcvqy1z_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 50),
																										margin: const EdgeInsets.only( right: 9),
																										width: double.infinity,
																										child: Column(
																											children: [
																												Container(
																													margin: const EdgeInsets.only( bottom: 10),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/f8yorfrf_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFFFFFFF),
																										),
																										margin: const EdgeInsets.only( right: 9),
																										width: double.infinity,
																										child: Row(
																											mainAxisAlignment: MainAxisAlignment.center,
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Container(
																													margin: const EdgeInsets.only( top: 48, bottom: 12, right: 3),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6skgizqn_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												),
																												Container(
																													margin: const EdgeInsets.only( top: 48),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/e2a4l2tn_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 49),
																										margin: const EdgeInsets.only( right: 11),
																										width: double.infinity,
																										child: Column(
																											children: [
																												Container(
																													margin: const EdgeInsets.only( bottom: 11),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5kxcrmg6_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 49),
																										margin: const EdgeInsets.only( right: 13),
																										width: double.infinity,
																										child: Column(
																											children: [
																												Container(
																													margin: const EdgeInsets.only( bottom: 11),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/m15bj07e_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFF4587E0),
																										),
																										margin: const EdgeInsets.only( right: 11),
																										width: double.infinity,
																										child: Row(
																											mainAxisAlignment: MainAxisAlignment.center,
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Container(
																													margin: const EdgeInsets.only( top: 49, bottom: 11, right: 4),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/kf9kqov4_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												),
																												Container(
																													margin: const EdgeInsets.only( top: 49),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/cqzmbpr9_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 49),
																										width: double.infinity,
																										child: Column(
																											children: [
																												Container(
																													margin: const EdgeInsets.only( bottom: 11),
																													width: 6,
																													height: 6,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zw8y0502_expires_30_days.png",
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
																					Positioned(
																						top: 12,
																						left: 15,
																						right: 15,
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicHeight(
																											child: Container(
																												width: double.infinity,
																												child: Row(
																													children: [
																														Expanded(
																															child: Container(
																																margin: const EdgeInsets.only( right: 40),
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
																																margin: const EdgeInsets.only( right: 42),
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
																																margin: const EdgeInsets.only( right: 43),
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
																																margin: const EdgeInsets.only( right: 41),
																																width: double.infinity,
																																child: Text(
																																	"T7",
																																	style: TextStyle(
																																		color: Color(0xFFFFFFFF),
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
																									]
																								),
																							),
																						),
																					),
																					Positioned(
																						bottom: 24,
																						left: 18,
																						right: 18,
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicHeight(
																											child: Container(
																												width: double.infinity,
																												child: Row(
																													mainAxisAlignment: MainAxisAlignment.spaceBetween,
																													children: [
																														Text(
																															"5",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																														Text(
																															"6",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																														Text(
																															"7",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																														Text(
																															"8",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																														Text(
																															"9",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
																															),
																														),
																														Text(
																															"10",
																															style: TextStyle(
																																color: Color(0xFFFFFFFF),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFE6F7FF),
																			),
																			padding: const EdgeInsets.all(10),
																			margin: const EdgeInsets.only( bottom: 23, left: 16, right: 16),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Thứ Bảy, 10 tháng 10, 2026",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 15,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Text(
																						"2 lịch học",
																						style: TextStyle(
																							color: Color(0xFF5B6472),
																							fontSize: 12,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 122, left: 21, right: 21),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( top: 28, right: 14),
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 10),
																											child: Text(
																												"08:30",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 112),
																											child: Text(
																												"10:00",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 14,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 10),
																											child: Text(
																												"13:30",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																												),
																											),
																										),
																										Text(
																											"15:00",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 14,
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
																								margin: const EdgeInsets.only( top: 38, right: 8),
																								child: Column(
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													margin: const EdgeInsets.only( bottom: 10),
																													child: Column(
																														children: [
																															Container(
																																width: 10,
																																height: 10,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/isozaahv_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Container(
																																decoration: BoxDecoration(
																																	gradient: LinearGradient(
																																		begin: Alignment(-1, -1),
																																		end: Alignment(-1, 1),
																																		colors: [
																																			Color(0xCCFF70CF),
																																			Color(0xFFFFFFFF),
																																		],
																																	),
																																),
																																width: 4,
																																height: 129,
																																child: SizedBox(),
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
																														Container(
																															width: 10,
																															height: 10,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xnr54nac_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Container(
																															decoration: BoxDecoration(
																																gradient: LinearGradient(
																																	begin: Alignment(-1, -1),
																																	end: Alignment(-1, 1),
																																	colors: [
																																		Color(0xCC3B59E0),
																																		Color(0xFFFFFFFF),
																																	],
																																),
																															),
																															width: 4,
																															height: 129,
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
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFFFFFFFF),
																												),
																												padding: const EdgeInsets.symmetric(vertical: 18),
																												margin: const EdgeInsets.only( bottom: 33),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 11, left: 11, right: 11),
																																width: double.infinity,
																																child: Row(
																																	crossAxisAlignment: CrossAxisAlignment.start,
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
																																						padding: const EdgeInsets.only( top: 10, bottom: 10, left: 8, right: 8),
																																						margin: const EdgeInsets.only( right: 22),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Container(
																																									width: 24,
																																									height: 28,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/y0h8tg7a_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																		),
																																		Expanded(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					margin: const EdgeInsets.only( right: 41),
																																					width: double.infinity,
																																					child: Column(
																																						crossAxisAlignment: CrossAxisAlignment.start,
																																						children: [
																																							Container(
																																								margin: const EdgeInsets.only( bottom: 10),
																																								child: Text(
																																									"Làm đề trắc nghiệm",
																																									style: TextStyle(
																																										color: Color(0xFF000000),
																																										fontSize: 14,
																																										fontWeight: FontWeight.bold,
																																									),
																																								),
																																							),
																																							Text(
																																								"Toán - Chương 1",
																																								style: TextStyle(
																																									color: Color(0xFF5B6472),
																																									fontSize: 10,
																																								),
																																							),
																																						]
																																					),
																																				),
																																			),
																																		),
																																		Container(
																																			width: 21,
																																			height: 21,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ttci3n9j_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFF7F7F7),
																																	),
																																	padding: const EdgeInsets.only( top: 3, bottom: 3, left: 14, right: 14),
																																	margin: const EdgeInsets.only( left: 74),
																																	child: Row(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( right: 9),
																																				width: 12,
																																				height: 12,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/p2wxe4n0_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																			Text(
																																				"Làm đề",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 10,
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
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFFFFFFFF),
																												),
																												padding: const EdgeInsets.symmetric(vertical: 21),
																												width: double.infinity,
																												child: Column(
																													children: [
																														IntrinsicHeight(
																															child: Container(
																																padding: const EdgeInsets.symmetric(vertical: 1),
																																margin: const EdgeInsets.only( bottom: 4, left: 15, right: 15),
																																width: double.infinity,
																																child: Row(
																																	crossAxisAlignment: CrossAxisAlignment.start,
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
																																						margin: const EdgeInsets.only( right: 17),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Container(
																																									width: 29,
																																									height: 29,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/z3juc819_expires_30_days.png",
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
																																							margin: const EdgeInsets.only( bottom: 10),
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
																																							"Tiếng Anh - Từ Vựng",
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
																																			width: 21,
																																			height: 21,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4jr6fc1f_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFF7F7F7),
																																	),
																																	padding: const EdgeInsets.only( top: 1, bottom: 1, left: 10, right: 10),
																																	child: Row(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( right: 8),
																																				width: 17,
																																				height: 17,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1zvbncne_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																			Text(
																																				"Học lý thuyết",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 10,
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFF4587E0),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 1),
																			margin: const EdgeInsets.only( bottom: 21, left: 27, right: 27),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 69, right: 7),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/anxscpxt_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"  Thêm lịch học",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/t4rxnt5m_expires_30_days.png",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pcyazkpj_expires_30_days.png",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/24su9eil_expires_30_days.png",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pmf6l8nt_expires_30_days.png",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pqd96129_expires_30_days.png",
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