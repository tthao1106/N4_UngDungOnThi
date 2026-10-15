import 'package:flutter/material.dart';
class ChinhSuaThongTinCaNhan extends StatefulWidget {
	const ChinhSuaThongTinCaNhan({super.key});
	@override
	ChinhSuaThongTinCaNhanState createState() => ChinhSuaThongTinCaNhanState();
}
class ChinhSuaThongTinCaNhanState extends State<ChinhSuaThongTinCaNhan> {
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
															padding: const EdgeInsets.symmetric(vertical: 52),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 35, left: 14, right: 46),
																				width: double.infinity,
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 7),
																							width: 24,
																							height: 24,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xhs2d8ds_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Chỉnh sửa thông tin cá nhân",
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
																			margin: const EdgeInsets.only( bottom: 71, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( bottom: 18),
																							margin: const EdgeInsets.only( bottom: 20),
																							width: double.infinity,
																							child: Column(
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 10),
																										width: 86,
																										height: 86,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/wlnyb4au_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										width: 136,
																										child: Text(
																											"Đổi ảnh đại diện",
																											style: TextStyle(
																												color: Color(0xFF667085),
																												fontSize: 18,
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( bottom: 19),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 6),
																														child: Text(
																															"Họ và tên",
																															style: TextStyle(
																																color: Color(0xFF667085),
																																fontSize: 15,
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														height: 38,
																														width: double.infinity,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/zd5yupho_expires_30_days.png",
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
																											margin: const EdgeInsets.only( bottom: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 6),
																														child: Text(
																															"MSSV",
																															style: TextStyle(
																																color: Color(0xFF667085),
																																fontSize: 15,
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														height: 38,
																														width: double.infinity,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/45qsay7s_expires_30_days.png",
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
																											margin: const EdgeInsets.only( bottom: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 6),
																														child: Text(
																															"Lớp",
																															style: TextStyle(
																																color: Color(0xFF667085),
																																fontSize: 15,
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														height: 38,
																														width: double.infinity,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/bscmil60_expires_30_days.png",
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
																											margin: const EdgeInsets.only( bottom: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 6),
																														child: Text(
																															"Trường",
																															style: TextStyle(
																																color: Color(0xFF667085),
																																fontSize: 15,
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														height: 38,
																														width: double.infinity,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/r6kweri9_expires_30_days.png",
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
																											margin: const EdgeInsets.only( bottom: 13),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 6),
																														child: Text(
																															"Email",
																															style: TextStyle(
																																color: Color(0xFF667085),
																																fontSize: 15,
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														height: 38,
																														width: double.infinity,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5b0ykf3x_expires_30_days.png",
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
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 6),
																														child: Text(
																															"Số điện thoại",
																															style: TextStyle(
																																color: Color(0xFF667085),
																																fontSize: 15,
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														height: 38,
																														width: double.infinity,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/688652i9_expires_30_days.png",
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
																	InkWell(
																		onTap: () => Navigator.pop(context),
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(8),
																					color: Color(0xFFFF3B7D),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 11),
																				margin: const EdgeInsets.symmetric(horizontal: 19),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Lưu thay đổi",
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