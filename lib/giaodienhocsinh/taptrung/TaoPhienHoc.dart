import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/taptrung/PhienHoc.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';

class TaoPhienHoc extends StatefulWidget {
	const TaoPhienHoc({super.key});
	@override
	TaoPhienHocState createState() => TaoPhienHocState();
}
class TaoPhienHocState extends State<TaoPhienHoc> {
	int _selectedDuration = 25;
	bool _isCountdown = true;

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
											padding: const EdgeInsets.only( bottom: 23),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFFCFCFC),
															padding: const EdgeInsets.symmetric(vertical: 19),
															margin: const EdgeInsets.only( bottom: 42),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only(left: 20, right: 10),
																		child: StudentBackButton(
																			icon: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/hau68j0x_expires_30_days.png",
																			fit: BoxFit.fill,
																			),
																		),
																	),
																	Text(
																		"Tạo phiên học",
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
													Container(
														margin: const EdgeInsets.only( bottom: 8, left: 32),
														child: Text(
															"Môn học",
															style: TextStyle(
																color: Color(0xFFA8A8A8),
																fontSize: 18,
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
															padding: const EdgeInsets.only( top: 18, bottom: 18, left: 21, right: 21),
															margin: const EdgeInsets.only( bottom: 29, left: 24, right: 24),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Toán ",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 22,
																			fontWeight: FontWeight.bold,
																		),
																	),
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(10),
																		),
																		width: 16,
																		height: 16,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(10),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/slvxtc6n_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																]
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 32),
														child: Text(
															"Thời gian học",
															style: TextStyle(
																color: Color(0xFFA8A8A8),
																fontSize: 18,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 33, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 14),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () => setState(() => _selectedDuration = 15),
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: _selectedDuration == 15
																											? Color(0xFFDDF4F4)
																											: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 16),
																									margin: const EdgeInsets.only( right: 8),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"15’",
																												style: TextStyle(
																													color: Color(0xFF007979),
																													fontSize: 22,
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
																							onTap: () => setState(() => _selectedDuration = 25),
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: _selectedDuration == 25
																											? Color(0xFFDDF4F4)
																											: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"25’",
																												style: TextStyle(
																													color: Color(0xFF007979),
																													fontSize: 22,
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
																							onTap: () => setState(() => _selectedDuration = 45),
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: _selectedDuration == 45
																											? Color(0xFFDDF4F4)
																											: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 16),
																									margin: const EdgeInsets.only( right: 9),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"45’",
																												style: TextStyle(
																													color: Color(0xFF007979),
																													fontSize: 22,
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
																							onTap: () => setState(() => _selectedDuration = 60),
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: _selectedDuration == 60
																											? Color(0xFFDDF4F4)
																											: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"60’",
																												style: TextStyle(
																													color: Color(0xFF007979),
																													fontSize: 22,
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
													Container(
														margin: const EdgeInsets.only( bottom: 20, left: 32),
														child: Text(
															"Chế độ",
															style: TextStyle(
																color: Color(0xFFA8A8A8),
																fontSize: 18,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 243, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: InkWell(
																			onTap: () => setState(() => _isCountdown = true),
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0xFF007979),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(10),
																						color: _isCountdown
																							? Color(0xFFDDF4F4)
																							: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 18),
																					margin: const EdgeInsets.only( right: 9),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Đếm ngược",
																								style: TextStyle(
																									color: Color(0xFF007979),
																									fontSize: 18,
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
																			onTap: () => setState(() => _isCountdown = false),
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0xFF007979),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(10),
																						color: !_isCountdown
																							? Color(0xFFDDF4F4)
																							: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 18),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Đếm giờ",
																								style: TextStyle(
																									color: Color(0xFF007979),
																									fontSize: 18,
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
														onTap: () {
															Navigator.push(
																context,
																MaterialPageRoute(
																	builder: (context) => const PhienHoc(),
																),
															);
														},
														child: IntrinsicHeight(
															child: Container(
																decoration: BoxDecoration(
																	borderRadius: BorderRadius.circular(10),
																	color: Color(0xFF007979),
																),
																padding: const EdgeInsets.symmetric(vertical: 18),
																margin: const EdgeInsets.symmetric(horizontal: 32),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"BẮT ĐẦU",
																			style: TextStyle(
																				color: Color(0xFFFFFFFF),
																				fontSize: 18,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	]
																),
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