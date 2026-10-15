import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi10ChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi16ThemCauHoiThanhCong.dart';
class CauHoi11ThemCauHoiNhieuLuaChon extends StatefulWidget {
	const CauHoi11ThemCauHoiNhieuLuaChon({super.key});
	@override
	CauHoi11ThemCauHoiNhieuLuaChonState createState() => CauHoi11ThemCauHoiNhieuLuaChonState();
}
class CauHoi11ThemCauHoiNhieuLuaChonState extends State<CauHoi11ThemCauHoiNhieuLuaChon> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/90zdwgaf_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					),
																					Text(
																						"Thêm câu hỏi nhiều lựa chọn",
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
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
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
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFFDBE6FB),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												margin: const EdgeInsets.only( right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Nhiều lựa chọn",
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
																									Text(
																										"Phần I · chọn 1 đáp án đúng",
																										style: TextStyle(
																											color: Color(0xFF6B7280),
																											fontSize: 12,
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
																											"Nội dung câu hỏi",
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
																													color: Color(0xFF000000),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0x40D9D9D9),
																											),
																											padding: const EdgeInsets.only( top: 12, left: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 81),
																														child: Text(
																															"Nhập nội dung câu hỏi (hỗ trợ công thức)",
																															style: TextStyle(
																																color: Color(0xFF7A7A7A),
																																fontSize: 14,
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
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 4),
																														child: Text(
																															"Phương án",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Chọn vòn tròn để chọn đáp án đúng",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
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
																													color: Color(0xFF174D94),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.symmetric(vertical: 9),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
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
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: SizedBox(),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 13),
																														child: Text(
																															"A.",
																															style: TextStyle(
																																color: Color(0xFF072C56),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Nhập phương án A",
																														style: TextStyle(
																															color: Color(0xFF7A7A7A),
																															fontSize: 14,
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
																													color: Color(0xFF174D94),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.symmetric(vertical: 9),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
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
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: SizedBox(),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 13),
																														child: Text(
																															"B.",
																															style: TextStyle(
																																color: Color(0xFF072C56),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Nhập phương án B",
																														style: TextStyle(
																															color: Color(0xFF7A7A7A),
																															fontSize: 14,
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
																													color: Color(0xFF174D94),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.symmetric(vertical: 9),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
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
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: SizedBox(),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 13),
																														child: Text(
																															"C.",
																															style: TextStyle(
																																color: Color(0xFF072C56),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Nhập phương án C",
																														style: TextStyle(
																															color: Color(0xFF7A7A7A),
																															fontSize: 14,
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
																													color: Color(0xFF168763),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFD4E8D1),
																											),
																											padding: const EdgeInsets.symmetric(vertical: 9),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(11),
																														),
																														margin: const EdgeInsets.only( left: 13, right: 10),
																														width: 22,
																														height: 22,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(11),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cg6bwwfg_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 13),
																														child: Text(
																															"D.",
																															style: TextStyle(
																																color: Color(0xFF072C56),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Text(
																														"Nhập phương án D",
																														style: TextStyle(
																															color: Color(0xFF7A7A7A),
																															fontSize: 14,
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
																							margin: const EdgeInsets.only( bottom: 114),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Lời giải chi tiết (không bắt buộc)",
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
																													color: Color(0xFF000000),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0x40D9D9D9),
																											),
																											padding: const EdgeInsets.only( top: 12, left: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 51),
																														child: Text(
																															"Nhập lời giải / hướng dẫn giải",
																															style: TextStyle(
																																color: Color(0xFF7A7A7A),
																																fontSize: 14,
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
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi10ChonLoaiCauHoi()),); },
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
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi16ThemCauHoiThanhCong()),); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xD10B7024),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Lưu",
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
