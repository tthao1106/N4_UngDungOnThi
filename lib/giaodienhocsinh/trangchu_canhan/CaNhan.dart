import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/DeThi.dart';
import 'package:ungdungonthi/giaodienhocsinh/lichhoc/LichHoc.dart';
import 'package:ungdungonthi/giaodienhocsinh/tailieu_ghichu/TaiLieu.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/CaiDat.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/ChinhSuaThongTinCaNhan.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/DangXuat.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/MonHocCuaToi.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/MucTieuHocTap.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TaiLieuDaLuu.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TroGiupPhanHoi.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/TrangChu.dart';

class CaNhan extends StatefulWidget {
	const CaNhan({super.key});
	@override
	CaNhanState createState() => CaNhanState();
}
class CaNhanState extends State<CaNhan> {
	void _navigateTo(Widget screen) {
		Navigator.push(
			context,
			MaterialPageRoute(builder: (context) => screen),
		);
	}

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
															padding: const EdgeInsets.only( top: 53),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 24, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/vcz7jd18_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Cá nhân",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: SizedBox(),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 9, left: 13, right: 13),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(14),
																								color: Color(0xFFFFFFFF),
																								boxShadow: [
																									BoxShadow(
																										color: Color(0x0517233C),
																										blurRadius: 8,
																										offset: Offset(0, 2),
																									),
																								],
																							),
																							padding: const EdgeInsets.only( top: 13, bottom: 13, left: 14, right: 14),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(100),
																										),
																										margin: const EdgeInsets.only( right: 12),
																										width: 72,
																										height: 72,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(100),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/g3lms3yc_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( bottom: 35),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.end,
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			margin: const EdgeInsets.only( right: 1),
																																			width: 18,
																																			height: 18,
																																			child: InkWell(
																																				onTap: () => _navigateTo(const ChinhSuaThongTinCaNhan()),
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(14),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/2h8qqfqo_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 17),
																																width: double.infinity,
																																child: Stack(
																																	clipBehavior: Clip.none,
																																	children: [
																																		Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				IntrinsicHeight(
																																					child: Container(
																																						width: double.infinity,
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 3),
																																									child: Text(
																																										"Nguyễn Văn A",
																																										style: TextStyle(
																																											color: Color(0xFF17233C),
																																											fontSize: 16,
																																											fontWeight: FontWeight.bold,
																																										),
																																									),
																																								),
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 3),
																																									child: Text(
																																										"2001240279",
																																										style: TextStyle(
																																											color: Color(0xFF59647A),
																																											fontSize: 14,
																																										),
																																									),
																																								),
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 3),
																																									child: Text(
																																										"Lớp 12A1",
																																										style: TextStyle(
																																											color: Color(0xFF59647A),
																																											fontSize: 14,
																																										),
																																									),
																																								),
																																								Text(
																																									"Trường THPT ABC",
																																									style: TextStyle(
																																										color: Color(0xFF59647A),
																																										fontSize: 14,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			]
																																		),
																																		Positioned(
																																			bottom: 0,
																																			right: 0,
																																			width: 33,
																																			height: 33,
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(14),
																																				),
																																				transform: Matrix4.translationValues(9, 3, 0),
																																				width: 33,
																																				height: 33,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(14),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pfrj0u1r_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.end,
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			width: 10,
																																			height: 10,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fae8vpfo_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																	]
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
																					InkWell(
																						onTap: () => _navigateTo(const MucTieuHocTap()),
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(12),
																									color: Color(0xFFFFFFFF),
																									boxShadow: [
																										BoxShadow(
																											color: Color(0x0517233C),
																											blurRadius: 8,
																											offset: Offset(0, 2),
																										),
																									],
																								),
																								padding: const EdgeInsets.only( top: 21, bottom: 21, left: 14, right: 14),
																								width: double.infinity,
																								child: Row(
																									children: [
																										Expanded(
																											child: Container(
																												width: double.infinity,
																												child: Text(
																													"Cố gắng hôm nay\nđể trở thành phiên bản tốt hơn ngày mai!",
																													style: TextStyle(
																														color: Color(0xFF344054),
																														fontSize: 15,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																										),
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(12),
																											),
																											width: 34,
																											height: 34,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(12),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4darhnem_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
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
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x0517233C),
																						blurRadius: 8,
																						offset: Offset(0, 2),
																					),
																				],
																			),
																			margin: const EdgeInsets.only( bottom: 9, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											width: 24,
																											height: 24,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tp3qzynd_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"12",
																												style: TextStyle(
																													color: Color(0xFF17233C),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Mục tiêu",
																											style: TextStyle(
																												color: Color(0xFF59647A),
																												fontSize: 13,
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
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											width: 24,
																											height: 24,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/i56vre5g_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"28",
																												style: TextStyle(
																													color: Color(0xFF17233C),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Ngày liên tiếp",
																											style: TextStyle(
																												color: Color(0xFF59647A),
																												fontSize: 13,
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
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											width: 24,
																											height: 24,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/a869phr1_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"5",
																												style: TextStyle(
																													color: Color(0xFF17233C),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Huy hiệu",
																											style: TextStyle(
																												color: Color(0xFF59647A),
																												fontSize: 13,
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
																			margin: const EdgeInsets.only( bottom: 26, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(12),
																								color: Color(0xFFFFFFFF),
																								boxShadow: [
																									BoxShadow(
																										color: Color(0x0517233C),
																										blurRadius: 8,
																										offset: Offset(0, 2),
																									),
																								],
																							),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 12),
																																		width: 21,
																																		height: 21,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tt3rtr3s_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	InkWell(
																																		onTap: () => _navigateTo(const ChinhSuaThongTinCaNhan()),
																																		child: Text(
																																			"Thông tin cá nhân",
																																			style: TextStyle(
																																				color: Color(0xFF17233C),
																																				fontSize: 14,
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
																																		width: 16,
																																		height: 16,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6l8hch8o_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																]
																															),
																														),
																													),
																													IntrinsicHeight(
																														child: Container(
																															width: double.infinity,
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.end,
																																children: [
																																	Container(
																																		color: Color(0xFFF0F1F5),
																																		margin: const EdgeInsets.only( right: 16),
																																		width: 299,
																																		height: 1,
																																		child: SizedBox(),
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
																											padding: const EdgeInsets.only( top: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 12),
																																		width: 21,
																																		height: 21,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xoo4l1bo_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	InkWell(
																																		onTap: () => _navigateTo(const MonHocCuaToi()),
																																		child: Text(
																																			"Môn học của tôi",
																																			style: TextStyle(
																																				color: Color(0xFF17233C),
																																				fontSize: 14,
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
																																		width: 16,
																																		height: 16,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/yd6sz5g9_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																]
																															),
																														),
																													),
																													IntrinsicHeight(
																														child: Container(
																															width: double.infinity,
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.end,
																																children: [
																																	Container(
																																		color: Color(0xFFF0F1F5),
																																		margin: const EdgeInsets.only( right: 16),
																																		width: 299,
																																		height: 1,
																																		child: SizedBox(),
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
																											padding: const EdgeInsets.only( top: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 12),
																																		width: 21,
																																		height: 21,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xylhwzpi_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	InkWell(
																																		onTap: () => _navigateTo(const TaiLieuDaLuu()),
																																		child: Text(
																																			"Tài liệu đã lưu",
																																			style: TextStyle(
																																				color: Color(0xFF17233C),
																																				fontSize: 14,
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
																																		width: 16,
																																		height: 16,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/jvsbzkpg_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																]
																															),
																														),
																													),
																													IntrinsicHeight(
																														child: Container(
																															width: double.infinity,
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.end,
																																children: [
																																	Container(
																																		color: Color(0xFFF0F1F5),
																																		margin: const EdgeInsets.only( right: 16),
																																		width: 299,
																																		height: 1,
																																		child: SizedBox(),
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
																											padding: const EdgeInsets.only( top: 13, bottom: 13, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 12),
																														width: 21,
																														height: 21,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/yqvv3bbb_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													InkWell(
																														onTap: () => _navigateTo(const MucTieuHocTap()),
																														child: Text(
																															"Mục tiêu học tập",
																															style: TextStyle(
																																color: Color(0xFF17233C),
																																fontSize: 14,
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
																														width: 16,
																														height: 16,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/f19e186d_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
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
																								borderRadius: BorderRadius.circular(12),
																								color: Color(0xFFFFFFFF),
																								boxShadow: [
																									BoxShadow(
																										color: Color(0x0517233C),
																										blurRadius: 8,
																										offset: Offset(0, 2),
																									),
																								],
																							),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 12),
																																		width: 21,
																																		height: 21,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h7t5lwle_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	InkWell(
																																		onTap: () => _navigateTo(const CaiDat()),
																																		child: Text(
																																			"Cài đặt",
																																			style: TextStyle(
																																				color: Color(0xFF17233C),
																																				fontSize: 14,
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
																																		width: 16,
																																		height: 16,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/lfway1ov_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																]
																															),
																														),
																													),
																													IntrinsicHeight(
																														child: Container(
																															width: double.infinity,
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.end,
																																children: [
																																	Container(
																																		color: Color(0xFFF0F1F5),
																																		margin: const EdgeInsets.only( right: 16),
																																		width: 299,
																																		height: 1,
																																		child: SizedBox(),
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
																											padding: const EdgeInsets.only( top: 13, bottom: 13, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 12),
																														width: 21,
																														height: 21,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5d7itwbi_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													InkWell(
																														onTap: () => _navigateTo(const TroGiupPhanHoi()),
																														child: Text(
																															"Trợ giúp & Phản hồi",
																															style: TextStyle(
																																color: Color(0xFF17233C),
																																fontSize: 14,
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
																														width: 16,
																														height: 16,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/7am76485_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.symmetric(vertical: 12),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( left: 14, right: 12),
																														width: 24,
																														height: 24,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pw4djavw_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													InkWell(
																														onTap: () => _navigateTo(const DangXuat()),
																														child: Text(
																															"Đăng xuất",
																															style: TextStyle(
																																color: Color(0xFF17233C),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/t363tvoe_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										InkWell(
																											onTap: () => _navigateTo(const TrangChu()),
																											child: Text(
																												"Trang chủ",
																												style: TextStyle(
																													color: Color(0xFF49454F),
																													fontSize: 12,
																												),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6mna9qrv_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										InkWell(
																											onTap: () => _navigateTo(const DeThi()),
																											child: Text(
																												"Đề thi",
																												style: TextStyle(
																													color: Color(0xFF49454F),
																													fontSize: 12,
																												),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h5e5s2yv_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										InkWell(
																											onTap: () => _navigateTo(const LichHoc()),
																											child: Text(
																												"Lịch học",
																												style: TextStyle(
																													color: Color(0xFF49454F),
																													fontSize: 12,
																												),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/bcizq8yc_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										InkWell(
																											onTap: () => _navigateTo(const TaiLieu()),
																											child: Text(
																												"Tài liệu",
																												style: TextStyle(
																													color: Color(0xFF49454F),
																													fontSize: 12,
																												),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/7g4gkrww_expires_30_days.png",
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