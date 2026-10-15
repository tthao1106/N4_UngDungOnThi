import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi06DanhSachCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi14ChiTietCauHoiNhieuLuaChon.dart';
class CauHoi15XacNhanXoaCauHoi extends StatefulWidget {
	const CauHoi15XacNhanXoaCauHoi({super.key});
	@override
	CauHoi15XacNhanXoaCauHoiState createState() => CauHoi15XacNhanXoaCauHoiState();
}
class CauHoi15XacNhanXoaCauHoiState extends State<CauHoi15XacNhanXoaCauHoi> {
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
															color: Color(0x80000000),
															padding: const EdgeInsets.only( top: 300, bottom: 300, left: 40, right: 40),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(20),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 24),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(28),
																						),
																						margin: const EdgeInsets.only( bottom: 12),
																						width: 56,
																						height: 56,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(28),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/22t6jain_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12),
																						child: Text(
																							"Xóa câu hỏi?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 20,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 26, right: 26),
																						width: double.infinity,
																						child: Text(
																							"Câu hỏi #Q-0152 sẽ bị xóa vĩnh viễn và không thể khôi phục.",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
																								fontSize: 14,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.symmetric(horizontal: 24),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi14ChiTietCauHoiNhieuLuaChon()),); },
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
																													margin: const EdgeInsets.only( right: 12),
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi06DanhSachCauHoi()),); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFD92D20),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 12),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Xóa",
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
