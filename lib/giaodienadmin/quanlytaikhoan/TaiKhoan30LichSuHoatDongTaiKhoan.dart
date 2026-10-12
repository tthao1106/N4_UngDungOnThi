import 'package:flutter/material.dart';
class TaiKhoan30LichSuHoatDongTaiKhoan extends StatefulWidget {
	const TaiKhoan30LichSuHoatDongTaiKhoan({super.key});
	@override
	TaiKhoan30LichSuHoatDongTaiKhoanState createState() => TaiKhoan30LichSuHoatDongTaiKhoanState();
}
class TaiKhoan30LichSuHoatDongTaiKhoanState extends State<TaiKhoan30LichSuHoatDongTaiKhoan> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/56acf4n3_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Lịch sử hoạt động",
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
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFD9F0F4),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 14),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 4, left: 14),
																						child: Text(
																							"Nguyễn Văn A",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 17,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 4, left: 14),
																						child: Text(
																							"Giáo viên • THPT Nguyễn Du • Hà Nội",
																							style: TextStyle(
																								color: Color(0xFF4A5B6B),
																								fontSize: 12,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( left: 14),
																						child: Text(
																							"nguyenvana@gmail.com",
																							style: TextStyle(
																								color: Color(0xFF4A5B6B),
																								fontSize: 12,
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
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 2),
																						child: Text(
																							"Đăng nhập thành công",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"12/09/2026 15:45 • Android",
																						style: TextStyle(
																							color: Color(0xFF4A5B6B),
																							fontSize: 11,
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
																				color: Color(0xFFEEF1F7),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 2),
																						child: Text(
																							"Tạo 12 câu hỏi mới",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"12/09/2026 14:10",
																						style: TextStyle(
																							color: Color(0xFF4A5B6B),
																							fontSize: 11,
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
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 2),
																						child: Text(
																							"Giao đề Toán – Thi thử 03",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"11/09/2026 19:30",
																						style: TextStyle(
																							color: Color(0xFF4A5B6B),
																							fontSize: 11,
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
																				color: Color(0xFFEEF1F7),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 2),
																						child: Text(
																							"Chấm 8 bài Ngữ văn",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"10/09/2026 21:05",
																						style: TextStyle(
																							color: Color(0xFF4A5B6B),
																							fontSize: 11,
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
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 2),
																						child: Text(
																							"Đăng nhập thành công",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 13,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"10/09/2026 07:20 • iOS",
																						style: TextStyle(
																							color: Color(0xFF4A5B6B),
																							fontSize: 11,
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