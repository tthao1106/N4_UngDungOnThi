import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi02DanhSachChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi25SuaChuyenDe.dart';
class CauHoi26XacNhanXoaChuyenDe extends StatefulWidget {
	const CauHoi26XacNhanXoaChuyenDe({super.key});
	@override
	CauHoi26XacNhanXoaChuyenDeState createState() => CauHoi26XacNhanXoaChuyenDeState();
}
class CauHoi26XacNhanXoaChuyenDeState extends State<CauHoi26XacNhanXoaChuyenDe> {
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
															color: Color(0x70000000),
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
																							"Xóa chuyên đề?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 17,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 26, right: 26),
																						width: double.infinity,
																						child: Text(
																							"Chuyên đề “Hàm số và đồ thị” có 124 câu hỏi. Hãy chuyển các câu hỏi sang chuyên đề khác trước khi xóa.",
																							style: TextStyle(
																								color: Color(0xFF4A5B6B),
																								fontSize: 13,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					InkWell(
																						onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi02DanhSachChuyenDe()),); },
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
																											"Chuyển câu hỏi rồi xóa",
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
																						onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi25SuaChuyenDe()),); },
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
