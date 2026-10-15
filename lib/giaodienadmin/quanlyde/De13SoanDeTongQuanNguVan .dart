import 'package:flutter/material.dart';
class De13SoanDeTongQuanNguVan  extends StatefulWidget {
	const De13SoanDeTongQuanNguVan ({super.key});
	@override
	De13SoanDeTongQuanNguVanState createState() => De13SoanDeTongQuanNguVanState();
}
class De13SoanDeTongQuanNguVanState extends State<De13SoanDeTongQuanNguVan > {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ztqbx12h_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Soạn đề",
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
																						"Đề thi thử THPT 2026 – Ngữ văn (Đề 01)",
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
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/hxrt9m42_expires_30_days.png",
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
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/czp0mmz3_expires_30_days.png",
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
																																				"3",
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
																															"Chọn câu",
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
																																		border: Border.all(
																																			color: Color(0xFF9AA6BD),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"4",
																																				style: TextStyle(
																																					color: Color(0xFF9AA6BD),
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
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															margin: const EdgeInsets.only( right: 1),
																															width: double.infinity,
																															child: Text(
																																"Đã chọn 2/3 mục",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 15,
																																	fontWeight: FontWeight.bold,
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
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: Text(
																																"6,0 / 10,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF168763),
																																	fontSize: 14,
																																	fontWeight: FontWeight.bold,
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
																												borderRadius: BorderRadius.circular(3),
																												color: Color(0xFFE5E7EB),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFF59E0B),
																														),
																														width: 212,
																														height: 6,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDFF0DC),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 16, right: 16),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"I",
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
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần I – Đọc hiểu",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"4,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 12,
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
																																	color: Color(0xFFD4E8D1),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"1/1",
																																			style: TextStyle(
																																				color: Color(0xFF168763),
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
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFF6F4F0),
																											),
																											padding: const EdgeInsets.only( top: 10, bottom: 10, right: 10),
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 6, left: 10),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(12),
																																					color: Color(0xFFF6E4F6),
																																				),
																																				padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																				margin: const EdgeInsets.only( right: 6),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						Text(
																																							"Đọc hiểu",
																																							style: TextStyle(
																																								color: Color(0xFF86198F),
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
																																			margin: const EdgeInsets.only( right: 6),
																																			height: 1,
																																			width: double.infinity,
																																			child: SizedBox(),
																																		),
																																	),
																																	Text(
																																		"#V-0044",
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
																														margin: const EdgeInsets.only( bottom: 6, left: 10),
																														width: double.infinity,
																														child: Text(
																															"Đọc ngữ liệu trích từ bài thơ “Đất nước” (Nguyễn Khoa Điềm) và thực hiện các yêu cầu bên dưới.",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 13,
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( left: 10),
																														child: Text(
																															"4 câu hỏi nhỏ · 4,0 điểm",
																															style: TextStyle(
																																color: Color(0xFF168763),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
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
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF144497),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 9),
																																	margin: const EdgeInsets.only( right: 8),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/v040pq6m_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Xem chi tiết",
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
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFF144497),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 8),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.center,
																																		children: [
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(10),
																																				),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: 16,
																																				height: 16,
																																				child: ClipRRect(
																																					borderRadius: BorderRadius.circular(10),
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5s7i7wpm_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				)
																																			),
																																			Text(
																																				"Đổi ngữ liệu",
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
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(15),
																							margin: const EdgeInsets.only( bottom: 68),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDFF0DC),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 14, right: 14),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"II",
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
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 12),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần II – Viết",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"6,0 điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 12,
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
																																	color: Color(0xFFFDE8CF),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"1/2",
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
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFF6F4F0),
																											),
																											padding: const EdgeInsets.only( top: 10, bottom: 10, right: 10),
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 6, left: 10),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 9),
																																		child: Text(
																																			"Câu 1",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 13,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	),
																																	Expanded(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(12),
																																					color: Color(0xFFD6F0F0),
																																				),
																																				padding: const EdgeInsets.symmetric(vertical: 4),
																																				margin: const EdgeInsets.only( right: 6),
																																				width: double.infinity,
																																				child: Column(
																																					children: [
																																						Text(
																																							"Nghị luận xã hội",
																																							style: TextStyle(
																																								color: Color(0xFF0F766E),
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
																																			margin: const EdgeInsets.only( right: 6),
																																			height: 1,
																																			width: double.infinity,
																																			child: SizedBox(),
																																		),
																																	),
																																	Text(
																																		"#V-0041",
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
																														margin: const EdgeInsets.only( bottom: 6, left: 10),
																														width: double.infinity,
																														child: Text(
																															"Viết đoạn văn (khoảng 200 chữ) nêu suy nghĩ về ý nghĩa của sự tử tế trong cuộc sống.",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 13,
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( left: 10),
																														child: Text(
																															"2,0 điểm",
																															style: TextStyle(
																																color: Color(0xFF168763),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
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
																													color: Color(0xFF144497),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.symmetric(vertical: 13),
																											width: double.infinity,
																											child: Column(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 2),
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 6),
																																			width: 16,
																																			height: 16,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/blys4xcm_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Chọn Câu 2 từ ngân hàng",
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
																													),
																													Text(
																														"Nghị luận văn học · 4,0 điểm",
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
																										color: Color(0xFFCBD5E1),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 11),
																												child: Text(
																													"Tiếp tục",
																													style: TextStyle(
																														color: Color(0xFFFFFFFF),
																														fontSize: 16,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ogk394kk_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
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