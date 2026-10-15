import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/ontap/TrangTracNghiem.dart';

class LoTrinhHocTap extends StatefulWidget {
	const LoTrinhHocTap({super.key});
	@override
	LoTrinhHocTapState createState() => LoTrinhHocTapState();
}
class LoTrinhHocTapState extends State<LoTrinhHocTap> {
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
										color: Color(0xFFEEF1F7),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFFCFCFC),
															padding: const EdgeInsets.symmetric(vertical: 19),
															margin: const EdgeInsets.only( bottom: 13),
															width: double.infinity,
															child: Row(
																children: [
																	InkWell(
																		onTap: () {
																			Navigator.pop(context);
																		},
																		child: Container(
																			margin: const EdgeInsets.only(left: 20, right: 10),
																			width: 24,
																			height: 24,
																			child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/4u18kgd5_expires_30_days.png",
																			fit: BoxFit.fill,
																			),
																		),
																		),
																	Text(
																		"Lộ trình học tập",
																		style: TextStyle(
																			color: Color(0xFF202124),
																			fontSize: 22,
																			fontWeight: FontWeight.bold,
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.symmetric(horizontal: 14),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFF0022AC),
																			),
																			padding: const EdgeInsets.only( top: 17, bottom: 17, left: 18, right: 30),
																			margin: const EdgeInsets.only( bottom: 14, left: 3, right: 3),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 14),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Mục tiêu điểm số",
																										style: TextStyle(
																											color: Color(0xFFBFD2F8),
																											fontSize: 15,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"D-DAY",
																										style: TextStyle(
																											color: Color(0xFFBFD2F8),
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
																							margin: const EdgeInsets.only( bottom: 49),
																							width: double.infinity,
																							child: Row(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( right: 13),
																										child: Text(
																											"27.0",
																											style: TextStyle(
																												color: Color(0xFFFFFFFF),
																												fontSize: 40,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( top: 21),
																										child: Text(
																											"/30 ",
																											style: TextStyle(
																												color: Color(0xFFFFFFFF),
																												fontSize: 19,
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
																										"D-256",
																										style: TextStyle(
																											color: Color(0xFFFFFFFF),
																											fontSize: 40,
																											fontWeight: FontWeight.bold,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 13),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Tiến độ tổng thể",
																										style: TextStyle(
																											color: Color(0xFFBFD2F8),
																											fontSize: 15,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"50%",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(6),
																						),
																						height: 10,
																						width: double.infinity,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(6),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/476sxj5i_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12, left: 3),
																		child: Text(
																			"Tiến độ theo môn",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 15,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.all(20),
																			margin: const EdgeInsets.only( right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Toán học",
																										style: TextStyle(
																											color: Color(0xFF6155F5),
																											fontSize: 17,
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
																														"Tiến độ",
																														style: TextStyle(
																															color: Color(0xFF70758A),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"20%",
																														style: TextStyle(
																															color: Color(0xFF5B67D9),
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
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5B67D9),
																														),
																														width: 59,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.all(20),
																			margin: const EdgeInsets.only( bottom: 13, left: 1, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Vật lý",
																										style: TextStyle(
																											color: Color(0xFF6155F5),
																											fontSize: 17,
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
																														"Tiến độ",
																														style: TextStyle(
																															color: Color(0xFF70758A),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"20%",
																														style: TextStyle(
																															color: Color(0xFF5B67D9),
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
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5B67D9),
																														),
																														width: 59,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFE5E7EF),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(18),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x12252B5C),
																						blurRadius: 24,
																						offset: Offset(0, 8),
																					),
																				],
																			),
																			padding: const EdgeInsets.all(20),
																			margin: const EdgeInsets.only( bottom: 45, left: 1, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Hoá học",
																										style: TextStyle(
																											color: Color(0xFF6155F5),
																											fontSize: 17,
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
																														"Tiến độ",
																														style: TextStyle(
																															color: Color(0xFF70758A),
																															fontSize: 13,
																														),
																													),
																													Text(
																														"20%",
																														style: TextStyle(
																															color: Color(0xFF5B67D9),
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
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(6),
																												color: Color(0xFFE8EAF2),
																											),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(6),
																															color: Color(0xFF5B67D9),
																														),
																														width: 59,
																														height: 10,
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
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12, left: 6),
																		child: Text(
																			"Các chuyên đề cần ôn tập",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 15,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 15),
																			margin: const EdgeInsets.only( bottom: 14, right: 17),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						margin: const EdgeInsets.only( left: 18, right: 12),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/yzhr7dbp_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 1),
																										child: Text(
																											"Toán - Hàm số và đồ thị",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 107),
																										child: Text(
																											"Hoàn thành",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 12,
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
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			margin: const EdgeInsets.only( left: 3, right: 14),
																			width: double.infinity,
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Padding(
																						padding: const EdgeInsets.symmetric(vertical: 6),
																						child: Row(
																							mainAxisAlignment: MainAxisAlignment.end,
																							children: [
																								Container(
																									margin: const EdgeInsets.only( right: 30),
																									width: 149,
																									child: Text(
																										"Toán - Tính đơn điệu của hàm số",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
																											fontWeight: FontWeight.bold,
																										),
																									),
																								),
																								InkWell(
																									onTap: () {
																										Navigator.push(
																											context,
																											MaterialPageRoute(
																												builder: (context) => const TrangTracNghiem(),
																											),
																										);
																									},
																									child: IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(12),
																													color: Color(0xFF0045D1),
																												),
																												padding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																												margin: const EdgeInsets.only( right: 22),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"Học tiếp",
																															style: TextStyle(
																																color: Color(0xFFFFFFFF),
																																fontSize: 10,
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
																					Positioned(
																						bottom: 0,
																						left: 17,
																						width: 28,
																						height: 22,
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																							),
																							width: 28,
																							height: 22,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(10),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/h98btyop_expires_30_days.png",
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