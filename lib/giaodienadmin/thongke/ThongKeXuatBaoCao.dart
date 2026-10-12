import 'package:flutter/material.dart';
class ThongKeXuatBaoCao extends StatefulWidget {
	const ThongKeXuatBaoCao({super.key});
	@override
	ThongKeXuatBaoCaoState createState() => ThongKeXuatBaoCaoState();
}
class ThongKeXuatBaoCaoState extends State<ThongKeXuatBaoCao> {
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
																			padding: const EdgeInsets.only( top: 32, bottom: 8),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 24, right: 18),
																						width: 38,
																						height: 36,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rqui12t5_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Xuất báo cáo",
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
																			padding: const EdgeInsets.only( top: 8, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 15),
																						child: Text(
																							"Chọn nội dung và định dạng báo cáo.",
																							style: TextStyle(
																								color: Color(0xFF6C7C89),
																								fontSize: 13,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 16, bottom: 16, right: 16),
																							margin: const EdgeInsets.only( bottom: 12, left: 15),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 16),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"Phạm vi đã chọn",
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
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 8),
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9j49m0hh_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"30 ngày gần nhất",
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
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 16),
																										child: Text(
																											"09/09/2026 – 08/10/2026",
																											style: TextStyle(
																												color: Color(0xFF6C7C89),
																												fontSize: 12,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																		color: Color(0xFFEAF5FD),
																																	),
																																	padding: const EdgeInsets.only( top: 6, bottom: 6, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 8),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Tất cả trường",
																																				style: TextStyle(
																																					color: Color(0xFF344B60),
																																					fontSize: 12,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																		color: Color(0xFFEAF5FD),
																																	),
																																	padding: const EdgeInsets.only( top: 6, bottom: 6, left: 10, right: 10),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Tất cả môn học",
																																				style: TextStyle(
																																					color: Color(0xFF344B60),
																																					fontSize: 12,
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
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(16),
																							margin: const EdgeInsets.only( bottom: 12, left: 15),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 11),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Nhóm thống kê",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Text(
																														"Đã chọn 6/6",
																														style: TextStyle(
																															color: Color(0xFF0B86D7),
																															fontSize: 11,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 11),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(5),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 20,
																														height: 20,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(5),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/k9ybkbkx_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Tổng quan",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Text(
																																			"Chỉ số chính toàn hệ thống",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 11,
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
																											margin: const EdgeInsets.only( bottom: 11),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(5),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 20,
																														height: 20,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(5),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/91r2wvei_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Trường học",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Text(
																																			"Quy mô và hoạt động theo trường",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 11,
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
																											margin: const EdgeInsets.only( bottom: 11),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(5),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 20,
																														height: 20,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(5),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gnqm879t_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Tài khoản",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Text(
																																			"Vai trò, tài khoản mới và hoạt động",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 11,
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
																											margin: const EdgeInsets.only( bottom: 11),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(5),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 20,
																														height: 20,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(5),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/w8jegrr9_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Nội dung",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Text(
																																			"Đề thi, câu hỏi và tài liệu",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 11,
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
																											margin: const EdgeInsets.only( bottom: 11),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(5),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 20,
																														height: 20,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(5),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/re7d64s9_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Học tập",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Text(
																																			"Lượt làm bài và kết quả học tập",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 11,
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
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(5),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 20,
																														height: 20,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(5),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4mv3n7ex_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Hệ thống",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Text(
																																			"Vận hành, lỗi và dung lượng",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 11,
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
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12, left: 15),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 9),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Text(
																														"Định dạng xuất",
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
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF0B86D7),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFEAF5FD),
																																),
																																padding: const EdgeInsets.only( top: 12, bottom: 12, right: 12),
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 6, left: 12),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Container(
																																							margin: const EdgeInsets.only( right: 7),
																																							width: 17,
																																							height: 17,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r7voy0yy_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																						Text(
																																							"PDF",
																																							style: TextStyle(
																																								color: Color(0xFF072C56),
																																								fontSize: 13,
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
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/34tn21uu_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 12),
																																			child: Text(
																																				"Đọc và in báo cáo",
																																				style: TextStyle(
																																					color: Color(0xFF6C7C89),
																																					fontSize: 11,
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
																																	border: Border.all(
																																		color: Color(0xFFDDE5EB),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFFFFFFF),
																																),
																																padding: const EdgeInsets.only( top: 12, bottom: 12, right: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 6, left: 12),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Container(
																																							margin: const EdgeInsets.only( right: 7),
																																							width: 17,
																																							height: 17,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/h5pcrb2t_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																						Text(
																																							"Excel",
																																							style: TextStyle(
																																								color: Color(0xFF072C56),
																																								fontSize: 13,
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
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/s5m81h6w_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 12),
																																			child: Text(
																																				"Phân tích số liệu",
																																				style: TextStyle(
																																					color: Color(0xFF6C7C89),
																																					fontSize: 11,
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
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( left: 15),
																						child: Text(
																							"PDF gồm bảng số liệu và biểu đồ của các nhóm đã chọn.",
																							style: TextStyle(
																								color: Color(0xFF6C7C89),
																								fontSize: 11,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.symmetric(vertical: 13),
																			width: double.infinity,
																			child: Column(
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
																							width: double.infinity,
																							child: Row(
																								children: [
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFFDDE5EB),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 14, bottom: 14, left: 42, right: 42),
																													margin: const EdgeInsets.only( right: 10),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Hủy",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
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
																									Expanded(
																										child: InkWell(
																											onTap: () { print('Pressed'); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(12),
																														color: Color(0xFF0B86D7),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 14),
																													width: double.infinity,
																													child: Row(
																														mainAxisAlignment: MainAxisAlignment.center,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																),
																																margin: const EdgeInsets.only( right: 8),
																																width: 18,
																																height: 18,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(12),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6x5wg883_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																)
																															),
																															Text(
																																"Xuất báo cáo",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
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
																					Text(
																						"Thống kê toàn hệ thống THPT",
																						style: TextStyle(
																							color: Color(0xFF6C7C89),
																							fontSize: 11,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFFD9F0F4),
																			padding: const EdgeInsets.only( top: 9, bottom: 9, left: 17, right: 17),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/l7xagt50_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ivxi3f0q_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6p5uut5m_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							margin: const EdgeInsets.only( right: 36),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/80j1s8h9_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							height: 42,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ltq5yqp9_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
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