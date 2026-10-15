import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi15XacNhanXoaCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlycauhoi/CauHoi31SuaCauHoiTraLoiNgan.dart';
class CauHoi24ChiTietCauHoiTraLoiNgan extends StatefulWidget {
	const CauHoi24ChiTietCauHoiTraLoiNgan({super.key});
	@override
	CauHoi24ChiTietCauHoiTraLoiNganState createState() => CauHoi24ChiTietCauHoiTraLoiNganState();
}
class CauHoi24ChiTietCauHoiTraLoiNganState extends State<CauHoi24ChiTietCauHoiTraLoiNgan> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0igkcrf2_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					),
																					Text(
																						"Chi tiết câu hỏi",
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
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 17, bottom: 17, right: 17),
																							margin: const EdgeInsets.only( bottom: 12, left: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 17),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFFDE8CF),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Trả lời ngắn",
																																			style: TextStyle(
																																				color: Color(0xFFB45309),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Expanded(
																														child: Container(
																															height: 1,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Text(
																														"#Q-0131",
																														style: TextStyle(
																															color: Color(0xFF6B7280),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 17),
																										width: double.infinity,
																										child: Text(
																											"Tìm giá trị lớn nhất của hàm số y = −x² + 4x + 1 trên đoạn [0; 3].",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 17),
																										child: Text(
																											"Đáp án đúng",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 13,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( left: 17),
																												child: Row(
																													children: [
																														InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			border: Border.all(
																																				color: Color(0xFF168763),
																																				width: 1,
																																			),
																																			borderRadius: BorderRadius.circular(10),
																																			color: Color(0xFFD4E8D1),
																																		),
																																		padding: const EdgeInsets.only( top: 12, bottom: 12, left: 19, right: 19),
																																		margin: const EdgeInsets.only( right: 10),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"5",
																																					style: TextStyle(
																																						color: Color(0xFF168763),
																																						fontSize: 24,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																														),
																														Container(
																															decoration: BoxDecoration(
																																border: Border.all(
																																	color: Color(0xFFCBD5E1),
																																	width: 1,
																																),
																																borderRadius: BorderRadius.circular(10),
																																color: Color(0xFFFFFFFF),
																															),
																															margin: const EdgeInsets.only( right: 10),
																															width: 54,
																															height: 54,
																															child: SizedBox(),
																														),
																														Container(
																															decoration: BoxDecoration(
																																border: Border.all(
																																	color: Color(0xFFCBD5E1),
																																	width: 1,
																																),
																																borderRadius: BorderRadius.circular(10),
																																color: Color(0xFFFFFFFF),
																															),
																															margin: const EdgeInsets.only( right: 10),
																															width: 54,
																															height: 54,
																															child: SizedBox(),
																														),
																														Container(
																															decoration: BoxDecoration(
																																border: Border.all(
																																	color: Color(0xFFCBD5E1),
																																	width: 1,
																																),
																																borderRadius: BorderRadius.circular(10),
																																color: Color(0xFFFFFFFF),
																															),
																															width: 54,
																															height: 54,
																															child: SizedBox(),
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
																									color: Color(0xFFE6D98A),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFDF7D6),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 15),
																							margin: const EdgeInsets.only( bottom: 12, left: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 6, left: 15),
																										child: Text(
																											"Lời giải",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( left: 15),
																										width: double.infinity,
																										child: Text(
																											"y' = −2x + 4 = 0 ⇔ x = 2 ∈ [0; 3]. y(0) = 1, y(2) = 5, y(3) = 4. Vậy giá trị lớn nhất bằng 5.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 318, left: 20),
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 10),
																											child: Text(
																												"Cập nhật 20/09/2026 · Độ khó:",
																												style: TextStyle(
																													color: Color(0xFF6B7280),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFFDE8CF),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Vận dụng",
																																style: TextStyle(
																																	color: Color(0xFFB45309),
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
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi15XacNhanXoaCauHoi()),); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFFD92D20),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFDECEA),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1t4zolvx_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Xóa",
																												style: TextStyle(
																													color: Color(0xFFB42318),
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
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CauHoi31SuaCauHoiTraLoiNgan()),); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFF144497),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3lpysplf_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Sửa",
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
