import 'package:flutter/material.dart';
class TaiLieu05ChiTietTaiLieu extends StatefulWidget {
	const TaiLieu05ChiTietTaiLieu({super.key});
	@override
	TaiLieu05ChiTietTaiLieuState createState() => TaiLieu05ChiTietTaiLieuState();
}
class TaiLieu05ChiTietTaiLieuState extends State<TaiLieu05ChiTietTaiLieu> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/97jpvx73_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Chi tiết tài liệu",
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
															margin: const EdgeInsets.only( bottom: 203, left: 15, right: 15),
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
																			padding: const EdgeInsets.symmetric(vertical: 42),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"📄",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 44,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"Tóm tắt lý thuyết hàm số.pdf",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 13,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"12 trang • 3,4 MB",
																						style: TextStyle(
																							color: Color(0xFF4A5B6B),
																							fontSize: 11,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Tóm tắt lý thuyết hàm số",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 17,
																				fontWeight: FontWeight.bold,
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
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Môn học",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"Toán",
																										style: TextStyle(
																											color: Color(0xFF000000),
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
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Chuyên đề",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"Hàm số và đồ thị",
																										style: TextStyle(
																											color: Color(0xFF000000),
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
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Loại",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"Lý thuyết",
																										style: TextStyle(
																											color: Color(0xFF000000),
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
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Người đăng",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"Nguyễn Quản Trị",
																										style: TextStyle(
																											color: Color(0xFF000000),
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
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Cập nhật",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"05/09/2026",
																										style: TextStyle(
																											color: Color(0xFF000000),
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
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Lượt xem",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 13,
																										),
																									),
																									Text(
																										"1.248",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(15),
																										color: Color(0xFF0D99FF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 14),
																									margin: const EdgeInsets.only( right: 10),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Chỉnh sửa",
																												style: TextStyle(
																													color: Color(0xFFFFFFFF),
																													fontSize: 15,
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
																										border: Border.all(
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(15),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 14),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Ẩn",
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
																						),
																					),
																				]
																			),
																		),
																	),
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFFC0392B),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xóa tài liệu",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 15,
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/88yiyuqi_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1yupl05c_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fugsh6ox_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/n6qi0feh_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ugkv3wqe_expires_30_days.png",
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