import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';

class DashboardIPhone13146 extends StatefulWidget {
  const DashboardIPhone13146({super.key});

  @override
  DashboardIPhone13146State createState() => DashboardIPhone13146State();
}

class DashboardIPhone13146State extends State<DashboardIPhone13146> {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			key: const ValueKey('admin-notifications-all'),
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
																margin: const EdgeInsets.only( bottom: 49, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			key: const ValueKey('admin-back-notifications-all'),
																			borderRadius: BorderRadius.circular(18),
																			onTap: () => Navigator.maybePop(context),
																			child: Container(
																				margin: const EdgeInsets.only( right: 22),
																				width: 35,
																				height: 35,
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ul1z2zeu_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			),
																		),
																		Text(
																			"Thông báo",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 24,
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
															margin: const EdgeInsets.only( bottom: 51, left: 37, right: 37),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: InkWell(
																			key: const ValueKey('admin-notifications-all-tab'),
																			onTap: () {},
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0xFF0E4974),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 8),
																					margin: const EdgeInsets.only( right: 13),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Tất cả",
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
																	),
																	Expanded(
																		child: InkWell(
																			key: const ValueKey('admin-notifications-unread-tab'),
																			onTap: () => Navigator.pushReplacementNamed(
																				context,
																				AdminRouteNames.unreadNotifications,
																			),
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0x66000000),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 8),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Chưa đọc",
																								style: TextStyle(
																									color: Color(0xFF0A8118),
																									fontSize: 20,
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
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 13, right: 13),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 10),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zy61kvr6_expires_30_days.png",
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
																							"Có 12 tài khoản chờ duyệt",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 54),
																						child: Text(
																							"Cần kiểm tra và xử lý",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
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
																	Text(
																		"10 : 34",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 14,
																			fontWeight: FontWeight.bold,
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
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 13, right: 13),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 10),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2j663n3x_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 47),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"Đề mẫu “Thi thử môn Toán”",
																								style: TextStyle(
																									color: Color(0xFF144497),
																									fontSize: 14,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Text(
																							"đã được duyệt",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Text(
																		"09 : 15",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 14,
																			fontWeight: FontWeight.bold,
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
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 18, right: 18),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 6),
																		width: 29,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2nbmasn4_expires_30_days.png",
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
																							"Hệ thống bảo trì lúc 22:00",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 116),
																						child: Text(
																							"ngày 30/9",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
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
																	Text(
																		"18 : 00",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 14,
																			fontWeight: FontWeight.bold,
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
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 17, right: 17),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 6),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/he5f1t9c_expires_30_days.png",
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
																							"Xuất hiện câu hỏi trùng lặp",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 108),
																						child: Text(
																							"Cần kiểm tra",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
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
																	Text(
																		"Hôm qua",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 14,
																			fontWeight: FontWeight.bold,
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
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 11),
																		width: 22,
																		height: 22,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/af46s2zn_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5, right: 25),
																						child: Text(
																							"THPT Nguyễn Du",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"Đã thêm 2 tài khoản mới",
																						style: TextStyle(
																							color: Color(0xFF144497),
																							fontSize: 12,
																							fontWeight: FontWeight.bold,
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
																	Text(
																		"28/09",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 14,
																			fontWeight: FontWeight.bold,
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
