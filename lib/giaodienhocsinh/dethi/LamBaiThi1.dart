import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi2.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi3.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/KetQuaBaiLam.dart';

class LamBaiThi1 extends StatefulWidget {
	const LamBaiThi1({super.key});
	@override
	_LamBaiThi1State createState() => _LamBaiThi1State();
}
class _LamBaiThi1State extends State<LamBaiThi1> {
	String textField1 = '';
	String textField2 = '';
	String textField3 = '';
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
																			margin: const EdgeInsets.only( bottom: 8, left: 11, right: 11),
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/w8dlc8je_expires_30_days.png",
																								fit: BoxFit.fill,
																								),
																							),
																						),
																					Text(
																						"Làm Đề",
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 22, bottom: 22, left: 26, right: 26),
																			margin: const EdgeInsets.only( bottom: 8, left: 16, right: 16),
																			width: double.infinity,
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(14),
																				image: DecorationImage(
																					image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/bfh2yih9_expires_30_days.png"),
																					fit: BoxFit.fill
																				),
																			),
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						width: 32,
																						height: 32,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/l90bscq0_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 10),
																										child: Text(
																											"Thời gian còn lại",
																											style: TextStyle(
																												color: Color(0xFF4A4C52),
																												fontSize: 11,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"01:29:45",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 22,
																											fontWeight: FontWeight.bold,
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
																					InkWell(
																						onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const KetQuaBaiLam(),
																																	),
																																); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(8),
																										color: Color(0xFFFF608B),
																									),
																									padding: const EdgeInsets.only( top: 11, bottom: 11, left: 16, right: 16),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Nộp bài",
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				gradient: LinearGradient(
																					begin: Alignment(-1, -1),
																					end: Alignment(-1, 1),
																					colors: [
																						Color(0xFF568EF3),
																						Color(0xFFC6C6C7),
																					],
																				),
																			),
																			margin: const EdgeInsets.only( bottom: 16, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																							color: Color(0xFF3A7FED),
																						),
																						width: 80,
																						height: 8,
																						child: SizedBox(),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 20, left: 15, right: 30),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Text(
																						"Câu 1/50",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 18,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Container(
																						decoration: BoxDecoration(
																							border: Border.all(
																								color: Color(0xFF9E9E9E),
																								width: 1,
																							),
																							borderRadius: BorderRadius.circular(3),
																							color: Color(0xFFFFFFFF),
																						),
																						margin: const EdgeInsets.only( right: 7),
																						width: 14,
																						height: 14,
																						child: SizedBox(),
																					),
																					Text(
																						"Đánh dấu",
																						style: TextStyle(
																							color: Color(0xFF5B6472),
																							fontSize: 12,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 22, left: 17, right: 17),
																		width: double.infinity,
																		child: Text(
																			"Cho khối chóp S.ABCD có chiều cao bằng 4 và đáy ABCD có diện tích bằng 3. Thể tích của khối chóp đã cho bằng?",
																			style: TextStyle(
																				color: Color(0xFF16202E),
																				fontSize: 16,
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
																				borderRadius: BorderRadius.circular(9),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( left: 9, right: 9),
																			margin: const EdgeInsets.only( bottom: 11, left: 19, right: 19),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/plwee1uw_expires_30_days.png",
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
																										color: Color(0xFF505357),
																										fontSize: 14,
																										fontWeight: FontWeight.bold,
																									),
																									onChanged: (value) { 
																										setState(() { textField1 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "7",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 18),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(9),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( left: 9, right: 9),
																			margin: const EdgeInsets.only( bottom: 11, left: 19, right: 19),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/56gcliql_expires_30_days.png",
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
																										color: Color(0xFF505357),
																										fontSize: 14,
																										fontWeight: FontWeight.bold,
																									),
																									onChanged: (value) { 
																										setState(() { textField2 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "5",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 18),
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 9, right: 9),
																			margin: const EdgeInsets.only( bottom: 11, left: 19, right: 19),
																			width: double.infinity,
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(9),
																				image: DecorationImage(
																					image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/m7q8tdqw_expires_30_days.png"),
																					fit: BoxFit.fill
																				),
																			),
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/c0zguh86_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"4",
																						style: TextStyle(
																							color: Color(0xFF505357),
																							fontSize: 14,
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
																				border: Border.all(
																					color: Color(0xFFE2E7F0),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(9),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( left: 9, right: 9),
																			margin: const EdgeInsets.only( bottom: 28, left: 19, right: 19),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h5aqn6s6_expires_30_days.png",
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
																										color: Color(0xFF505357),
																										fontSize: 14,
																										fontWeight: FontWeight.bold,
																									),
																									onChanged: (value) { 
																										setState(() { textField3 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "12",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 18),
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(20),
																									color: Color(0xFFEEF1F5),
																								),
																								padding: const EdgeInsets.only( top: 11, bottom: 11, left: 19),
																								margin: const EdgeInsets.only( right: 28),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"👈  Câu trước",
																											style: TextStyle(
																												color: Color(0xFFA9A9A9),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: InkWell(
																							onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const LamBaiThi2(),
																																	),
																																);
																																},
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(20),
																										color: Color(0xFF4587E0),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 10),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"👉  Câu tiếp theo",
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
																			color: Color(0xFFFFFFFF),
																			padding: const EdgeInsets.symmetric(vertical: 1),
																			margin: const EdgeInsets.only( bottom: 17, left: 19, right: 19),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFF4587E0),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"1",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const LamBaiThi2(),
																																	),
																																); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"2",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(
																																context,
																																MaterialPageRoute(
																																	builder: (context) => const LamBaiThi3(),
																																	),
																																); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"3",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"4",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 11),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"5",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"6",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"7",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"8",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"9",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"10",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"11",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 11),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"12",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"13",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"14",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"15",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"16",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"17",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"18",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"19",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 11),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"20",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"21",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"22",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													margin: const EdgeInsets.only( right: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"23",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const LamBaiThi2())); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: Color(0xFFEEF1F5),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 11),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"24",
																																style: TextStyle(
																																	color: Color(0xFF505357),
																																	fontSize: 18,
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
																			margin: const EdgeInsets.only( bottom: 80, left: 18, right: 18),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 26),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(5),
																												color: Color(0xFF4587E0),
																											),
																											margin: const EdgeInsets.only( right: 5),
																											width: 14,
																											height: 14,
																											child: SizedBox(),
																										),
																										Text(
																											"Đã trả lời",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 26),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFE5E5E5),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(5),
																												color: Color(0xFFEEF1F5),
																											),
																											margin: const EdgeInsets.only( right: 6),
																											width: 14,
																											height: 14,
																											child: SizedBox(),
																										),
																										Text(
																											"Chưa trả lời",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 26),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(5),
																												color: Color(0xFFFBF0A1),
																											),
																											margin: const EdgeInsets.only( right: 5),
																											width: 14,
																											height: 14,
																											child: SizedBox(),
																										),
																										Text(
																											"Đang xem",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Row(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(5),
																												color: Color(0xFFF43D24),
																											),
																											margin: const EdgeInsets.only( right: 5),
																											width: 14,
																											height: 14,
																											child: SizedBox(),
																										),
																										Text(
																											"Đã đánh dấu",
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