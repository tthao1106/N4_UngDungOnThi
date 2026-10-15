import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
class CaiDat extends StatefulWidget {
	const CaiDat({super.key});
	@override
	CaiDatState createState() => CaiDatState();
}
class CaiDatState extends State<CaiDat> {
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
											padding: const EdgeInsets.only( top: 53),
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/870n2xwq_expires_30_days.png",
																			fit: BoxFit.fill,
																		),
																	),
																	Text(
																		"Cài đặt",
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
															margin: const EdgeInsets.only( bottom: 48, left: 16, right: 16),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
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
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							color: Color(0xFFFDE8EF),
																							padding: const EdgeInsets.only( top: 7, bottom: 7, left: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Tài khoản",
																										style: TextStyle(
																											color: Color(0xFFD92C67),
																											fontSize: 16,
																											fontWeight: FontWeight.bold,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 15, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/hc3m309a_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Đổi mật khẩu",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/wvtxezam_expires_30_days.png",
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
																											padding: const EdgeInsets.all(16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/eqqr8vy5_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Bảo mật tài khoản",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/uyqnympm_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 17, bottom: 17, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3wqxhb5q_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Quản lý thông báo",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5h7jzblh_expires_30_days.png",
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
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							color: Color(0xFFFDE8EF),
																							padding: const EdgeInsets.only( top: 7, bottom: 7, left: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Giao diện",
																										style: TextStyle(
																											color: Color(0xFFD92C67),
																											fontSize: 16,
																											fontWeight: FontWeight.bold,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 15),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 14, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/x6qqpgtg_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Chế độ tối",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(100),
																														),
																														width: 42,
																														height: 24,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(100),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/y0wwbem7_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																											padding: const EdgeInsets.all(16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1cy3o34y_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Chủ đề màu",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/eol1ayo0_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 18, bottom: 18, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 18),
																														child: Text(
																															"Aa",
																															style: TextStyle(
																																color: Color(0xFF172B4D),
																																fontSize: 16,
																															),
																														),
																													),
																													Text(
																														"Cỡ chữ",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/9yefy5qg_expires_30_days.png",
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
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							color: Color(0xFFFDE8EF),
																							padding: const EdgeInsets.only( top: 7, bottom: 7, left: 16),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Dữ liệu và lưu trữ",
																										style: TextStyle(
																											color: Color(0xFFD92C67),
																											fontSize: 16,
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
																											padding: const EdgeInsets.all(16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/hq2g21yn_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Sao lưu dữ liệu",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/h63e8u5m_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( top: 17, bottom: 17, left: 16, right: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 14),
																														width: 22,
																														height: 22,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/76o28b6w_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Xóa dữ liệu cache",
																														style: TextStyle(
																															color: Color(0xFF17233C),
																															fontSize: 15,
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/51ruempb_expires_30_days.png",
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