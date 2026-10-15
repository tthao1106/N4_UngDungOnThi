import 'package:flutter/material.dart';
class DangXuat extends StatefulWidget {
	const DangXuat({super.key});
	@override
	DangXuatState createState() => DangXuatState();
}
class DangXuatState extends State<DangXuat> {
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
										color: Color(0xFFFFFFFF),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																gradient: LinearGradient(
																	begin: Alignment(-1, -1),
																	end: Alignment(-1, 1),
																	colors: [
																		Color(0xFFFFFFFF),
																		Color(0xB0F3EBEB),
																	],
																),
															),
															padding: const EdgeInsets.only( top: 53, right: 16),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 71, left: 14),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 68),
																							width: 24,
																							height: 24,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tdza5e7x_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Đăng xuất",
																							style: TextStyle(
																								color: Color(0xFF16202E),
																								fontSize: 22,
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
																			margin: const EdgeInsets.only( bottom: 326, left: 16),
																			width: double.infinity,
																			child: Column(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( bottom: 69, left: 16, right: 16),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											width: 144,
																											height: 125,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/nafah8ku_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 140),
																											width: 12,
																											height: 12,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ad9l8kbc_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 24),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										width: double.infinity,
																										child: Text(
																											"Bạn có chắc chắn muốn\nđăng xuất tài khoản?",
																											style: TextStyle(
																												color: Color(0xFF17233C),
																												fontSize: 22,
																												fontWeight: FontWeight.bold,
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
																							padding: const EdgeInsets.only( top: 32),
																							margin: const EdgeInsets.symmetric(horizontal: 4),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									InkWell(
																										onTap: () {
																											Navigator.of(context).popUntil((route) => route.isFirst);
																										},
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													color: Color(0xFFFF3B7D),
																												),
																												padding: const EdgeInsets.symmetric(vertical: 20),
																												margin: const EdgeInsets.only( bottom: 12),
																												width: double.infinity,
																												child: Column(
																													children: [
																														Text(
																															"Đăng xuất",
																															style: TextStyle(
																																color: Color(0xFFFFFFFF),
																																fontSize: 20,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									InkWell(
																										onTap: () => Navigator.pop(context),
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													color: Color(0xFFF1F2F6),
																												),
																												padding: const EdgeInsets.symmetric(vertical: 20),
																												width: double.infinity,
																												child: Column(
																													children: [
																														Text(
																															"Hủy",
																															style: TextStyle(
																																color: Color(0xFF17233C),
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