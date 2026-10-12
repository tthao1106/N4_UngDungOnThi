import 'package:flutter/material.dart';
class DanhMuc05CauTrucDeTheoMon extends StatefulWidget {
	const DanhMuc05CauTrucDeTheoMon({super.key});
	@override
	DanhMuc05CauTrucDeTheoMonState createState() => DanhMuc05CauTrucDeTheoMonState();
}
class DanhMuc05CauTrucDeTheoMonState extends State<DanhMuc05CauTrucDeTheoMon> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ena6odbh_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Cấu trúc đề thi",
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
															margin: const EdgeInsets.only( bottom: 269, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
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
																										borderRadius: BorderRadius.circular(16),
																										color: Color(0xFF0D99FF),
																									),
																									padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																									margin: const EdgeInsets.only( right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Toán",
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
																										borderRadius: BorderRadius.circular(16),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 8, bottom: 8, left: 15, right: 15),
																									margin: const EdgeInsets.only( right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Tiếng Anh",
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
																										borderRadius: BorderRadius.circular(16),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 8, bottom: 8, left: 15, right: 15),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Ngữ văn",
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFD9F0F4),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Thời gian làm bài",
																						style: TextStyle(
																							color: Color(0xFF072C56),
																							fontSize: 13,
																						),
																					),
																					Text(
																						"90 phút • 22 câu",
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF8EDED),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Phần I • Nhiều lựa chọn (4 chọn 1)",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"12 câu • 0,25 điểm/câu",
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
																							fontSize: 22,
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
																				color: Color(0xFFFDF7D6),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Phần II • Đúng/sai (4 ý a, b, c, d)",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"4 câu • tối đa 1 điểm/câu",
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
																							fontSize: 22,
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
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Phần III • Trả lời ngắn",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"6 câu • 0,5 điểm/câu",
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
																							fontSize: 22,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12, right: 20),
																		width: double.infinity,
																		child: Text(
																			"Cấu trúc mẫu theo đề THPT quốc gia, có thể điều chỉnh theo từng năm học.",
																			style: TextStyle(
																				color: Color(0xFF757575),
																				fontSize: 11,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		height: 8,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Lưu cấu trúc",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 15,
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4pxfntkh_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3p0st1ob_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r77hdj4x_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cxfrk1gy_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3jdkmwph_expires_30_days.png",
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