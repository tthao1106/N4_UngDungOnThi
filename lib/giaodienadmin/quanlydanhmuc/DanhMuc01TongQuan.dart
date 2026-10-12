import 'package:flutter/material.dart';
class DanhMuc01TongQuan extends StatefulWidget {
	const DanhMuc01TongQuan({super.key});
	@override
	DanhMuc01TongQuanState createState() => DanhMuc01TongQuanState();
}
class DanhMuc01TongQuanState extends State<DanhMuc01TongQuan> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ssuizcx9_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Danh mục hệ thống",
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
															margin: const EdgeInsets.only( bottom: 27, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFA8D4EE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFE8F4FD),
																			),
																			padding: const EdgeInsets.only( top: 10, bottom: 10, left: 12, right: 12),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						margin: const EdgeInsets.only( right: 10),
																						width: 20,
																						height: 20,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9xta1jdb_expires_30_days.png",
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
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Cấu hình dùng chung toàn hệ thống",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Quản trị viên thiết lập các danh mục nền tảng — môn học, chuyên đề, mức độ, loại câu hỏi, cấu trúc đề — áp dụng cho tất cả trường và người dùng. Thay đổi ở đây ảnh hưởng toàn bộ hệ thống.",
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
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE8B4B4),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF8EDED),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Môn học",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"10 môn • 9 đang hoạt động, 1 tạm ẩn",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Danh sách môn học làm gốc phân loại câu hỏi và đề thi",
																												style: TextStyle(
																													color: Color(0xFF7A8A96),
																													fontSize: 11,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"›",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 22,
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
																					color: Color(0xFFA8D4A5),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Chuyên đề",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"62 chuyên đề thuộc 10 môn",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Phân nhóm nội dung học tập — dùng khi gán nhãn câu hỏi và lọc đề",
																												style: TextStyle(
																													color: Color(0xFF7A8A96),
																													fontSize: 11,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"›",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 22,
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
																					color: Color(0xFFE0D87A),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFDF7D6),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Mức độ khó",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											width: double.infinity,
																											child: Text(
																												"4 mức: Nhận biết → Thông hiểu → Vận dụng → Vận dụng cao",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Thang đo độ khó chuẩn hóa — áp dụng khi soạn và duyệt câu hỏi",
																												style: TextStyle(
																													color: Color(0xFF7A8A96),
																													fontSize: 11,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"›",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 22,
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
																					color: Color(0xFFD4A8D4),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF6E4F6),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Loại câu hỏi & Cấu trúc đề",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Nhiều lựa chọn, đúng/sai, trả lời ngắn, tự luận",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Định nghĩa loại câu và mẫu cấu trúc đề thi dùng chung toàn hệ thống",
																												style: TextStyle(
																													color: Color(0xFF7A8A96),
																													fontSize: 11,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"›",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 22,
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
																					color: Color(0xFFB0BAD4),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFEEF1F7),
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Năm học & Kỳ thi",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"Năm học 2026 – 2027 đang hoạt động",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										Container(
																											width: double.infinity,
																											child: Text(
																												"Quản lý mốc thời gian học kỳ và các kỳ thi quan trọng trong năm",
																												style: TextStyle(
																													color: Color(0xFF7A8A96),
																													fontSize: 11,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"›",
																						style: TextStyle(
																							color: Color(0xFF0A3694),
																							fontSize: 22,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(8),
																				color: Color(0xFFF0F0F0),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(8),
																						),
																						margin: const EdgeInsets.only( right: 6),
																						width: 14,
																						height: 14,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(8),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9gkykuvd_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: Text(
																								"Danh mục dùng chung cho toàn hệ thống. Hãy kiểm tra nội dung liên quan trước khi lưu thay đổi.",
																								style: TextStyle(
																									color: Color(0xFF7A8A96),
																									fontSize: 11,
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
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 21, right: 21),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wy2akdf6_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ja6fj7qt_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lip7z4pc_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4jj3cps7_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lb14tf0r_expires_30_days.png",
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