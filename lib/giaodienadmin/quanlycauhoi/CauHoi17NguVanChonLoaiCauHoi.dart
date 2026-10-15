import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi19NguVanThemCauHoiDocHieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi20NguVanThemCauHoiViet.dart';
class CauHoi17NguVanChonLoaiCauHoi extends StatefulWidget {
	const CauHoi17NguVanChonLoaiCauHoi({super.key});
	@override
	CauHoi17NguVanChonLoaiCauHoiState createState() => CauHoi17NguVanChonLoaiCauHoiState();
}
class CauHoi17NguVanChonLoaiCauHoiState extends State<CauHoi17NguVanChonLoaiCauHoi> {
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
																						onTap: () { Navigator.maybePop(context); },
																						child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/biabx924_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					),
																					Text(
																						"Thêm câu hỏi",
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
																						"Ngữ văn > Thơ hiện đại > Vận dụng",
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
																					Container(
																						margin: const EdgeInsets.only( bottom: 14, left: 20),
																						child: Text(
																							"Chọn loại câu hỏi muốn thêm",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFF6E4F6),
																							),
																							padding: const EdgeInsets.all(18),
																							margin: const EdgeInsets.only( bottom: 14, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi19NguVanThemCauHoiDocHieu()),); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(23),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 14, bottom: 14, left: 11, right: 11),
																													margin: const EdgeInsets.only( right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"ĐH",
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
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 4),
																															child: Text(
																																"Đọc hiểu",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 20,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: 193,
																															child: Text(
																																"Ngữ liệu + các câu hỏi nhỏ theo mức nhận biết, thông hiểu, vận dụng (4,0 điểm)",
																																style: TextStyle(
																																	color: Color(0xFF144497),
																																	fontSize: 13,
																																),
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(15),
																										),
																										width: 24,
																										height: 24,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(15),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/78fd4xh7_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
																								color: Color(0xFFD6F0F0),
																							),
																							padding: const EdgeInsets.all(18),
																							margin: const EdgeInsets.only( bottom: 14, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi20NguVanThemCauHoiViet()),); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(23),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 14, bottom: 14, left: 17, right: 17),
																													margin: const EdgeInsets.only( right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"V",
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
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 4),
																															child: Text(
																																"Viết",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 20,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: 190,
																															child: Text(
																																"Nghị luận xã hội (≈200 chữ, 2,0 điểm) hoặc nghị luận văn học (≈600 chữ, 4,0 điểm)",
																																style: TextStyle(
																																	color: Color(0xFF144497),
																																	fontSize: 13,
																																),
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(15),
																										),
																										width: 24,
																										height: 24,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(15),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/c79drpjb_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							margin: const EdgeInsets.only( bottom: 381, left: 20),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF6B7280),
																									fontSize: 12,
																								),
																								onChanged: (value) { 
																									setState(() { textField1 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Môn Ngữ văn không có câu hỏi trắc nghiệm. Đề gồm 2 phần: Đọc hiểu và Viết.",
																									isDense: true,
																									contentPadding: const EdgeInsets.all(13),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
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
