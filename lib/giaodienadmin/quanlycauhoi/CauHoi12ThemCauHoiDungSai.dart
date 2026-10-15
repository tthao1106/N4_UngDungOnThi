import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi10ChonLoaiCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi16ThemCauHoiThanhCong.dart';
class CauHoi12ThemCauHoiDungSai extends StatefulWidget {
	const CauHoi12ThemCauHoiDungSai({super.key});
	@override
	CauHoi12ThemCauHoiDungSaiState createState() => CauHoi12ThemCauHoiDungSaiState();
}
class CauHoi12ThemCauHoiDungSaiState extends State<CauHoi12ThemCauHoiDungSai> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/x73s9o9g_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					),
																					Text(
																						"Thêm câu hỏi đúng/sai",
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
																													color: Color(0xFFD4E8D1),
																												),
																												padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																												margin: const EdgeInsets.only( right: 10),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Đúng sai",
																															style: TextStyle(
																																color: Color(0xFF168763),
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
																										"Phần II · mỗi ý chọn Đúng hoặc Sai",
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
																											"Đề dẫn",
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
																											padding: const EdgeInsets.only( top: 12, left: 15, right: 32),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 67),
																														width: double.infinity,
																														child: Text(
																															"Nhập đề dẫn chung cho 4 ý (hỗ trợ công thức)",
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
																															"Các ý a), b), c), d)",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Container(
																														width: double.infinity,
																														child: Text(
																															"Chọn Đúng/Sai cho từng ý. Thang điểm: 1 ý đúng 0,1 · 2 ý 0,25 · 3 ý 0,5 · 4 ý 1,0",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									_buildStatementEntry('a)', 'Nhập nội dung ý a', 11),
																									_buildStatementEntry('b)', 'Nhập nội dung ý b', 12),
																									_buildStatementEntry('c)', 'Nhập nội dung ý c', 11),
																									_buildStatementEntry('d)', 'Nhập nội dung ý d', 12),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 113),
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
																														margin: const EdgeInsets.only( bottom: 41),
																														child: Text(
																															"Nhập lời giải cho từng ý",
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
	Widget _buildStatementEntry(String label, String hint, double labelSpacing) {
		return IntrinsicHeight(
			child: Container(
				decoration: BoxDecoration(
					border: Border.all(color: const Color(0xFF174D94), width: 1),
					borderRadius: BorderRadius.circular(10),
					color: const Color(0xFFFFFFFF),
				),
				padding: const EdgeInsets.only(top: 8, bottom: 8, left: 13, right: 13),
				margin: const EdgeInsets.only(bottom: 8),
				width: double.infinity,
				child: Row(
					children: [
						Container(
							margin: EdgeInsets.only(right: labelSpacing),
							child: Text(label, style: const TextStyle(color: Color(0xFF072C56), fontSize: 14, fontWeight: FontWeight.bold)),
						),
						Text(hint, style: const TextStyle(color: Color(0xFF7A7A7A), fontSize: 13)),
						const Expanded(child: SizedBox(width: double.infinity)),
						IntrinsicWidth(
							child: IntrinsicHeight(
								child: Row(
									children: [
										_buildChoiceButton('Đúng', selected: true),
										_buildChoiceButton('Sai', selected: false),
									],
								),
							),
						),
					],
				),
			),
		);
	}

	Widget _buildChoiceButton(String label, {required bool selected}) {
		final color = selected ? const Color(0xFF14AE5C) : const Color(0xFFCBD5E1);
		return InkWell(
			onTap: () { print('Pressed'); },
			child: IntrinsicWidth(
				child: IntrinsicHeight(
					child: Container(
						decoration: BoxDecoration(
							border: Border.all(color: color, width: 1),
							borderRadius: BorderRadius.circular(12),
							color: selected ? const Color(0xFF14AE5C) : const Color(0xFFFFFFFF),
						),
						padding: const EdgeInsets.only(top: 6, bottom: 6, left: 11, right: 11),
						margin: selected ? const EdgeInsets.only(right: 4) : EdgeInsets.zero,
						child: Text(label, style: TextStyle(color: selected ? const Color(0xFFFFFFFF) : const Color(0xFF6B7280), fontSize: 12, fontWeight: FontWeight.bold)),
					),
				),
			),
		);
	}

}
