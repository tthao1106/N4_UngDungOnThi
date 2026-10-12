import 'package:flutter/material.dart';
class CaiDatThongBao extends StatefulWidget {
	const CaiDatThongBao({super.key});
	@override
	CaiDatThongBaoState createState() => CaiDatThongBaoState();
}
class CaiDatThongBaoState extends State<CaiDatThongBao> {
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
															padding: const EdgeInsets.only( top: 26, bottom: 26, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 18),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						width: 36,
																						height: 40,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/178h1jzk_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						margin: const EdgeInsets.only( top: 6),
																						child: Text(
																							"Cài đặt thông báo",
																							style: TextStyle(
																								color: Color(0xFF16202E),
																								fontSize: 22,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						width: 36,
																						height: 40,
																						child: SizedBox(),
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(16),
																								color: Color(0xFFEDF3FC),
																							),
																							padding: const EdgeInsets.all(14),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(100),
																										),
																										margin: const EdgeInsets.only( right: 12),
																										width: 44,
																										height: 44,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(100),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/1fpaycuu_expires_30_days.png",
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
																															margin: const EdgeInsets.only( bottom: 5),
																															child: Text(
																																"Quản lý thông báo",
																																style: TextStyle(
																																	color: Color(0xFF16202E),
																																	fontSize: 18,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															width: double.infinity,
																															child: Text(
																																"Tùy chỉnh loại thông báo bạn muốn nhận từ ứng dụng.",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 14,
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
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Bật/Tắt thông báo",
																											style: TextStyle(
																												color: Color(0xFF16202E),
																												fontSize: 18,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																												color: Color(0xFFFFFFFF),
																												boxShadow: [
																													BoxShadow(
																														color: Color(0x0F233C64),
																														blurRadius: 14,
																														offset: Offset(0, 3),
																													),
																												],
																											),
																											padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																											width: double.infinity,
																											child: Row(
																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																												children: [
																													Text(
																														"Cho phép thông báo",
																														style: TextStyle(
																															color: Color(0xFF16202E),
																															fontSize: 16,
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(100),
																														),
																														width: 40,
																														height: 24,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(100),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6n2rt5pe_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Loại thông báo",
																											style: TextStyle(
																												color: Color(0xFF16202E),
																												fontSize: 18,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																												color: Color(0xFFFFFFFF),
																												boxShadow: [
																													BoxShadow(
																														color: Color(0x0F233C64),
																														blurRadius: 14,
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
																															padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(11),
																																		),
																																		margin: const EdgeInsets.only( right: 10),
																																		width: 32,
																																		height: 32,
																																		child: ClipRRect(
																																			borderRadius: BorderRadius.circular(11),
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/y0xcds5s_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		)
																																	),
																																	Expanded(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( right: 10),
																																				width: double.infinity,
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						Container(
																																							margin: const EdgeInsets.only( bottom: 2),
																																							child: Text(
																																								"Nhắc lịch học",
																																								style: TextStyle(
																																									color: Color(0xFF16202E),
																																									fontSize: 16,
																																								),
																																							),
																																						),
																																						Container(
																																							width: double.infinity,
																																							child: Text(
																																								"Thông báo về lịch học, nhắc nhở sắp diễn ra",
																																								style: TextStyle(
																																									color: Color(0xFF5B6472),
																																									fontSize: 14,
																																								),
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																	),
																																	Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(100),
																																		),
																																		width: 40,
																																		height: 24,
																																		child: ClipRRect(
																																			borderRadius: BorderRadius.circular(100),
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ma7wiv3r_expires_30_days.png",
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
																															padding: const EdgeInsets.only( bottom: 13),
																															width: double.infinity,
																															child: Column(
																																children: [
																																	Container(
																																		color: Color(0xFFEEF1F6),
																																		margin: const EdgeInsets.only( bottom: 11),
																																		width: 244,
																																		height: 1,
																																		child: SizedBox(),
																																	),
																																	IntrinsicHeight(
																																		child: Container(
																																			margin: const EdgeInsets.symmetric(horizontal: 12),
																																			width: double.infinity,
																																			child: Row(
																																				children: [
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(11),
																																						),
																																						margin: const EdgeInsets.only( right: 10),
																																						width: 32,
																																						height: 32,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(11),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/2pkndhzs_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						)
																																					),
																																					Expanded(
																																						child: IntrinsicHeight(
																																							child: Container(
																																								margin: const EdgeInsets.only( right: 10),
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.start,
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( bottom: 2),
																																											child: Text(
																																												"Bài tập mới",
																																												style: TextStyle(
																																													color: Color(0xFF16202E),
																																													fontSize: 16,
																																												),
																																											),
																																										),
																																										Text(
																																											"Thông báo khi có bài tập mới",
																																											style: TextStyle(
																																												color: Color(0xFF5B6472),
																																												fontSize: 14,
																																											),
																																										),
																																									]
																																								),
																																							),
																																						),
																																					),
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(100),
																																						),
																																						width: 40,
																																						height: 24,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(100),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5urlj87n_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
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
																													IntrinsicHeight(
																														child: Container(
																															padding: const EdgeInsets.only( bottom: 13),
																															width: double.infinity,
																															child: Column(
																																children: [
																																	Container(
																																		color: Color(0xFFEEF1F6),
																																		margin: const EdgeInsets.only( bottom: 11),
																																		width: 244,
																																		height: 1,
																																		child: SizedBox(),
																																	),
																																	IntrinsicHeight(
																																		child: Container(
																																			margin: const EdgeInsets.symmetric(horizontal: 12),
																																			width: double.infinity,
																																			child: Row(
																																				children: [
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(11),
																																						),
																																						margin: const EdgeInsets.only( right: 10),
																																						width: 32,
																																						height: 32,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(11),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fq58w8da_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						)
																																					),
																																					Expanded(
																																						child: IntrinsicHeight(
																																							child: Container(
																																								margin: const EdgeInsets.only( right: 10),
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.start,
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( bottom: 2),
																																											child: Text(
																																												"Kết quả làm bài",
																																												style: TextStyle(
																																													color: Color(0xFF16202E),
																																													fontSize: 16,
																																												),
																																											),
																																										),
																																										Container(
																																											width: double.infinity,
																																											child: Text(
																																												"Thông báo điểm số và kết quả",
																																												style: TextStyle(
																																													color: Color(0xFF5B6472),
																																													fontSize: 14,
																																												),
																																											),
																																										),
																																									]
																																								),
																																							),
																																						),
																																					),
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(100),
																																						),
																																						width: 40,
																																						height: 24,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(100),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/n1yuemrw_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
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
																													IntrinsicHeight(
																														child: Container(
																															padding: const EdgeInsets.only( bottom: 13),
																															width: double.infinity,
																															child: Column(
																																children: [
																																	Container(
																																		color: Color(0xFFEEF1F6),
																																		margin: const EdgeInsets.only( bottom: 11),
																																		width: 244,
																																		height: 1,
																																		child: SizedBox(),
																																	),
																																	IntrinsicHeight(
																																		child: Container(
																																			margin: const EdgeInsets.symmetric(horizontal: 12),
																																			width: double.infinity,
																																			child: Row(
																																				children: [
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(11),
																																						),
																																						margin: const EdgeInsets.only( right: 10),
																																						width: 32,
																																						height: 32,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(11),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/78mmzpg5_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						)
																																					),
																																					Expanded(
																																						child: IntrinsicHeight(
																																							child: Container(
																																								margin: const EdgeInsets.only( right: 10),
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.start,
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( bottom: 2),
																																											child: Text(
																																												"Nhắc ôn tập",
																																												style: TextStyle(
																																													color: Color(0xFF16202E),
																																													fontSize: 16,
																																												),
																																											),
																																										),
																																										Text(
																																											"Nhắc nhở ôn lại các câu sai",
																																											style: TextStyle(
																																												color: Color(0xFF5B6472),
																																												fontSize: 14,
																																											),
																																										),
																																									]
																																								),
																																							),
																																						),
																																					),
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(100),
																																						),
																																						width: 40,
																																						height: 24,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(100),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zquxzwns_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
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
																													IntrinsicHeight(
																														child: Container(
																															padding: const EdgeInsets.only( bottom: 13),
																															width: double.infinity,
																															child: Column(
																																children: [
																																	Container(
																																		color: Color(0xFFEEF1F6),
																																		margin: const EdgeInsets.only( bottom: 11),
																																		width: 244,
																																		height: 1,
																																		child: SizedBox(),
																																	),
																																	IntrinsicHeight(
																																		child: Container(
																																			margin: const EdgeInsets.symmetric(horizontal: 12),
																																			width: double.infinity,
																																			child: Row(
																																				children: [
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(11),
																																						),
																																						margin: const EdgeInsets.only( right: 10),
																																						width: 32,
																																						height: 32,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(11),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zupi3sv8_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						)
																																					),
																																					Expanded(
																																						child: IntrinsicHeight(
																																							child: Container(
																																								margin: const EdgeInsets.only( right: 10),
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.start,
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( bottom: 2),
																																											child: Text(
																																												"Tài liệu mới",
																																												style: TextStyle(
																																													color: Color(0xFF16202E),
																																													fontSize: 16,
																																												),
																																											),
																																										),
																																										Text(
																																											"Thông báo khi có tài liệu mới",
																																											style: TextStyle(
																																												color: Color(0xFF5B6472),
																																												fontSize: 14,
																																											),
																																										),
																																									]
																																								),
																																							),
																																						),
																																					),
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(100),
																																						),
																																						width: 40,
																																						height: 24,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(100),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/wrgr9s9n_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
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
																													IntrinsicHeight(
																														child: Container(
																															padding: const EdgeInsets.only( bottom: 8),
																															width: double.infinity,
																															child: Column(
																																children: [
																																	Container(
																																		color: Color(0xFFEEF1F6),
																																		margin: const EdgeInsets.only( bottom: 7),
																																		width: 244,
																																		height: 1,
																																		child: SizedBox(),
																																	),
																																	IntrinsicHeight(
																																		child: Container(
																																			margin: const EdgeInsets.symmetric(horizontal: 12),
																																			width: double.infinity,
																																			child: Row(
																																				children: [
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(11),
																																						),
																																						margin: const EdgeInsets.only( right: 10),
																																						width: 32,
																																						height: 32,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(11),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/mswfgrtv_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						)
																																					),
																																					Expanded(
																																						child: IntrinsicHeight(
																																							child: Container(
																																								margin: const EdgeInsets.only( right: 10),
																																								width: double.infinity,
																																								child: Column(
																																									crossAxisAlignment: CrossAxisAlignment.start,
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( bottom: 2),
																																											child: Text(
																																												"Chế độ tập trung",
																																												style: TextStyle(
																																													color: Color(0xFF16202E),
																																													fontSize: 16,
																																												),
																																											),
																																										),
																																										Container(
																																											width: double.infinity,
																																											child: Text(
																																												"Thông báo nhắc nhở và kết quả tập trung",
																																												style: TextStyle(
																																													color: Color(0xFF5B6472),
																																													fontSize: 14,
																																												),
																																											),
																																										),
																																									]
																																								),
																																							),
																																						),
																																					),
																																					Container(
																																						decoration: BoxDecoration(
																																							borderRadius: BorderRadius.circular(100),
																																						),
																																						width: 40,
																																						height: 24,
																																						child: ClipRRect(
																																							borderRadius: BorderRadius.circular(100),
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/viqn9hko_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8),
																										child: Text(
																											"Thời gian nhận thông báo",
																											style: TextStyle(
																												color: Color(0xFF16202E),
																												fontSize: 18,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																												color: Color(0xFFFFFFFF),
																												boxShadow: [
																													BoxShadow(
																														color: Color(0x0F233C64),
																														blurRadius: 14,
																														offset: Offset(0, 3),
																													),
																												],
																											),
																											padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(11),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 32,
																														height: 32,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(11),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/tyjg9166_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 4),
																																			child: Text(
																																				"Thời gian nhận thông báo",
																																				style: TextStyle(
																																					color: Color(0xFF16202E),
																																					fontSize: 16,
																																				),
																																			),
																																		),
																																		Text(
																																			"Từ 07:00 đến 22:00",
																																			style: TextStyle(
																																				color: Color(0xFF5B6472),
																																				fontSize: 14,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(16),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(16),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/2bnxpf06_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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