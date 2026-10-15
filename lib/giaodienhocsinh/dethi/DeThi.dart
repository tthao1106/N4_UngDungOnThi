import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi1.dart';

class DeThi extends StatefulWidget {
	const DeThi({super.key});
	@override
	_DeThiState createState() => _DeThiState();
}
class _DeThiState extends State<DeThi> {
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
												color: Color(0xFFFFF3F3),
												width: 1,
											),
											color: Color(0xFFFFFFFF),
										),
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
																			margin: const EdgeInsets.only( bottom: 26, left: 11, right: 11),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					InkWell(
																						onTap: () {
																							Navigator.pop(context);
																						},
																						child: Container(
																							width: 24,
																							height: 24,
																							child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1kgnnsol_expires_30_days.png",
																							fit: BoxFit.fill,
																							),
																						),
																						),
																					Text(
																						"Đề Thi",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: SizedBox(),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 10, left: 18),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 75),
																							child: Text(
																								"Môn học",
																								style: TextStyle(
																									color: Color(0xFF5B6472),
																									fontSize: 13,
																								),
																							),
																						),
																						Container(
																							margin: const EdgeInsets.only( right: 84),
																							child: Text(
																								"Loại đề",
																								style: TextStyle(
																									color: Color(0xFF5B6472),
																									fontSize: 13,
																								),
																							),
																						),
																						Text(
																							"Mức độ",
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 21, left: 13, right: 13),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFFE2E7F0),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(8),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 6, bottom: 6, left: 7, right: 7),
																								margin: const EdgeInsets.only( right: 17),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Toán",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																										Container(
																											width: 18,
																											height: 18,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/95h80vmi_expires_30_days.png",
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
																									border: Border.all(
																										color: Color(0xFFE2E7F0),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(8),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 6, bottom: 6, left: 7, right: 7),
																								margin: const EdgeInsets.only( right: 17),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Tất cả",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																										Container(
																											width: 18,
																											height: 18,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/mw80rse9_expires_30_days.png",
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
																									border: Border.all(
																										color: Color(0xFFE2E7F0),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(8),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 6, bottom: 6, left: 7, right: 7),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Tất cả",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																										Container(
																											width: 18,
																											height: 18,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0os8fii0_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 12),
																			margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 7, left: 12, right: 47),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFD2E1FC),
																													),
																													padding: const EdgeInsets.all(3),
																													margin: const EdgeInsets.only( right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 35,
																																height: 35,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3f33s1rq_expires_30_days.png",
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
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 10),
																															child: Text(
																																"Đề thi thử THPTQG 2024 - Đề 1",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 16,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1),
																															child: Text(
																																"Toán • 50 câu • 90 phút",
																																style: TextStyle(
																																	color: Color(0xFF4A4C52),
																																	fontSize: 11,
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
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.end,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 11),
																												child: Row(
																													children: [
																														InkWell(
																															onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFFCFF7D3),
																																		),
																																		padding: const EdgeInsets.only( top: 11, bottom: 11, left: 13, right: 13),
																																		margin: const EdgeInsets.only( right: 97),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Trung bình",
																																					style: TextStyle(
																																						color: Color(0xFF16780F),
																																						fontSize: 13,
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
																															onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const LamBaiThi1(),
																																	),
																																);
																															},
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFF487CCE),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 16, right: 16),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Làm đề",
																																					style: TextStyle(
																																						color: Color(0xFFFFFFFF),
																																						fontSize: 13,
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
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 12),
																			margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 7, left: 12),
																								child: Row(
																									children: [
																										InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																											child: IntrinsicWidth(
																												child: IntrinsicHeight(
																													child: Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																															color: Color(0xFFD2E1FC),
																														),
																														padding: const EdgeInsets.all(3),
																														margin: const EdgeInsets.only( right: 10),
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																Container(
																																	width: 35,
																																	height: 35,
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tadg5z1q_expires_30_days.png",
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
																															margin: const EdgeInsets.only( bottom: 8),
																															child: Text(
																																"Đề minh họa THPTQG 2024",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 16,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1, right: 84),
																															child: Text(
																																"Toán • 50 câu • 90 phút",
																																style: TextStyle(
																																	color: Color(0xFF4A4C52),
																																	fontSize: 11,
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
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.end,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 11),
																												child: Row(
																													children: [
																														InkWell(
																															onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFFFFD8D8),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 15, right: 15),
																																		margin: const EdgeInsets.only( right: 140),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Khó",
																																					style: TextStyle(
																																						color: Color(0xFFF40505),
																																						fontSize: 13,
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
																															onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const LamBaiThi1(),
																																	),
																																);
																															},
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFF487CCE),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 16, right: 16),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Làm đề",
																																					style: TextStyle(
																																						color: Color(0xFFFFFFFF),
																																						fontSize: 13,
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
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 12),
																			margin: const EdgeInsets.only( bottom: 13, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 7, left: 12),
																								child: Row(
																									children: [
																										InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																											child: IntrinsicWidth(
																												child: IntrinsicHeight(
																													child: Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																															color: Color(0xFFD2E1FC),
																														),
																														padding: const EdgeInsets.all(3),
																														margin: const EdgeInsets.only( right: 10),
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																Container(
																																	width: 35,
																																	height: 35,
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/qvfpqoct_expires_30_days.png",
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
																															margin: const EdgeInsets.only( bottom: 8),
																															child: Text(
																																"Đề ôn tập chương 1: Hàm số",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 16,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1, right: 89),
																															child: Text(
																																"Toán • 40 câu • 45 phút",
																																style: TextStyle(
																																	color: Color(0xFF4A4C52),
																																	fontSize: 11,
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
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.end,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 11),
																												child: Row(
																													children: [
																														InkWell(
																															onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFFCCFCC7),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 13, right: 13),
																																		margin: const EdgeInsets.only( right: 151),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Dễ",
																																					style: TextStyle(
																																						color: Color(0xFF16780F),
																																						fontSize: 13,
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
																															onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFF487CCE),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 16, right: 16),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Làm đề",
																																					style: TextStyle(
																																						color: Color(0xFFFFFFFF),
																																						fontSize: 13,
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
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 12),
																			margin: const EdgeInsets.only( bottom: 127, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 7, left: 12),
																								child: Row(
																									children: [
																										InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																											child: IntrinsicWidth(
																												child: IntrinsicHeight(
																													child: Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																															color: Color(0xFFD2E1FC),
																														),
																														padding: const EdgeInsets.all(3),
																														margin: const EdgeInsets.only( right: 10),
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																Container(
																																	width: 35,
																																	height: 35,
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3tp95o1d_expires_30_days.png",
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
																															margin: const EdgeInsets.only( bottom: 8),
																															child: Text(
																																"Đề tổng hợp theo chuyên đề",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 16,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 1, right: 90),
																															child: Text(
																																"Toán • 40 câu • 60 phút",
																																style: TextStyle(
																																	color: Color(0xFF4A4C52),
																																	fontSize: 11,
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
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.end,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 11),
																												child: Row(
																													children: [
																														InkWell(
																															onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi1())); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFFCCFCC7),
																																		),
																																		padding: const EdgeInsets.only( top: 11, bottom: 11, left: 13, right: 13),
																																		margin: const EdgeInsets.only( right: 97),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Trung bình",
																																					style: TextStyle(
																																						color: Color(0xFF16780F),
																																						fontSize: 13,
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
																															onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const LamBaiThi1(),
																																	),
																																);
																															},
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFF487CCE),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 16, right: 16),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"Làm đề",
																																					style: TextStyle(
																																						color: Color(0xFFFFFFFF),
																																						fontSize: 13,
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
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.home), child: IntrinsicHeight(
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/i2a3rdn3_expires_30_days.png",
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
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.exams), child: IntrinsicHeight(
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/dco60bjd_expires_30_days.png",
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
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.schedule), child: IntrinsicHeight(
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/wr8fxvrx_expires_30_days.png",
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
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.documents), child: IntrinsicHeight(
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/dl6hea7q_expires_30_days.png",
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
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.profile), child: IntrinsicHeight(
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/w6dwjze6_expires_30_days.png",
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
																						)),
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