import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De04TaoDeBuoc1ThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De19XemDeToan%20.dart';
class De16TaoDeThanhCong extends StatefulWidget {
	const De16TaoDeThanhCong({super.key});
	@override
	De16TaoDeThanhCongState createState() => De16TaoDeThanhCongState();
}
class De16TaoDeThanhCongState extends State<De16TaoDeThanhCong> {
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
															padding: const EdgeInsets.only( top: 141),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(65),
																		),
																		width: 130,
																		height: 130,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(65),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fb9wr6kv_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 24),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 12),
																						child: Text(
																							"Tạo đề thành công",
																							style: TextStyle(
																								color: Color(0xFF086923),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 31, right: 31),
																						width: double.infinity,
																						child: Text(
																							"Đề thi thử THPT 2026 – Toán (Đề 01) đã được xuất bản với 4 mã đề (101 – 104)",
																							style: TextStyle(
																								color: Color(0xFF4D8F5E),
																								fontSize: 15,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 4),
																								child: Row(
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFF8D7D3),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													margin: const EdgeInsets.only( right: 8),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Toán",
																																style: TextStyle(
																																	color: Color(0xFFB42318),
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
																														color: Color(0xFF144497),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Đề thi",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 44),
																			margin: const EdgeInsets.only( bottom: 236),
																			width: double.infinity,
																			child: Column(
																				children: [
																					InkWell(
																						onTap: () { 
                                              Navigator.push(context, MaterialPageRoute(builder: (context) => const De19XemDeToan()));
                                             },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0x82139037),
																									),
																									padding: const EdgeInsets.only( top: 12, bottom: 12, left: 96, right: 96),
																									margin: const EdgeInsets.only( bottom: 12),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Xem đề",
																												style: TextStyle(
																													color: Color(0xFF000000),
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
																					InkWell(
																						onTap: () { 
                                              Navigator.push(context, MaterialPageRoute(builder: (context) => const De01DanhSachDeThi()));
                                            },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF159D31),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 13, bottom: 13, left: 52, right: 52),
																									margin: const EdgeInsets.only( bottom: 12),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Quay lại danh sách",
																												style: TextStyle(
																													color: Color(0xFF000000),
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
																					InkWell(
																						onTap: () { 
                                              Navigator.push(context, MaterialPageRoute(builder: (context) => const De04TaoDeBuoc1ThongTin()));
                                             },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF159D31),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 13, bottom: 13, left: 78, right: 78),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Tạo đề khác",
																												style: TextStyle(
																													color: Color(0xFF000000),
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