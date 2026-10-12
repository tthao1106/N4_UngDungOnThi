import 'package:flutter/material.dart';
class CauHoi21NguVanChiTietDocHieu extends StatefulWidget {
	const CauHoi21NguVanChiTietDocHieu({super.key});
	@override
	CauHoi21NguVanChiTietDocHieuState createState() => CauHoi21NguVanChiTietDocHieuState();
}
class CauHoi21NguVanChiTietDocHieuState extends State<CauHoi21NguVanChiTietDocHieu> {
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
																					Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d033aouc_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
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
																						"Ngữ văn › Thơ hiện đại › Vận dụng",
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
																			padding: const EdgeInsets.only( top: 15, bottom: 15, right: 20),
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
																							padding: const EdgeInsets.all(17),
																							margin: const EdgeInsets.only( bottom: 10, left: 20),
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
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFF6E4F6),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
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
																										margin: const EdgeInsets.only( bottom: 10),
																										width: double.infinity,
																										child: Text(
																											"Đọc ngữ liệu trích từ bài thơ “Đất nước” (Nguyễn Khoa Điềm) và thực hiện các yêu cầu bên dưới.",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFF6F4F0),
																											),
																											padding: const EdgeInsets.symmetric(vertical: 12),
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 4, left: 12),
																														child: Text(
																															"Ngữ liệu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( left: 12),
																														width: double.infinity,
																														child: Text(
																															"[Hiển thị đầy đủ đoạn trích đã nhập, kèm nguồn: Nguyễn Khoa Điềm, “Đất nước”]",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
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
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															margin: const EdgeInsets.only( right: 2),
																															width: double.infinity,
																															child: Text(
																																"Các câu hỏi nhỏ",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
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
																													Text(
																														"Tổng 4,0 điểm",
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
																											padding: const EdgeInsets.all(11),
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(11),
																																	color: Color(0xFF072C56),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 8, right: 8),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"1",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
																																				fontSize: 12,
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
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			width: 166,
																																			child: Text(
																																				"Xác định phương thức biểu đạt chính của đoạn trích.",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Container(
																																			width: 157,
																																			child: Text(
																																				"Gợi ý: Biểu cảm (kết hợp tự sự, nghị luận).",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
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
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(12),
																																					color: Color(0xFFD4E8D1),
																																				),
																																				padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																				margin: const EdgeInsets.only( bottom: 4),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						Text(
																																							"Nhận biết",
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
																																	Container(
																																		margin: const EdgeInsets.only( left: 45),
																																		child: Text(
																																			"0,5đ",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(11),
																																	color: Color(0xFF072C56),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"2",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
																																				fontSize: 12,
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
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			width: 163,
																																			child: Text(
																																				"Chỉ ra và nêu tác dụng của một biện pháp tu từ.",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Container(
																																			width: 152,
																																			child: Text(
																																				"Gợi ý: Gọi tên biện pháp, dẫn chứng, nêu hiệu quả biểu đạt.",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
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
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(12),
																																					color: Color(0xFFD6E4F7),
																																				),
																																				padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																				margin: const EdgeInsets.only( bottom: 4),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						Text(
																																							"Thông hiểu",
																																							style: TextStyle(
																																								color: Color(0xFF144497),
																																								fontSize: 11,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( left: 55),
																																		child: Text(
																																			"1,0đ",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											margin: const EdgeInsets.only( bottom: 10),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(11),
																																	color: Color(0xFF072C56),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"3",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
																																				fontSize: 12,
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
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			width: 144,
																																			child: Text(
																																				"Nêu nội dung chính của đoạn trích.",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Container(
																																			width: 159,
																																			child: Text(
																																				"Gợi ý: Cảm nhận chung về hình tượng Đất nước.",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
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
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(12),
																																					color: Color(0xFFD6E4F7),
																																				),
																																				padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																				margin: const EdgeInsets.only( bottom: 4),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						Text(
																																							"Thông hiểu",
																																							style: TextStyle(
																																								color: Color(0xFF144497),
																																								fontSize: 11,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( left: 55),
																																		child: Text(
																																			"1,0đ",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(11),
																																	color: Color(0xFF072C56),
																																),
																																padding: const EdgeInsets.only( top: 3, bottom: 3, left: 6, right: 6),
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"4",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
																																				fontSize: 12,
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
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			width: 173,
																																			child: Text(
																																				"Rút ra thông điệp có ý nghĩa với bản thân.",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		Container(
																																			width: 152,
																																			child: Text(
																																				"Gợi ý: Câu trả lời mở, có lí giải thuyết phục.",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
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
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.circular(12),
																																					color: Color(0xFFFDE8CF),
																																				),
																																				padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																				margin: const EdgeInsets.only( bottom: 4),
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
																																	Container(
																																		margin: const EdgeInsets.only( left: 47),
																																		child: Text(
																																			"1,5đ",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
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
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( left: 20),
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 11),
																											child: Text(
																												"Cập nhật 03/10/2026 · Độ khó:",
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
																							onTap: () { print('Pressed'); },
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/p6p6j179_expires_30_days.png",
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
																							onTap: () { print('Pressed'); },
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kyze3fy6_expires_30_days.png",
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