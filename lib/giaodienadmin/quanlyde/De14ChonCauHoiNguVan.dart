import 'package:flutter/material.dart';
class De14ChonCauHoiNguVan extends StatefulWidget {
	const De14ChonCauHoiNguVan({super.key});
	@override
	De14ChonCauHoiNguVanState createState() => De14ChonCauHoiNguVanState();
}
class De14ChonCauHoiNguVanState extends State<De14ChonCauHoiNguVan> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/am5prvxy_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Chọn từ ngân hàng",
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
																						"Phần II · Câu 2 – Nghị luận văn học",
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(15),
																										),
																										margin: const EdgeInsets.only( left: 15, right: 10),
																										width: 22,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(15),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vm7yrtl8_expires_30_days.png",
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
																														fontSize: 15,
																														fontWeight: FontWeight.bold,
																													),
																													onChanged: (value) { 
																														setState(() { textField1 = value; });
																													},
																													decoration: InputDecoration(
																														hintText: "Tìm kiếm câu hỏi...",
																														isDense: true,
																														contentPadding: const EdgeInsets.symmetric(vertical: 12),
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(14),
																														color: Color(0xFF144497),
																													),
																													padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																													margin: const EdgeInsets.only( right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Tất cả",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
																																	fontSize: 12,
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
																															color: Color(0xFF174D94),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(14),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 7),
																													margin: const EdgeInsets.only( right: 8),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Thơ hiện đại",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																															color: Color(0xFF174D94),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(14),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 7),
																													margin: const EdgeInsets.only( right: 8),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Truyện hiện đại",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																															color: Color(0xFF174D94),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(14),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Kịch",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																								border: Border.all(
																									color: Color(0xFF144497),
																									width: 2,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(14),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										margin: const EdgeInsets.only( right: 10),
																										width: 22,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4hfwbezh_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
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
																																margin: const EdgeInsets.only( bottom: 6),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Expanded(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						borderRadius: BorderRadius.circular(12),
																																						color: Color(0xFFD6F0F0),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 4),
																																					margin: const EdgeInsets.only( right: 6),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Nghị luận văn học",
																																								style: TextStyle(
																																									color: Color(0xFF0F766E),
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
																																			child: Container(
																																				margin: const EdgeInsets.only( right: 6),
																																				height: 1,
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"#V-0037",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( bottom: 6),
																															width: double.infinity,
																															child: Text(
																																"Phân tích hình tượng nhân vật Mị trong đoạn trích “Vợ chồng A Phủ” (Tô Hoài).",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																),
																															),
																														),
																														Text(
																															"4,0 điểm · Vận dụng cao",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0xFF9AA6BD),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(11),
																											color: Color(0xFFFFFFFF),
																										),
																										margin: const EdgeInsets.only( right: 10),
																										width: 22,
																										height: 22,
																										child: SizedBox(),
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
																																margin: const EdgeInsets.only( bottom: 6),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Expanded(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						borderRadius: BorderRadius.circular(12),
																																						color: Color(0xFFD6F0F0),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 4),
																																					margin: const EdgeInsets.only( right: 6),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Nghị luận văn học",
																																								style: TextStyle(
																																									color: Color(0xFF0F766E),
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
																																			child: Container(
																																				margin: const EdgeInsets.only( right: 6),
																																				height: 1,
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"#V-0030",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( bottom: 6),
																															width: double.infinity,
																															child: Text(
																																"Phân tích tình huống truyện đặc sắc trong truyện ngắn “Vợ nhặt” (Kim Lân).",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																),
																															),
																														),
																														Text(
																															"4,0 điểm · Vận dụng cao",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0xFF9AA6BD),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(11),
																											color: Color(0xFFFFFFFF),
																										),
																										margin: const EdgeInsets.only( right: 10),
																										width: 22,
																										height: 22,
																										child: SizedBox(),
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
																																margin: const EdgeInsets.only( bottom: 6),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Expanded(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						borderRadius: BorderRadius.circular(12),
																																						color: Color(0xFFD6F0F0),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 4),
																																					margin: const EdgeInsets.only( right: 6),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Nghị luận văn học",
																																								style: TextStyle(
																																									color: Color(0xFF0F766E),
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
																																			child: Container(
																																				margin: const EdgeInsets.only( right: 6),
																																				height: 1,
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"#V-0026",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( bottom: 6),
																															width: double.infinity,
																															child: Text(
																																"Phân tích hình tượng người lính trong bài thơ “Tây Tiến” (Quang Dũng).",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																),
																															),
																														),
																														Text(
																															"4,0 điểm · Vận dụng cao",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																							margin: const EdgeInsets.only( bottom: 84),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0xFF9AA6BD),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(11),
																											color: Color(0xFFFFFFFF),
																										),
																										margin: const EdgeInsets.only( right: 10),
																										width: 22,
																										height: 22,
																										child: SizedBox(),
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
																																margin: const EdgeInsets.only( bottom: 6),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Expanded(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						borderRadius: BorderRadius.circular(12),
																																						color: Color(0xFFD6F0F0),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 4),
																																					margin: const EdgeInsets.only( right: 6),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Nghị luận văn học",
																																								style: TextStyle(
																																									color: Color(0xFF0F766E),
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
																																			child: Container(
																																				margin: const EdgeInsets.only( right: 6),
																																				height: 1,
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"#V-0022",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( bottom: 6),
																															width: double.infinity,
																															child: Text(
																																"Cảm nhận về hình tượng sông Hương trong bài kí “Ai đã đặt tên cho dòng sông?” (Hoàng Phủ Ngọc Tường).",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 13,
																																),
																															),
																														),
																														Text(
																															"4,0 điểm · Vận dụng cao",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"Đã chọn 1 câu",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Chọn 1 câu cho vị trí Câu 2",
																											style: TextStyle(
																												color: Color(0xFF6B7280),
																												fontSize: 11,
																											),
																										),
																									]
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zcup52jq_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Chọn câu này",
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