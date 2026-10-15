import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi11ThemCauHoiNhieuLuaChon.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi12ThemCauHoiDungSai.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi13ThemCauHoiTraLoiNgan.dart';
class CauHoi10ChonLoaiCauHoi extends StatefulWidget {
	const CauHoi10ChonLoaiCauHoi({super.key});
	@override
	CauHoi10ChonLoaiCauHoiState createState() => CauHoi10ChonLoaiCauHoiState();
}
class CauHoi10ChonLoaiCauHoiState extends State<CauHoi10ChonLoaiCauHoi> {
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qgwio7i6_expires_30_days.png",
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
																						"Toán › Hàm số và đồ thị › Vận dụng",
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
																								color: Color(0xFFD6E4F7),
																							),
																							padding: const EdgeInsets.all(18),
																							margin: const EdgeInsets.only( bottom: 14, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi11ThemCauHoiNhieuLuaChon()),); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(23),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 13, bottom: 13, left: 20, right: 20),
																													margin: const EdgeInsets.only( right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"I",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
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
																																"Nhiều lựa chọn",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 20,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: double.infinity,
																															child: Text(
																																"Phần I · 4 phương án A, B, C, D – chọn 1 đáp án đúng",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7l0mv092_expires_30_days.png",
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
																								color: Color(0xFFD4E8D1),
																							),
																							padding: const EdgeInsets.all(18),
																							margin: const EdgeInsets.only( bottom: 14, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi12ThemCauHoiDungSai()),); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(23),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 13, bottom: 13, left: 18, right: 18),
																													margin: const EdgeInsets.only( right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"II",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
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
																																"Đúng sai",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 20,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: double.infinity,
																															child: Text(
																																"Phần II · 1 đề dẫn, 4 ý a), b), c), d) – chọn Đúng/Sai cho từng ý",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wv94ij83_expires_30_days.png",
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
																								color: Color(0xFFFDE8CF),
																							),
																							padding: const EdgeInsets.all(18),
																							margin: const EdgeInsets.only( bottom: 14, left: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi13ThemCauHoiTraLoiNgan()),); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(23),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 13, bottom: 13, left: 16, right: 16),
																													margin: const EdgeInsets.only( right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"III",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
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
																																"Trả lời ngắn",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 20,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: double.infinity,
																															child: Text(
																																"Phần III · Đáp án là số, tối đa 4 ký tự",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4u4o6wjx_expires_30_days.png",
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
																								border: Border.all(
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 303, left: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										width: double.infinity,
																										child: Text(
																											"Cấu trúc đề thi THPT quốc gia: Phần I – Nhiều lựa chọn · Phần II – Đúng sai · Phần III – Trả lời ngắn.",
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
