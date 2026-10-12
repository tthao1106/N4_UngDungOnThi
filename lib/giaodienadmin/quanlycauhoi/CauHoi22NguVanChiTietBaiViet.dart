import 'package:flutter/material.dart';
class CauHoi22NguVanChiTietBaiViet extends StatefulWidget {
	const CauHoi22NguVanChiTietBaiViet({super.key});
	@override
	CauHoi22NguVanChiTietBaiVietState createState() => CauHoi22NguVanChiTietBaiVietState();
}
class CauHoi22NguVanChiTietBaiVietState extends State<CauHoi22NguVanChiTietBaiViet> {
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
																					Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uim3eyon_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Chi tiết câu hỏi",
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
																						"Ngữ văn › Thơ hiện đại › Vận dụng",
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
																			padding: const EdgeInsets.only( top: 18, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 17, bottom: 17, right: 17),
																							margin: const EdgeInsets.only( bottom: 10, left: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 17),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFD6F0F0),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Viết",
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
																										margin: const EdgeInsets.only( bottom: 10, left: 17),
																										width: double.infinity,
																										child: Text(
																											"Phân tích hình tượng nhân vật Mị trong đoạn trích “Vợ chồng A Phủ” (Tô Hoài).",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 10, left: 17),
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFFD6F0F0),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 8),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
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
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFFEEF1F7),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 8),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"≈600 chữ",
																																				style: TextStyle(
																																					color: Color(0xFF374151),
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
																																				"4,0 điểm",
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
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 17),
																										child: Text(
																											"Barem chấm",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 13,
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
																											padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																											margin: const EdgeInsets.only( bottom: 10, left: 17),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Hình thức, bố cục bài văn",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"0,5đ",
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																											margin: const EdgeInsets.only( bottom: 10, left: 17),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Mở bài – giới thiệu vấn đề",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"0,5đ",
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																											margin: const EdgeInsets.only( bottom: 10, left: 17),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Thân bài – phân tích, dẫn chứng",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"2,5đ",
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																											margin: const EdgeInsets.only( bottom: 10, left: 17),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Kết bài, liên hệ",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"0,25đ",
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 9, bottom: 9, left: 13, right: 13),
																											margin: const EdgeInsets.only( left: 17),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Chính tả, diễn đạt",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"0,25đ",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFE6D98A),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFDF7D6),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 15),
																							margin: const EdgeInsets.only( bottom: 10, left: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6, left: 15),
																										child: Text(
																											"Gợi ý đáp án",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( left: 15),
																										width: double.infinity,
																										child: Text(
																											"Nêu được: hoàn cảnh sống tủi cực của Mị; sức sống tiềm tàng và khát vọng tự do; hành động cắt dây trói cứu A Phủ rồi cùng trốn đi.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 125, left: 20),
																						child: Text(
																							"Cập nhật 26/09/2026",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
																								fontSize: 12,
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
																											color: Color(0xFFD92D20),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFDECEA),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/76dk0t4v_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Xóa",
																												style: TextStyle(
																													color: Color(0xFFB42318),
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
																										color: Color(0xFF144497),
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0zdw1nuc_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Sửa",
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