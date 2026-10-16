import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/GhiChu.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/TaiLieu1.dart';

class TaiLieu extends StatefulWidget {
	const TaiLieu({super.key});
	@override
	TaiLieuState createState() => TaiLieuState();
}
class TaiLieuState extends State<TaiLieu> {
	void _open(Widget screen) {
		Navigator.push(
			context,
			MaterialPageRoute(builder: (context) => screen),
		);
	}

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
										color: Color(0xFFFFFFFF),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																gradient: LinearGradient(
																	begin: Alignment(-1, -1),
																	end: Alignment(-1, 1),
																	colors: [
																		Color(0xFFFFFFFF),
																		Color(0xB0F3EBEB),
																	],
																),
															),
															padding: const EdgeInsets.only( top: 46),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 18, left: 11, right: 23),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xoa0c0m2_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Tài liệu",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 20,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/svjovtbc_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x805B6472),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			margin: const EdgeInsets.only( bottom: 21, left: 27, right: 27),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 12, right: 13),
																						width: 18,
																						height: 18,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tv47qq2b_expires_30_days.png",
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
																										color: Color(0xFF9B9B9B),
																										fontSize: 13,
																										fontWeight: FontWeight.bold,
																									),
																									onChanged: (value) { 
																										setState(() { textField1 = value; });
																									},
																									decoration: InputDecoration(
																										hintText: "Tìm tài liệu, ghi chú...",
																										isDense: true,
																										contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 22, left: 10, right: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () => _open(const GhiChu()),
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(11),
																										color: Color(0xFFFFDEDE),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 6),
																									margin: const EdgeInsets.only( right: 9),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
                                                      Expanded(
                                                      child: Container(
																												margin: const EdgeInsets.only( right: 2),
																												width: 24,
																												height: 24,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/uiao76pv_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
                                                      ),
																											Container(
																												margin: const EdgeInsets.only( right: 14),
																												child: Text(
																													"Ghi chú nhanh",
																													style: TextStyle(
																														color: Color(0xFFEA2C7E),
																														fontSize: 13,
                                                            fontWeight: FontWeight.bold,
																													),
																															
																											),
																											),
																											Container(
																												width: 19,
																												height: 19,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ogsv5i8q_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					Expanded(
																						child: InkWell(
																							onTap: () => _open(const TaiLieu1()),
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(11),
																										color: Color(0xFFD8EEFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 6),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 20),
																												width: 24,
																												height: 24,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pgjjop0d_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																											Container(
																												margin: const EdgeInsets.only( right: 21),
																												child: Text(
																													"Tải tài liệu",
																													style: TextStyle(
																														color: Color(0xFF118EED),
																														fontSize: 13,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																											Container(
																												width: 19,
																												height: 19,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/86a7gb3t_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 17, left: 27, right: 27),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Text(
																						"Thư mục",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 18,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 5),
																						child: Text(
																							"Xem tất cả",
																							style: TextStyle(
																								color: Color(0xFF0079EA),
																								fontSize: 12,
																							),
																						),
																					),
																					Container(
																						width: 19,
																						height: 19,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zvesxoio_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 11, left: 32, right: 32),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xABDCF5FF),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 9),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 7, left: 13),
																											width: 30,
																											height: 29,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3x1q2v7h_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 5, left: 12),
																											child: Text(
																												"Toán học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"12 tài liệu",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 10,
																												),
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
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0x82FFDEDE),
																								),
																								padding: const EdgeInsets.only( top: 9, bottom: 9, left: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 7),
																											width: 30,
																											height: 29,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/iphayexz_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 5),
																											child: Text(
																												"Vật lý",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"8 tài liệu",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 10,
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
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0x8CFFE4C5),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 9),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 7, left: 13),
																											width: 30,
																											height: 29,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h0pq5xe0_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 5, left: 12),
																											child: Text(
																												"Hóa học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"10 tài liệu",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 10,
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
																			margin: const EdgeInsets.only( bottom: 24, left: 32, right: 32),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0x8CF4DCFF),
																								),
																								padding: const EdgeInsets.only( top: 9, bottom: 9, left: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											width: 30,
																											height: 29,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/lf7nxoyd_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 5),
																											child: Text(
																												"Tin học",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"15 tài liệu",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 10,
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
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0x9EDCFFDC),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 9),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 13),
																											width: 30,
																											height: 29,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0vdte7qj_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 5, left: 12),
																											child: Text(
																												"Ngoại ngữ",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"7 tài liệu",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 10,
																												),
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
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xC4E3E3E3),
																								),
																								padding: const EdgeInsets.only( top: 9, bottom: 9, left: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 7),
																											width: 30,
																											height: 29,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/mkfa2eu8_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 7),
																											child: Text(
																												"Khác",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"5 tài liệu",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 10,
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
																			margin: const EdgeInsets.only( bottom: 24, left: 27, right: 27),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Text(
																						"Ghi chú của tôi",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 18,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 5),
																						child: Text(
																							"Xem tất cả",
																							style: TextStyle(
																								color: Color(0xFF0079EA),
																								fontSize: 12,
																							),
																						),
																					),
																					Container(
																						width: 19,
																						height: 19,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/vev7f14k_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFE6EF),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 11, right: 11),
																			margin: const EdgeInsets.only( bottom: 10, left: 31, right: 31),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () => _open(const TaiLieu1()),
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(8),
																										color: Color(0xDEFFCDDD),
																									),
																									padding: const EdgeInsets.all(2),
																									margin: const EdgeInsets.only( right: 14),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												width: 44,
																												height: 44,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3klnytu5_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
                                                  
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Công thức quan trọng",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 17),
																										child: Text(
																											"Ngữ văn • 22/10//2026",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 13,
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
																					Container(
																						margin: const EdgeInsets.only( right: 1),
																						width: 10,
																						height: 18,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/p0tjrmo8_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						width: 10,
																						height: 10,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/qh2pstdu_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 11, right: 11),
																			margin: const EdgeInsets.only( bottom: 10, left: 31, right: 31),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () => _open(const TaiLieu1()),
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(8),
																										color: Color(0xB0FFE2B9),
																									),
																									padding: const EdgeInsets.all(2),
																									margin: const EdgeInsets.only( right: 14),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												width: 44,
																												height: 44,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/d7r4u1mo_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 30),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											child: Text(
																												"Các dạng bài thường gặp",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Vật lý • 20/10//2026",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 13,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 1),
																						width: 15,
																						height: 15,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fak906q9_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						width: 19,
																						height: 19,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0a3dvcj8_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 11, right: 11),
																			margin: const EdgeInsets.only( bottom: 11, left: 31, right: 31),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () => _open(const TaiLieu1()),
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(8),
																										color: Color(0x75B9DEFF),
																									),
																									padding: const EdgeInsets.all(2),
																									margin: const EdgeInsets.only( right: 14),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												width: 44,
																												height: 44,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/p8rmkjfh_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 7),
																										child: Text(
																											"Từ vựng cần nhớ\n",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Tiếng Anh • 18/10//2026",
																										style: TextStyle(
																											color: Color(0xFF5B6472),
																											fontSize: 13,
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
																					Container(
																						margin: const EdgeInsets.only( right: 5),
																						width: 12,
																						height: 16,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0stml492_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						width: 10,
																						height: 10,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ltqks3ex_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 11, right: 11),
																			margin: const EdgeInsets.only( bottom: 9, left: 31, right: 31),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () => _open(const TaiLieu1()),
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(8),
																										color: Color(0x5EF5B9FF),
																									),
																									padding: const EdgeInsets.all(2),
																									margin: const EdgeInsets.only( right: 14),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												width: 44,
																												height: 44,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/rrdt0x51_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 30),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											child: Text(
																												"Các dạng bài thường gặp",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Vật lý • 20/10//2026",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 13,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 1),
																						width: 15,
																						height: 15,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/csvh3h2f_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						width: 19,
																						height: 19,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/23oqouoz_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFFFFFFFF),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.home), child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/qnkf848h_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Trang chủ",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.exams), child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/irzxwtcz_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Đề thi",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.schedule), child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xrgnqa0d_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Lịch học",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.documents), child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/dgqn9mu4_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Tài liệu",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						)),
																					),
																					Expanded(
																						child: InkWell(onTap: () => navigateToStudentSection(context, StudentSection.profile), child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/65wbn6ae_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Cá nhân",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						)),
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