import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi02DanhSachChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi03ThemChuyenDe.dart';
class CauHoi04ThemChuyenDeThanhCong extends StatefulWidget {
	const CauHoi04ThemChuyenDeThanhCong({super.key});
	@override
	CauHoi04ThemChuyenDeThanhCongState createState() => CauHoi04ThemChuyenDeThanhCongState();
}
class CauHoi04ThemChuyenDeThanhCongState extends State<CauHoi04ThemChuyenDeThanhCong> {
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
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															padding: const EdgeInsets.only( top: 141),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 4),
																		width: 130,
																		height: 130,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/t48rt5hs_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 13),
																		child: Text(
																			"Thêm chuyên đề thành công",
																			style: TextStyle(
																				color: Color(0xFF076823),
																				fontSize: 22,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 76),
																		child: Text(
																			"Chuyên đề đã được thêm vào môn Toán",
																			style: TextStyle(
																				color: Color(0xFF1F9436),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi02DanhSachChuyenDe()),); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0x82139036),
																					),
																					padding: const EdgeInsets.only( top: 13, bottom: 13, left: 52, right: 52),
																					margin: const EdgeInsets.only( bottom: 29),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Quay lại danh sách",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
																								),
																							),
																						]
																					),
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi03ThemChuyenDe()),); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0xD9159C30),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.only( top: 13, bottom: 13, left: 40, right: 40),
																					margin: const EdgeInsets.only( bottom: 48),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Thêm chuyên đề khác",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 16,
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
