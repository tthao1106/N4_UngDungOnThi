import 'package:flutter/material.dart';
class CauHoi05ChonDoKho extends StatefulWidget {
	const CauHoi05ChonDoKho({super.key});
	@override
	CauHoi05ChonDoKhoState createState() => CauHoi05ChonDoKhoState();
}
class CauHoi05ChonDoKhoState extends State<CauHoi05ChonDoKho> {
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
																margin: const EdgeInsets.only( bottom: 17, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1hgdlv14_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Chọn độ khó",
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
													Container(
														margin: const EdgeInsets.only( bottom: 21, left: 27),
														child: Text(
															"Toán › Hàm số và đồ thị",
															style: TextStyle(
																color: Color(0xFF144497),
																fontSize: 13,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFD4E8D1),
															),
															padding: const EdgeInsets.only( top: 22, bottom: 22, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 16, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 9),
																						child: Text(
																							"Nhận biết",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 25),
																						child: Text(
																							"180 câu hỏi",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		width: 28,
																		height: 28,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/hty83ao2_expires_30_days.png",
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
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFD6E4F7),
															),
															padding: const EdgeInsets.only( top: 22, bottom: 22, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 16, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 9),
																						child: Text(
																							"Thông hiểu",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 42),
																						child: Text(
																							"210 câu hỏi",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		width: 28,
																		height: 28,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/u0jx3fc8_expires_30_days.png",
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
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFDE8CF),
															),
															padding: const EdgeInsets.only( top: 22, bottom: 22, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 16, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 9),
																						child: Text(
																							"Vận dụng",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 23),
																						child: Text(
																							"150 câu hỏi",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		width: 28,
																		height: 28,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/s1pv0g7n_expires_30_days.png",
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
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFF8D7D3),
															),
															padding: const EdgeInsets.only( top: 22, bottom: 22, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 27, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 9),
																						child: Text(
																							"Vận dụng cao",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 74),
																						child: Text(
																							"80 câu hỏi",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		width: 28,
																		height: 28,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/m7hlewhb_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Tổng cộng: 620 câu hỏi",
																		style: TextStyle(
																			color: Color(0xFF072C56),
																			fontSize: 15,
																			fontWeight: FontWeight.bold,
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