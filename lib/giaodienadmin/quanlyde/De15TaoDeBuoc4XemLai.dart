import 'package:flutter/material.dart';
class De15TaoDeBuoc4XemLai extends StatefulWidget {
	const De15TaoDeBuoc4XemLai({super.key});
	@override
	De15TaoDeBuoc4XemLaiState createState() => De15TaoDeBuoc4XemLaiState();
}
class De15TaoDeBuoc4XemLaiState extends State<De15TaoDeBuoc4XemLai> {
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
														key: const ValueKey('admin-exam-back'),
														onTap: () => Navigator.maybePop(context),
														child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/py8l6lor_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Xem lại đề",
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
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fraxoeba_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Thông tin",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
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
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mgfow621_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Cấu trúc",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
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
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/eqgukuj4_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Chọn câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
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
																										child: IntrinsicHeight(
																											child: Container(
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFF072C56),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"4",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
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
																															"Xem lại",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFF8D7D3),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 6),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Toán",
																																			style: TextStyle(
																																				color: Color(0xFFB42318),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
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
																																	color: Color(0xFF144497),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Đề thi",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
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
																										margin: const EdgeInsets.only( bottom: 10, left: 15),
																										child: Text(
																											"Đề thi thử THPT 2026 – Toán (Đề 01)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"22",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"câu",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"90",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"phút",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"10,0",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 15),
																										child: Text(
																											"Ma trận độ khó",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF14AE5C),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFF59E0B),
																														),
																														margin: const EdgeInsets.only( right: 3),
																														width: 70,
																														height: 6,
																														child: SizedBox(),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 28,
																														height: 6,
																														child: SizedBox(),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 4),
																																child: Row(
																																	children: [
																																		IntrinsicWidth(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					margin: const EdgeInsets.only( right: 12),
																																					child: Row(
																																						children: [
																																							Container(
																																								margin: const EdgeInsets.only( right: 5),
																																								width: 8,
																																								height: 8,
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/tb3odxwh_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							),
																																							Text(
																																								"Nhận biết 8",
																																								style: TextStyle(
																																									color: Color(0xFF6B7280),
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
																																					margin: const EdgeInsets.only( right: 12),
																																					child: Row(
																																						children: [
																																							Container(
																																								margin: const EdgeInsets.only( right: 5),
																																								width: 8,
																																								height: 8,
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sh0lcfzt_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							),
																																							Text(
																																								"Thông hiểu 7",
																																								style: TextStyle(
																																									color: Color(0xFF6B7280),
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
																																				child: Row(
																																					children: [
																																						Container(
																																							margin: const EdgeInsets.only( right: 5),
																																							width: 8,
																																							height: 8,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/nkit9l0k_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																						Text(
																																							"Vận dụng 5",
																																							style: TextStyle(
																																								color: Color(0xFF6B7280),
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
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 5),
																																		width: 8,
																																		height: 8,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2azz2ilr_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Text(
																																		"Vận dụng cao 2",
																																		style: TextStyle(
																																			color: Color(0xFF6B7280),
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
																								]
																							),
																						),
																					),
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
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 15),
																										child: Text(
																											"Kiểm tra đề",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8, left: 15),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 8),
																															width: 18,
																															height: 18,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ziepmpiu_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Text(
																															"Đủ 12 / 4 / 6 câu theo cấu trúc THPT quốc gia",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 13,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 8),
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/a1srk26c_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Tổng điểm đạt 10,0",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 13,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 8),
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/snwvgbog_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Chuyên đề Hàm số và đồ thị chiếm 9/22 câu",
																														style: TextStyle(
																															color: Color(0xFFB45309),
																															fontSize: 13,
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
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Trộn thứ tự câu và phương án khi làm bài",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										width: 40,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/z2gdhnvz_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 131),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Tạo 4 mã đề (101 – 104)",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										width: 40,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sj0v0sbw_expires_30_days.png",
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
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF159D31),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Lưu nháp",
																												style: TextStyle(
																													color: Color(0xFF0B7124),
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
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xD10B7024),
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/18hwywut_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Xuất bản",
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