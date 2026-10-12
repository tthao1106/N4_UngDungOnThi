import 'package:flutter/material.dart';
class ThongKe05NoiDung extends StatefulWidget {
	const ThongKe05NoiDung({super.key});
	@override
	ThongKe05NoiDungState createState() => ThongKe05NoiDungState();
}
class ThongKe05NoiDungState extends State<ThongKe05NoiDung> {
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/pegqebdr_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Thống kê hệ thống",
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
															margin: const EdgeInsets.only( bottom: 66, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( bottom: 2),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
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
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tổng quan",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Trường học",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tài khoản",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () { print('Pressed'); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFF0D99FF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Nội dung",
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Học tập",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Hệ thống",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 12,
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
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"18.000",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"Câu hỏi",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFF6E4F6),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"42",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"Đề thi / ôn",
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
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFD9F0F4),
																								),
																								padding: const EdgeInsets.only( top: 12, bottom: 12, left: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: Text(
																												"203",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Tài liệu",
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x4D000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 5, bottom: 5, left: 13, right: 13),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 6),
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/orxj1aes_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"8 đề mẫu chưa duyệt",
																						style: TextStyle(
																							color: Color(0xFFB41F1F),
																							fontSize: 15,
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
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kp78h9y5_expires_30_days.png",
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
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(14),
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
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Câu hỏi theo môn",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 14,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"9 môn học",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 11,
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
																									Text(
																										"Toán",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 12,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										color: Color(0xFF0D99FF),
																										margin: const EdgeInsets.only( right: 8),
																										width: 190,
																										height: 10,
																										child: SizedBox(),
																									),
																									Text(
																										"3.200",
																										style: TextStyle(
																											color: Color(0xFF072C56),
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 27),
																										child: Text(
																											"Tiếng Anh",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 12,
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFEEF1F7),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															color: Color(0xFF0D99FF),
																															width: 166,
																															height: 10,
																															child: SizedBox(),
																														),
																													]
																												),
																											),
																										),
																									),
																									Text(
																										"2.800",
																										style: TextStyle(
																											color: Color(0xFF072C56),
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Text(
																										"Vật lí",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 12,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFEEF1F7),
																												),
																												padding: const EdgeInsets.only( right: 65),
																												margin: const EdgeInsets.only( right: 8),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															color: Color(0xFF0D99FF),
																															width: 125,
																															height: 10,
																															child: SizedBox(),
																														),
																													]
																												),
																											),
																										),
																									),
																									Text(
																										"2.100",
																										style: TextStyle(
																											color: Color(0xFF072C56),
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
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 37),
																										child: Text(
																											"Hóa học",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 12,
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFEEF1F7),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															color: Color(0xFF0D99FF),
																															width: 137,
																															height: 10,
																															child: SizedBox(),
																														),
																													]
																												),
																											),
																										),
																									),
																									Text(
																										"2.300",
																										style: TextStyle(
																											color: Color(0xFF072C56),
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
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 35),
																										child: Text(
																											"Sinh học",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 12,
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFEEF1F7),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															color: Color(0xFF0D99FF),
																															width: 113,
																															height: 10,
																															child: SizedBox(),
																														),
																													]
																												),
																											),
																										),
																									),
																									Text(
																										"1.900",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 12,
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
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(14),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Câu hỏi theo loại",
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 14),
																										width: 100,
																										height: 100,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d2cn0jvl_expires_30_days.png",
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
																														IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 7),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ygwkh8ks_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Nhiều lựa chọn",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"56%",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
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
																																margin: const EdgeInsets.only( bottom: 7),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/iwhr6c9s_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Đúng sai",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"22%",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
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
																																margin: const EdgeInsets.only( bottom: 7),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/pgd4y0vg_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Trả lời ngắn",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"14%",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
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
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vx7tdx0a_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Ngữ văn",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"8%",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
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
																			padding: const EdgeInsets.all(14),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Theo độ khó",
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
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(7),
																							),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											color: Color(0xFF168763),
																											height: 14,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Expanded(
																										child: Container(
																											color: Color(0xFF0D99FF),
																											height: 14,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										color: Color(0xFFE0A100),
																										width: 83,
																										height: 14,
																										child: SizedBox(),
																									),
																									Container(
																										color: Color(0xFFC0392B),
																										width: 33,
																										height: 14,
																										child: SizedBox(),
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
																										child: Container(
																											margin: const EdgeInsets.only( right: 27),
																											width: double.infinity,
																											child: Text(
																												"Nhận biết 30%",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 10,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 26),
																											width: double.infinity,
																											child: Text(
																												"Thông hiểu 35%",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 10,
																												),
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 26),
																											width: double.infinity,
																											child: Text(
																												"Vận dụng 25%",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 10,
																												),
																											),
																										),
																									),
																									Text(
																										"VDC 10%",
																										style: TextStyle(
																											color: Color(0xFF4A5B6B),
																											fontSize: 10,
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
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 22, right: 22),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gangn65x_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/k22w7okn_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uhffe1mh_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7j5iqoee_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/exfkz5bs_expires_30_days.png",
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