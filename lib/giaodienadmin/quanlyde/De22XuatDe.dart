import 'package:flutter/material.dart';
class De22XuatDe extends StatefulWidget {
	const De22XuatDe({super.key});
	@override
	De22XuatDeState createState() => De22XuatDeState();
}
class De22XuatDeState extends State<De22XuatDe> {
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
																			padding: const EdgeInsets.only( top: 36),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
														key: const ValueKey('admin-exam-back'),
														onTap: () => Navigator.maybePop(context),
														child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mjic0xgl_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Xuất đề",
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 17, left: 27),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Text(
																						"Đề thi thử THPT 2026 – Toán (Đề 01)",
																						style: TextStyle(
																							color: Color(0xFF144497),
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
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Định dạng",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFE5E7EB),
																											),
																											padding: const EdgeInsets.all(3),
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
																																				"PDF",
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
																																			"Word (.docx)",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Nội dung xuất",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFF144497),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																														),
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(6),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/pez10fa8_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																		color: Color(0xFF000000),
																																		fontSize: 14,
																																	),
																																	onChanged: (value) { 
																																		setState(() { textField1 = value; });
																																	},
																																	decoration: InputDecoration(
																																		hintText: "Đề thi",
																																		isDense: true,
																																		contentPadding: const EdgeInsets.symmetric(vertical: 15),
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
																													color: Color(0xFF144497),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																														),
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(6),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zulmjfws_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																		color: Color(0xFF000000),
																																		fontSize: 14,
																																	),
																																	onChanged: (value) { 
																																		setState(() { textField2 = value; });
																																	},
																																	decoration: InputDecoration(
																																		hintText: "Đáp án và lời giải chi tiết",
																																		isDense: true,
																																		contentPadding: const EdgeInsets.symmetric(vertical: 15),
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															border: Border.all(
																																color: Color(0xFF9AA6BD),
																																width: 1,
																															),
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFFFFFFFF),
																														),
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																alignment: Alignment.center,
																																margin: const EdgeInsets.only( right: 4),
																																width: double.infinity,
																																child: TextField(
																																	style: TextStyle(
																																		color: Color(0xFF000000),
																																		fontSize: 14,
																																	),
																																	onChanged: (value) { 
																																		setState(() { textField3 = value; });
																																	},
																																	decoration: InputDecoration(
																																		hintText: "Phiếu trả lời trắc nghiệm",
																																		isDense: true,
																																		contentPadding: const EdgeInsets.symmetric(vertical: 15),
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Số mã đề",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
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
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(13),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Số lượng mã đề",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 14,
																														),
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Row(
																																children: [
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(14),
																																		),
																																		margin: const EdgeInsets.only( right: 10),
																																		width: 28,
																																		height: 28,
																																		child: ClipRRect(
																																			borderRadius: BorderRadius.circular(14),
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/998luu0k_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( right: 13),
																																		child: Text(
																																			"4",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 18,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	),
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(14),
																																		),
																																		width: 28,
																																		height: 28,
																																		child: ClipRRect(
																																			borderRadius: BorderRadius.circular(14),
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6q8c1iik_expires_30_days.png",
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
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFDBE6FB),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Mã 101",
																																			style: TextStyle(
																																				color: Color(0xFF144497),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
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
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFDBE6FB),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Mã 102",
																																			style: TextStyle(
																																				color: Color(0xFF144497),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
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
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFDBE6FB),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Mã 103",
																																			style: TextStyle(
																																				color: Color(0xFF144497),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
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
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFDBE6FB),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Mã 104",
																																			style: TextStyle(
																																				color: Color(0xFF144497),
																																				fontSize: 11,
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFE8EFFB),
																							),
																							padding: const EdgeInsets.all(10),
																							margin: const EdgeInsets.only( bottom: 195),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										width: double.infinity,
																										child: Text(
																											"Mỗi mã đề được trộn thứ tự câu hỏi và phương án. Đáp án được xuất riêng theo từng mã đề. Khổ giấy A4.",
																											style: TextStyle(
																												color: Color(0xFF144497),
																												fontSize: 12,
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
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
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
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFEFD7D7),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Hủy",
																												style: TextStyle(
																													color: Color(0xFF3A1818),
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
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xD10B7024),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/oi2bdvyz_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Xuất file",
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