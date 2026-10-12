import 'package:flutter/material.dart';
class ThongKeBaoCaoSanSang extends StatefulWidget {
	const ThongKeBaoCaoSanSang({super.key});
	@override
	ThongKeBaoCaoSanSangState createState() => ThongKeBaoCaoSanSangState();
}
class ThongKeBaoCaoSanSangState extends State<ThongKeBaoCaoSanSang> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/g3jecr7f_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Báo cáo sẵn sàng",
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
																			padding: const EdgeInsets.only( top: 14, bottom: 14, left: 15, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 18),
																							width: double.infinity,
																							child: Column(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(16777200),
																										),
																										margin: const EdgeInsets.only( bottom: 10),
																										width: 64,
																										height: 64,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(16777200),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/j8bp5xo5_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 10),
																										child: Text(
																											"Báo cáo đã được tạo",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 22,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										width: 186,
																										child: Text(
																											"Báo cáo thống kê đã sẵn sàng.\nBạn có thể tải tệp về thiết bị.",
																											style: TextStyle(
																												color: Color(0xFF6C7C89),
																												fontSize: 13,
																											),
																											textAlign: TextAlign.center,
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
																							padding: const EdgeInsets.only( top: 16, bottom: 16, right: 16),
																							margin: const EdgeInsets.only( bottom: 18),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 14, left: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 48,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/e947ep16_expires_30_days.png",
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
																																			margin: const EdgeInsets.only( bottom: 4),
																																			child: Text(
																																				"Thống kê toàn hệ thống",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"PDF • 12 trang • 1,8 MB",
																																			style: TextStyle(
																																				color: Color(0xFF6C7C89),
																																				fontSize: 12,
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
																										color: Color(0xFFDDE5EB),
																										margin: const EdgeInsets.only( bottom: 14, left: 16),
																										height: 1,
																										width: double.infinity,
																										child: SizedBox(),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 14, left: 16),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 46),
																														child: Text(
																															"Thời gian",
																															style: TextStyle(
																																color: Color(0xFF6C7C89),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 160,
																														child: Text(
																															"30 ngày gần nhất\n09/09/2026 – 08/10/2026",
																															style: TextStyle(
																																color: Color(0xFF072C56),
																																fontSize: 13,
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 14, left: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 33),
																														child: Text(
																															"Trường học",
																															style: TextStyle(
																																color: Color(0xFF6C7C89),
																																fontSize: 12,
																															),
																														),
																													),
																													Text(
																														"Tất cả trường",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 13,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 14, left: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 49),
																														child: Text(
																															"Môn học",
																															style: TextStyle(
																																color: Color(0xFF6C7C89),
																																fontSize: 12,
																															),
																														),
																													),
																													Text(
																														"Tất cả môn học",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 13,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 14, left: 16),
																											width: double.infinity,
																											child: Row(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 47),
																														child: Text(
																															"Nội dung",
																															style: TextStyle(
																																color: Color(0xFF6C7C89),
																																fontSize: 12,
																															),
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: Text(
																																"Tổng quan, Trường học, Tài khoản, Nội dung, Học tập, Hệ thống",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																									Container(
																										color: Color(0xFFDDE5EB),
																										margin: const EdgeInsets.only( bottom: 14, left: 16),
																										height: 1,
																										width: double.infinity,
																										child: SizedBox(),
																									),
																									Container(
																										margin: const EdgeInsets.only( left: 16),
																										child: Text(
																											"Tạo lúc 09:41 • 08/10/2026",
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFD9F0F4),
																							),
																							padding: const EdgeInsets.all(12),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(10),
																										),
																										margin: const EdgeInsets.only( right: 10),
																										width: 18,
																										height: 18,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(10),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/q114r6k6_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"Báo cáo chứa dữ liệu quản trị. Chỉ chia sẻ với người được cấp quyền.",
																												style: TextStyle(
																													color: Color(0xFF344B60),
																													fontSize: 12,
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
																			padding: const EdgeInsets.only( top: 10, bottom: 10, left: 15, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(12),
																									color: Color(0xFF0B86D7),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								margin: const EdgeInsets.only( bottom: 8),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sq8fp4d5_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Tải báo cáo PDF",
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
																					InkWell(
																						onTap: () { print('Pressed'); },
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
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Quay lại thống kê",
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
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ck0m9il5_expires_30_days.png",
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
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9ruyl6f0_expires_30_days.png",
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
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/j24xiie4_expires_30_days.png",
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
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/bzxbn4mc_expires_30_days.png",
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
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/779skoo3_expires_30_days.png",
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