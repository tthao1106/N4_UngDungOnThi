import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi06DanhSachCauHoi.dart';
class CauHoi28KetQuaImportCauHoi extends StatefulWidget {
	const CauHoi28KetQuaImportCauHoi({super.key});
	@override
	CauHoi28KetQuaImportCauHoiState createState() => CauHoi28KetQuaImportCauHoiState();
}
class CauHoi28KetQuaImportCauHoiState extends State<CauHoi28KetQuaImportCauHoi> {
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
											padding: const EdgeInsets.only( top: 36),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			onTap: () { Navigator.maybePop(context); },
																			child: Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cj5ih2td_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		),
																		Text(
																			"Kết quả import",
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
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 11),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"48",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Hợp lệ",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFF8D7D3),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 9),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"2",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Lỗi",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFFDF7D6),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"3",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Nghi trùng",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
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
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Cần xem lại",
																			style: TextStyle(
																				color: Color(0xFF072C56),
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
																				color: Color(0xFFF8D7D3),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"Dòng 9 • Thiếu đáp án đúng",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Câu hỏi nhiều lựa chọn chưa chọn đáp án",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 11,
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
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Lỗi",
																											style: TextStyle(
																												color: Color(0xFFC0392B),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF8D7D3),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"Dòng 31 • Độ khó không hợp lệ",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Chỉ nhận: Nhận biết, Thông hiểu, Vận dụng, Vận dụng cao",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 11,
																												),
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
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Lỗi",
																											style: TextStyle(
																												color: Color(0xFFC0392B),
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
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"Dòng 12 • Giống câu #4521",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Độ tương đồng 92%",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 11,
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
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Trùng",
																											style: TextStyle(
																												color: Color(0xFF9A6B00),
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
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2),
																											child: Text(
																												"Dòng 27 • Giống câu #3318",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Độ tương đồng 87%",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 11,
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
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Trùng",
																											style: TextStyle(
																												color: Color(0xFF9A6B00),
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
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		height: 4,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi06DanhSachCauHoi()),); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.only( bottom: 12),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Import 48 câu hợp lệ",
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
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi06DanhSachCauHoi()),); },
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
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Tải danh sách cần xem lại",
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
