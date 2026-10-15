import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/lichhoc/LichHoc.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';

class ChiTietThongBao extends StatefulWidget {
	const ChiTietThongBao({super.key});
	@override
	ChiTietThongBaoState createState() => ChiTietThongBaoState();
}
class ChiTietThongBaoState extends State<ChiTietThongBao> {
	bool _isRead = false;

	void _openSchedule() {
		Navigator.push(
			context,
			MaterialPageRoute(builder: (context) => const LichHoc()),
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
															padding: const EdgeInsets.only( top: 56),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12, left: 7, right: 7),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					StudentBackButton(
																						icon: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/v0dqoyyg_expires_30_days.png",
																							fit: BoxFit.fill,
																						),
																					),
																					Text(
																						"Chi tiết thông báo",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ztpqftnr_expires_30_days.png",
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
																					color: Color(0x80C2C2C2),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 9),
																			margin: const EdgeInsets.only( bottom: 20, left: 27, right: 27),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 17),
																						width: 100,
																						height: 100,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gsqgrnal_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12),
																						child: Text(
																							"Nhắc lịch học",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 10),
																						child: Text(
																							"10:00 • 24/10/2026",
																							style: TextStyle(
																								color: Color(0xFF5B6472),
																								fontSize: 15,
																							),
																						),
																					),
																					InkWell(
																						onTap: _openSchedule,
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xDEFFDEF3),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 18),
																								margin: const EdgeInsets.symmetric(horizontal: 10),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Bạn có lịch học Toán sau 30 phút.",
																											style: TextStyle(
																												color: Color(0xFF464646),
																												fontSize: 17,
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
																		margin: const EdgeInsets.only( bottom: 20, left: 31),
																		child: Text(
																			"Thông tin chi tiết",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x80C3C3C3),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 23, right: 33),
																			margin: const EdgeInsets.only( bottom: 30, left: 28, right: 28),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 37, left: 16),
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 15),
																											width: 40,
																											height: 40,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/cnrcuuur_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													padding: const EdgeInsets.only( right: 1),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																margin: const EdgeInsets.only( bottom: 11, left: 1),
																																child: Text(
																																	"Môn học",
																																	style: TextStyle(
																																		color: Color(0xFF000000),
																																		fontSize: 14,
																																	),
																																),
																															),
																															Text(
																																"Toán",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 16,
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
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 29, left: 19),
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 15),
																											width: 37,
																											height: 37,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/pjvpeiaz_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 11, right: 41),
																															child: Text(
																																"Thời gian",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 14,
																																),
																															),
																														),
																														Text(
																															"10:30 - 12:00",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 16,
																																fontWeight: FontWeight.bold,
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
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 53, left: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 9),
																										width: 48,
																										height: 48,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xx5ejsxq_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 8, left: 1),
																															child: Text(
																																"Nội dung",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 14,
																																),
																															),
																														),
																														Text(
																															"Ôn tập đạo hàm và làm bài tập.",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 16,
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
																	InkWell(
																		onTap: _openSchedule,
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(10),
																					color: Color(0xFF4587E0),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.only( bottom: 11, left: 28, right: 28),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xem lịch học",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 20,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () => setState(() => _isRead = true),
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(10),
																					color: Color(0xFFE5F0FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 13),
																				margin: const EdgeInsets.only( bottom: 36, left: 27, right: 27),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							_isRead ? "Đã đọc" : "Đánh dấu đã đọc",
																							style: TextStyle(
																								color: Color(0xFF0A23DF),
																								fontSize: 20,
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