import 'package:flutter/material.dart';
class De25XoaDeThanhCong extends StatefulWidget {
	const De25XoaDeThanhCong({super.key});
	@override
	De25XoaDeThanhCongState createState() => De25XoaDeThanhCongState();
}
class De25XoaDeThanhCongState extends State<De25XoaDeThanhCong> {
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
															child: InkWell(
														key: const ValueKey('admin-exam-back'),
														onTap: () => Navigator.maybePop(context),
														child: Container(
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vfqsl67c_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Quản lý đề thi",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	]
																),
															)),
														),
													),
													IntrinsicHeight(
														child: Container(
															padding: const EdgeInsets.symmetric(vertical: 130),
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																children: [
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(48),
																						color: Color(0xFFD4E8D1),
																					),
																					padding: const EdgeInsets.only( top: 19, bottom: 19, left: 26, right: 26),
																					margin: const EdgeInsets.only( bottom: 12),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"✓",
																								style: TextStyle(
																									color: Color(0xFF168763),
																									fontSize: 48,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						]
																					),
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Đã xóa đề",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Đề đã được xóa khỏi danh sách quản lý.",
																			style: TextStyle(
																				color: Color(0xFF4A5B6B),
																				fontSize: 13,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		width: 100,
																		height: 12,
																		child: SizedBox(),
																	),
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.only( bottom: 12, left: 30, right: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Quay lại danh sách",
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
																	InkWell(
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
																				margin: const EdgeInsets.symmetric(horizontal: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Tạo đề mới",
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