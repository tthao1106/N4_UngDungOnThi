import 'package:flutter/material.dart';
class ThiepLapMucTieu extends StatefulWidget {
	const ThiepLapMucTieu({super.key});
	@override
	ThiepLapMucTieuState createState() => ThiepLapMucTieuState();
}
class ThiepLapMucTieuState extends State<ThiepLapMucTieu> {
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
											padding: const EdgeInsets.only( bottom: 17),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFFCFCFC),
															padding: const EdgeInsets.symmetric(vertical: 19),
															margin: const EdgeInsets.only( bottom: 52),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 20, right: 10),
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/9z072rpe_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Text(
																		"Lộ trình học tập",
																		style: TextStyle(
																			color: Color(0xFF202124),
																			fontSize: 22,
																			fontWeight: FontWeight.bold,
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															padding: const EdgeInsets.only( right: 2),
															margin: const EdgeInsets.symmetric(horizontal: 21),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 30),
																		child: Text(
																			"Đặt mục tiêu ôn thi",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 30,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 15),
																			margin: const EdgeInsets.only( bottom: 22, left: 2),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 28, left: 18),
																						child: Text(
																							"Mục tiêu điểm số",
																							style: TextStyle(
																								color: Color(0xFF5D76A7),
																								fontSize: 15,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 40, left: 46, right: 46),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"--",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 35,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"/30 điểm (tổ hợp 3 môn)",
																										style: TextStyle(
																											color: Color(0xFF787878),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 15, right: 18),
																			margin: const EdgeInsets.only( bottom: 17, left: 3),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 21, left: 18),
																						child: Text(
																							"Tổ hợp",
																							style: TextStyle(
																								color: Color(0xFF5D76A7),
																								fontSize: 15,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 19, left: 18),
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
																														borderRadius: BorderRadius.circular(20),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 18),
																													margin: const EdgeInsets.only( right: 8),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Toán",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 15,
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
																														borderRadius: BorderRadius.circular(20),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 17),
																													margin: const EdgeInsets.only( right: 8),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Vật lý",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 15,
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
																														borderRadius: BorderRadius.circular(20),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 17),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Hoá học",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 15,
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
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 20, left: 18),
																								child: Row(
																									children: [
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
																															borderRadius: BorderRadius.circular(20),
																														),
																														padding: const EdgeInsets.only( top: 16, bottom: 16, left: 18, right: 18),
																														margin: const EdgeInsets.only( right: 11),
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																Text(
																																	"Tiếng anh",
																																	style: TextStyle(
																																		color: Color(0xFF000000),
																																		fontSize: 15,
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
																															borderRadius: BorderRadius.circular(20),
																														),
																														padding: const EdgeInsets.only( top: 17, bottom: 17, left: 23, right: 23),
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																Text(
																																	"Ngữ văn",
																																	style: TextStyle(
																																		color: Color(0xFF000000),
																																		fontSize: 15,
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
																										borderRadius: BorderRadius.circular(20),
																									),
																									padding: const EdgeInsets.only( top: 17, bottom: 17, left: 22, right: 22),
																									margin: const EdgeInsets.only( bottom: 52, left: 17),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Sinh học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 15,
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
																			margin: const EdgeInsets.only( bottom: 63, left: 3),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 16),
																								margin: const EdgeInsets.only( right: 7),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 13, left: 18),
																											child: Text(
																												"Ngày thi",
																												style: TextStyle(
																													color: Color(0xFF5D76A7),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 40, left: 27),
																											child: Text(
																												"11/06/2027",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 20,
																													fontWeight: FontWeight.bold,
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
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 11),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 27),
																											child: Text(
																												"Giờ học mỗi ngày",
																												style: TextStyle(
																													color: Color(0xFF5D76A7),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 43),
																											child: Text(
																												"--",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 25,
																													fontWeight: FontWeight.bold,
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(20),
																					color: Color(0xFF0045D1),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 16),
																				margin: const EdgeInsets.only( left: 3),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Tiếp theo",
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