import 'package:flutter/material.dart';
class CauHoi18NguVanDanhSachCauHoi extends StatefulWidget {
	const CauHoi18NguVanDanhSachCauHoi({super.key});
	@override
	CauHoi18NguVanDanhSachCauHoiState createState() => CauHoi18NguVanDanhSachCauHoiState();
}
class CauHoi18NguVanDanhSachCauHoiState extends State<CauHoi18NguVanDanhSachCauHoi> {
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
																					Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sds2z5xa_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Danh sách câu hỏi",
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
																			padding: const EdgeInsets.symmetric(vertical: 15),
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
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mikbo804_expires_30_days.png",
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
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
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
																													margin: const EdgeInsets.only( right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Đọc hiểu",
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
																																"Viết",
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
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFF6E4F6),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 13, right: 13),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFF6E4F6),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Đọc hiểu",
																																			style: TextStyle(
																																				color: Color(0xFF86198F),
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
																														"#V-0044",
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
																										margin: const EdgeInsets.only( bottom: 8, left: 13, right: 43),
																										width: double.infinity,
																										child: Text(
																											"Đọc ngữ liệu trích từ bài thơ “Đất nước” (Nguyễn Khoa Điềm) và thực hiện các yêu cầu bên dưới.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.symmetric(horizontal: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 3),
																															child: Text(
																																"Ngữ liệu · 4 câu hỏi nhỏ · 4,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 11,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: 33,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"Cập nhật 03/10/2026",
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
																								color: Color(0xFFD6F0F0),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 13, right: 13),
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
																														"#V-0041",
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
																										margin: const EdgeInsets.only( bottom: 8, left: 13, right: 30),
																										width: double.infinity,
																										child: Text(
																											"Viết đoạn văn (khoảng 200 chữ) nêu suy nghĩ về ý nghĩa của sự tử tế trong cuộc sống.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.symmetric(horizontal: 13),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															margin: const EdgeInsets.only( right: 3),
																															width: double.infinity,
																															child: Text(
																																"Nghị luận xã hội · 2,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 11,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																													),
																													Container(
																														width: 71,
																														height: 1,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: Text(
																																"Cập nhật 30/09/2026",
																																style: TextStyle(
																																	color: Color(0xFF6B7280),
																																	fontSize: 11,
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
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFDFF0DC),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 13, right: 13),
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
																										margin: const EdgeInsets.only( bottom: 8, left: 13, right: 36),
																										width: double.infinity,
																										child: Text(
																											"Phân tích hình tượng nhân vật Mị trong đoạn trích “Vợ chồng A Phủ” (Tô Hoài).",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.symmetric(horizontal: 13),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															margin: const EdgeInsets.only( right: 2),
																															width: double.infinity,
																															child: Text(
																																"Nghị luận văn học · 4,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 11,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																													),
																													Container(
																														width: 61,
																														height: 1,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: Text(
																																"Cập nhật 26/09/2026",
																																style: TextStyle(
																																	color: Color(0xFF6B7280),
																																	fontSize: 11,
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
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFDF7D6),
																							),
																							padding: const EdgeInsets.only( top: 13, bottom: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 76, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 13),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFF6E4F6),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Đọc hiểu",
																																			style: TextStyle(
																																				color: Color(0xFF86198F),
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
																														"#V-0033",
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
																										margin: const EdgeInsets.only( bottom: 8, left: 13),
																										width: 287,
																										child: Text(
																											"Đọc đoạn trích “Người lái đò Sông Đà” (Nguyễn Tuân) và thực hiện các yêu cầu.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 3),
																															child: Text(
																																"Ngữ liệu · 4 câu hỏi nhỏ · 4,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 11,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: 33,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"Cập nhật 21/09/2026",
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
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(35),
																										),
																										margin: const EdgeInsets.only( right: 15),
																										width: 70,
																										height: 70,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(35),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lga95vuz_expires_30_days.png",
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