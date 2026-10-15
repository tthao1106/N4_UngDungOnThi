import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
class TroGiupPhanHoi extends StatefulWidget {
	const TroGiupPhanHoi({super.key});
	@override
	TroGiupPhanHoiState createState() => TroGiupPhanHoiState();
}
class TroGiupPhanHoiState extends State<TroGiupPhanHoi> {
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
															padding: const EdgeInsets.only( top: 53),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 43, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					StudentBackButton(
																						icon: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3swdjdgf_expires_30_days.png",
																							fit: BoxFit.fill,
																						),
																					),
																					Text(
																						"Trợ giúp & Phản hồi",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: SizedBox(),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(14),
																				color: Color(0xFFFFFFFF),
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x0817233C),
																						blurRadius: 12,
																						offset: Offset(0, 3),
																					),
																				],
																			),
																			margin: const EdgeInsets.only( bottom: 324, left: 16, right: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 28),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 27, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 24,
																														height: 24,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/jvkoaq62_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Câu hỏi thường gặp (FAQ)",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 19,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/w9813d95_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.end,
																												children: [
																													Container(
																														color: Color(0xFFE9EDF2),
																														margin: const EdgeInsets.only( right: 16),
																														width: 290,
																														height: 1,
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
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 28),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 27, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 24,
																														height: 24,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/154419l9_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Gửi phản hồi",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 19,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1i8cu146_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.end,
																												children: [
																													Container(
																														color: Color(0xFFE9EDF2),
																														margin: const EdgeInsets.only( right: 16),
																														width: 290,
																														height: 1,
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
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 28),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 27, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 24,
																														height: 24,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/mcpu2aps_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Liên hệ hỗ trợ",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 19,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/jz9elvee_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.end,
																												children: [
																													Container(
																														color: Color(0xFFE9EDF2),
																														margin: const EdgeInsets.only( right: 16),
																														width: 290,
																														height: 1,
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 28, bottom: 28, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 24,
																														height: 24,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0on37h5i_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Giới thiệu ứng dụng",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 19,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/sunf9560_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 29, bottom: 29, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 24,
																														height: 24,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/kemgmb45_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Đánh giá ứng dụng",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 19,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/oty3xdfi_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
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