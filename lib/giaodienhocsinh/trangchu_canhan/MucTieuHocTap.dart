import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
class MucTieuHocTap extends StatefulWidget {
	const MucTieuHocTap({super.key});
	@override
	MucTieuHocTapState createState() => MucTieuHocTapState();
}
class MucTieuHocTapState extends State<MucTieuHocTap> {
	bool _showCompleted = false;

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
															padding: const EdgeInsets.only( top: 48),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 26, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					StudentBackButton(
																						icon: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xc0xau86_expires_30_days.png",
																							fit: BoxFit.fill,
																						),
																					),
																					Text(
																						"Mục tiêu học tập",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(100),
																						),
																						width: 34,
																						height: 34,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(100),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/cb8k10fd_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 317, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 30),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () => setState(() => _showCompleted = false),
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: _showCompleted
																															? Color(0xFFF1F2F6)
																															: Color(0xFFFF3B7D),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 10),
																													margin: const EdgeInsets.only( right: 8),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Hiện tại",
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
																									Expanded(
																										child: InkWell(
																											onTap: () => setState(() => _showCompleted = true),
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: _showCompleted
																															? Color(0xFFFF3B7D)
																															: Color(0xFFF1F2F6),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Đã hoàn thành",
																																style: TextStyle(
																																	color: _showCompleted
																																		? Color(0xFFFFFFFF)
																																		: Color(0xFF667085),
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
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(12),
																											margin: const EdgeInsets.only( bottom: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 42,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xix5z1ni_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Duy trì học 2 giờ mỗi ngày",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 6),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(2),
																																										color: Color(0xFFF0F1F5),
																																									),
																																									margin: const EdgeInsets.only( right: 22),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(2),
																																													color: Color(0xFFFF3B7D),
																																												),
																																												width: 137,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"70%",
																																							style: TextStyle(
																																								color: Color(0xFFFF3B7D),
																																								fontSize: 13,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Text(
																																			"01/10-31/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/n9edcve3_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(12),
																											margin: const EdgeInsets.only( bottom: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 42,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h1q2dxtv_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Hoàn thành môn Toán",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 6),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(2),
																																										color: Color(0xFFF0F1F5),
																																									),
																																									margin: const EdgeInsets.only( right: 11),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(2),
																																													color: Color(0xFFFF3B7D),
																																												),
																																												width: 124,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"60%",
																																							style: TextStyle(
																																								color: Color(0xFFFF3B7D),
																																								fontSize: 13,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Text(
																																			"01/10-20/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/n1s8pjp0_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(12),
																											margin: const EdgeInsets.only( bottom: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 42,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fmhghm5x_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Đọc 5 cuốn sách",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 6),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(2),
																																										color: Color(0xFFF0F1F5),
																																									),
																																									margin: const EdgeInsets.only( right: 15),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(2),
																																													color: Color(0xFFFF3B7D),
																																												),
																																												width: 81,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"40%",
																																							style: TextStyle(
																																								color: Color(0xFFFF3B7D),
																																								fontSize: 13,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Text(
																																			"01/10-31/12/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gr0qn35e_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(12),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 42,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/uum08oip_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Đạt chứng chỉ tiếng Anh B1",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 6),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(2),
																																										color: Color(0xFFF0F1F5),
																																									),
																																									margin: const EdgeInsets.only( right: 15),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(2),
																																													color: Color(0xFFFF3B7D),
																																												),
																																												width: 40,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"20%",
																																							style: TextStyle(
																																								color: Color(0xFFFF3B7D),
																																								fontSize: 13,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Text(
																																			"01/10-31/12/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zo72h6gm_expires_30_days.png",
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