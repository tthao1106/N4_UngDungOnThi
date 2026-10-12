import 'package:flutter/material.dart';
class TaiKhoanIPhone131415 extends StatefulWidget {
	const TaiKhoanIPhone131415({super.key});
	@override
	TaiKhoanIPhone131415State createState() => TaiKhoanIPhone131415State();
}
class TaiKhoanIPhone131415State extends State<TaiKhoanIPhone131415> {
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
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															padding: const EdgeInsets.only( top: 44),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 38),
																		width: 268,
																		child: Text(
																			"Vui lòng chọn tài khoản bạn muốn thêm",
																			style: TextStyle(
																				color: Color(0xFF0D9046),
																				fontSize: 24,
																				fontWeight: FontWeight.bold,
																			),
																			textAlign: TextAlign.center,
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF17AD5D),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 16),
																			margin: const EdgeInsets.only( bottom: 23, left: 23, right: 23),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 25, right: 14),
																						width: 45,
																						height: 45,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/n4iijnyj_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 7, right: 76),
																										child: Text(
																											"Giáo viên",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 20,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Tạo tài khoản giáo viên",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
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
																				border: Border.all(
																					color: Color(0xFF17AD5D),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 15),
																			margin: const EdgeInsets.only( bottom: 23, left: 23, right: 23),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 22, right: 12),
																						width: 50,
																						height: 50,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4kx6rqnc_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 7, right: 83),
																										child: Text(
																											"Học sinh",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 20,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Liên kết với trường học",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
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
																				border: Border.all(
																					color: Color(0xFF17AD5D),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 16),
																			margin: const EdgeInsets.only( bottom: 42, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 21, right: 13),
																						width: 50,
																						height: 50,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6fdr6poa_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 7),
																										child: Text(
																											"Quản trị viên",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 20,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"Quản lý hệ thống",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(10),
																					color: Color(0xFFCFB2B2),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 10),
																				margin: const EdgeInsets.only( bottom: 48, left: 30, right: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Hủy",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 20,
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