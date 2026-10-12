import 'package:flutter/material.dart';
class DanhMuc04MucDoKho extends StatefulWidget {
	const DanhMuc04MucDoKho({super.key});
	@override
	DanhMuc04MucDoKhoState createState() => DanhMuc04MucDoKhoState();
}
class DanhMuc04MucDoKhoState extends State<DanhMuc04MucDoKho> {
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
										color: Color(0xFFF6F4F0),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											padding: const EdgeInsets.only( top: 36),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kxwzg2vw_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Mức độ khó",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	]
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 320, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Dùng chung cho tất cả môn học",
																			style: TextStyle(
																				color: Color(0xFF4A5B6B),
																				fontSize: 12,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFD4E8D1),
																									),
																									padding: const EdgeInsets.only( top: 9, bottom: 9, left: 14, right: 14),
																									margin: const EdgeInsets.only( right: 12),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"1",
																												style: TextStyle(
																													color: Color(0xFF168763),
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
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Nhận biết",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Nhớ và nhắc lại kiến thức, công thức cơ bản",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"✎",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 18,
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
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFD9F0F4),
																									),
																									padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																									margin: const EdgeInsets.only( right: 12),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"2",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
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
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Thông hiểu",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Giải thích, diễn giải, áp dụng trực tiếp",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"✎",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 18,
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
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFFDF7D6),
																									),
																									padding: const EdgeInsets.only( top: 8, bottom: 8, left: 13, right: 13),
																									margin: const EdgeInsets.only( right: 12),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"3",
																												style: TextStyle(
																													color: Color(0xFF9A6B00),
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
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Vận dụng",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Giải quyết tình huống quen thuộc, nhiều bước",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"✎",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 18,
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
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFF8D7D3),
																									),
																									padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																									margin: const EdgeInsets.only( right: 12),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"4",
																												style: TextStyle(
																													color: Color(0xFFC0392B),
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
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Vận dụng cao",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Tình huống mới, tổng hợp nhiều chuyên đề",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"✎",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 18,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		width: double.infinity,
																		child: Text(
																			"Thay đổi mô tả chỉ ảnh hưởng nhãn hiển thị, không đổi mức độ của câu hỏi đã có.",
																			style: TextStyle(
																				color: Color(0xFF757575),
																				fontSize: 11,
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 21, right: 21),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uxio5lin_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xy733110_expires_30_days.png",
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
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0i8mq98v_expires_30_days.png",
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
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6e4trzet_expires_30_days.png",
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
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/a7ghzfgn_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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