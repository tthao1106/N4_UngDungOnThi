import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131413.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131415.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131422.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131429.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131430.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131432.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone13149.dart';
class TaiKhoanIPhone131431 extends StatefulWidget {
	const TaiKhoanIPhone131431({super.key});
	@override
	TaiKhoanIPhone131431State createState() => TaiKhoanIPhone131431State();
}
class TaiKhoanIPhone131431State extends State<TaiKhoanIPhone131431> {
	String textField1 = '';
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
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3o3nfeix_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Quản lý tài khoản",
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
															margin: const EdgeInsets.only( bottom: 6, left: 25, right: 13),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 8),
																				child: Row(
																					children: [
																						InkWell(
																							onTap: () { 
                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone13149()));
                                               },
																							child: IntrinsicWidth(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0xFF000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(18),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 6, bottom: 6, left: 14, right: 14),
																										margin: const EdgeInsets.only( right: 8),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Tất cả",
																													style: TextStyle(
																														color: Color(0xFF072C56),
																														fontSize: 13,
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
                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone131429()));
                                               },
																							child: IntrinsicWidth(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0xFF000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(18),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 6, bottom: 6, left: 12, right: 12),
																										margin: const EdgeInsets.only( right: 8),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Giáo viên",
																													style: TextStyle(
																														color: Color(0xFF072C56),
																														fontSize: 13,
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
                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone131430()));
                                               },
																							child: IntrinsicWidth(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0xFF000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(18),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 6, bottom: 6, left: 14, right: 14),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Học sinh",
																													style: TextStyle(
																														color: Color(0xFF072C56),
																														fontSize: 13,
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
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () { 
                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone131432()));
                                               },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																									margin: const EdgeInsets.only( right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Thí sinh tự do",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 13,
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
                                                Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone131431()));
                                               },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFF0D99FF),
																									),
																									padding: const EdgeInsets.only( top: 6, bottom: 6, left: 8, right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Quản trị viên",
																												style: TextStyle(
																													color: Color(0xFFFFFFFF),
																													fontSize: 13,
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
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x80000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFFFFFF),
															),
															margin: const EdgeInsets.only( bottom: 12, left: 24, right: 6),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 14, right: 18),
																		width: 20,
																		height: 20,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/my356d3j_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				alignment: Alignment.center,
																				margin: const EdgeInsets.only( right: 4),
																				width: double.infinity,
																				child: TextField(
																					style: TextStyle(
																						color: Color(0xFF000000),
																						fontSize: 13,
																						fontWeight: FontWeight.bold,
																					),
																					onChanged: (value) { 
																						setState(() { textField1 = value; });
																					},
																					decoration: InputDecoration(
																						hintText: "Tìm kiếm theo tên, trường, chức vụ,...",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 7),
																						border: InputBorder.none,
																						focusedBorder: InputBorder.none,
																						filled: false,
																					),
																				),
																			),
																		),
																	),
																]
															),
														),
													),
													InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone131422()));
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0x66000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(0xFFF8EDED),
                              ),
                              // Giữ nguyên padding, margin và toàn bộ Row hiện tại
                              child: Row(
                                children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/k78vepgx_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Column(
																						children: [
																							Container(
																								width: 82,
																								child: Text(
																									"Phạm Hoàng D ",
																									style: TextStyle(
																										color: Color(0xFF000000),
																										fontSize: 14,
																									),
																								),
																							),
																						]
																					),
																					Positioned(
																						bottom: 0,
																						left: 0,
																						width: 70,
																						height: 12,
																						child: Container(
																							transform: Matrix4.translationValues(0, 3, 0),
																							child: Text(
																								"Quản trị viên ",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 12,
																								),
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( left: 57),
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wvivd7jw_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 14, right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"QTV",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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
													InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiKhoanIPhone131422()));
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0x66000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(0xFFF8EDED),
                              ),
                              // Giữ nguyên padding, margin và toàn bộ Row hiện tại
                              child: Row(
                                children: [
																	Container(
																		margin: const EdgeInsets.only( right: 14),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vxsmg1jw_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Nguyễn Văn J",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						child: Text(
																							"Quản trị viên ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 12,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0xFF97A9EA),
																					),
																					padding: const EdgeInsets.only( top: 4, bottom: 4, left: 14, right: 14),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"QTV",
																								style: TextStyle(
																									color: Color(0xFF011D56),
																									fontSize: 14,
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
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4ds3cfm0_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => TaiKhoanIPhone131415()));
                            },
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.end,
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 11),
																		width: 70,
																		height: 70,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7bp8tym5_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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