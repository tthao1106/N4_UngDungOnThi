import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi18NguVanDanhSachCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi21NguVanChiTietDocHieu.dart';
class CauHoiXoaCauHoi extends StatefulWidget {
	const CauHoiXoaCauHoi({super.key});
	@override
	CauHoiXoaCauHoiState createState() => CauHoiXoaCauHoiState();
}
class CauHoiXoaCauHoiState extends State<CauHoiXoaCauHoi> {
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
															color: Color(0x57000000),
															padding: const EdgeInsets.only( top: 302, bottom: 302, left: 30, right: 30),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 21),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 12),
																						child: Text(
																							"Xóa câu hỏi?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 17,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 29, right: 29),
																						width: double.infinity,
																						child: Text(
																							"Câu hỏi #V-0044 và 4 câu hỏi nhỏ sẽ bị xóa. Các đề đã dùng câu hỏi này vẫn giữ nguyên bản sao.",
																							style: TextStyle(
																								color: Color(0xFF4A5B6B),
																								fontSize: 13,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					InkWell(
																						onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi18NguVanDanhSachCauHoi()),); },
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFC0392B),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Xóa câu hỏi",
																											style: TextStyle(
																												color: Color(0xFFFFFFFF),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					InkWell(
																						onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi21NguVanChiTietDocHieu()),); },
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFF000000),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								margin: const EdgeInsets.symmetric(horizontal: 20),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Hủy",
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
