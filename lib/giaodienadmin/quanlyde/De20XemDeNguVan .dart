import 'package:flutter/material.dart';
class De20XemDeNguVan  extends StatefulWidget {
	const De20XemDeNguVan ({super.key});
	@override
	De20XemDeNguVanState createState() => De20XemDeNguVanState();
}
class De20XemDeNguVanState extends State<De20XemDeNguVan > {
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
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFF6F4F0),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( top: 36, left: 27),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uf0ovzdg_expires_30_days.png",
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
																						margin: const EdgeInsets.only( top: 41),
																						child: Text(
																							"Xem đề",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 20,
																								fontWeight: FontWeight.bold,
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
																						margin: const EdgeInsets.only( top: 53),
																						width: 157,
																						height: 1,
																						child: SizedBox(),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( top: 41),
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/8f3ufz54_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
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
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													color: Color(0xFFE5E7EB),
																												),
																												padding: const EdgeInsets.all(3),
																												margin: const EdgeInsets.only( right: 10),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Expanded(
																															child: InkWell(
																																onTap: () { print('Pressed'); },
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(8),
																																			color: Color(0xFFFFFFFF),
																																		),
																																		padding: const EdgeInsets.symmetric(vertical: 8),
																																		margin: const EdgeInsets.only( right: 2),
																																		width: double.infinity,
																																		child: Column(
																																			children: [
																																				Text(
																																					"Đề thi",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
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
																														Expanded(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 8),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"Hướng dẫn chấm",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 13,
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
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 10, bottom: 10, left: 13, right: 13),
																													child: Row(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( right: 7),
																																child: Text(
																																	"Mã đề 201",
																																	style: TextStyle(
																																		color: Color(0xFF072C56),
																																		fontSize: 13,
																																		fontWeight: FontWeight.bold,
																																	),
																																),
																															),
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																),
																																width: 16,
																																height: 16,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(10),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/iixdwexw_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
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
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(4),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 17),
																							margin: const EdgeInsets.only( bottom: 253),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 17, right: 17),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"ĐỀ THI THỬ",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"TỐT NGHIỆP THPT 2026",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Bài thi: NGỮ VĂN",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Thời gian làm bài: 120 phút",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Text(
																																			"Mã đề: 201",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 11,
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
																									Container(
																										color: Color(0xFFCBD5E1),
																										margin: const EdgeInsets.only( bottom: 8, left: 17, right: 17),
																										height: 1,
																										width: double.infinity,
																										child: SizedBox(),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17),
																										child: Text(
																											"I. ĐỌC HIỂU (4,0 điểm)",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17),
																										child: Text(
																											"Đọc ngữ liệu sau và thực hiện các yêu cầu:",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											alignment: Alignment.center,
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(4),
																												color: Color(0xFFF6F4F0),
																											),
																											margin: const EdgeInsets.only( bottom: 8, left: 17, right: 17),
																											width: double.infinity,
																											child: TextField(
																												style: TextStyle(
																													color: Color(0xFF6B7280),
																													fontSize: 11,
																												),
																												onChanged: (value) { 
																													setState(() { textField1 = value; });
																												},
																												decoration: InputDecoration(
																													hintText: "[Ngữ liệu: trích từ bài thơ “Đất nước” (Nguyễn Khoa Điềm)]",
																													isDense: true,
																													contentPadding: const EdgeInsets.all(8),
																													border: InputBorder.none,
																													focusedBorder: InputBorder.none,
																													filled: false,
																												),
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17, right: 30),
																										width: double.infinity,
																										child: Text(
																											"Câu 1 (0,5 điểm). Xác định phương thức biểu đạt chính của đoạn trích.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17, right: 17),
																										width: double.infinity,
																										child: Text(
																											"Câu 2 (1,0 điểm). Chỉ ra và nêu tác dụng của một biện pháp tu từ.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17),
																										child: Text(
																											"Câu 3 (1,0 điểm). Nêu nội dung chính của đoạn trích.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17),
																										child: Text(
																											"Câu 4 (1,5 điểm). Rút ra thông điệp có ý nghĩa với bản thân.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17),
																										child: Text(
																											"II. VIẾT (6,0 điểm)",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17, right: 33),
																										width: double.infinity,
																										child: Text(
																											"Câu 1 (2,0 điểm). Viết đoạn văn (khoảng 200 chữ) nêu suy nghĩ về ý nghĩa của sự tử tế trong cuộc sống.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 17, right: 41),
																										width: double.infinity,
																										child: Text(
																											"Câu 2 (4,0 điểm). Phân tích hình tượng nhân vật Mị trong đoạn trích “Vợ chồng A Phủ” (Tô Hoài).",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 11,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Column(
																												children: [
																													Text(
																														"––––––––– HẾT –––––––––",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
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
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 28),
																						child: Text(
																							"Trang 1 / 1",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
																								fontSize: 13,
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