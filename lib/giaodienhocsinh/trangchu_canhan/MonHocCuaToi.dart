import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
class MonHocCuaToi extends StatefulWidget {
	const MonHocCuaToi({super.key});
	@override
	MonHocCuaToiState createState() => MonHocCuaToiState();
}
class MonHocCuaToiState extends State<MonHocCuaToi> {
	bool _showCompleted = false;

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
																			margin: const EdgeInsets.only( bottom: 33, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					StudentBackButton(
																						icon: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/i54fgvbx_expires_30_days.png",
																							fit: BoxFit.fill,
																						),
																					),
																					Text(
																						"Môn học của tôi",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/c8alyqcg_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 156, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 25),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () => setState(() => _showCompleted = false),
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: _showCompleted
																															? Color(0xFFF1F2F6)
																															: Color(0xFFFF3B7D),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 9),
																													margin: const EdgeInsets.only( right: 8),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Đang học",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
																																	fontSize: 17,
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
																											onTap: () => setState(() => _showCompleted = true),
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(8),
																														color: _showCompleted
																															? Color(0xFFFF3B7D)
																															: Color(0xFFF1F2F6),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 9),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Đã hoàn thành",
																																style: TextStyle(
																																	color: _showCompleted
																																		? Color(0xFFFFFFFF)
																																		: Color(0xFF667085),
																																	fontSize: 17,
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
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 11, bottom: 11, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/yuxa80vg_expires_30_days.png",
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
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 5),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Toán học",
																																							style: TextStyle(
																																								color: Color(0xFF17233C),
																																								fontSize: 16,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																						Container(
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xqt30k0l_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"3/5 nhiệm vụ",
																																				style: TextStyle(
																																					color: Color(0xFF667085),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(999),
																																										color: Color(0xFFEEF0F4),
																																									),
																																									margin: const EdgeInsets.only( right: 18),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(999),
																																													color: Color(0xFF4385EF),
																																												),
																																												width: 134,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"60%",
																																							style: TextStyle(
																																								color: Color(0xFF4385EF),
																																								fontSize: 13,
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
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 11, bottom: 11, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4dsydyzf_expires_30_days.png",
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
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 5),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Vật lý",
																																							style: TextStyle(
																																								color: Color(0xFF17233C),
																																								fontSize: 16,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																						Container(
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/mhigjfp7_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"4/6 nhiệm vụ",
																																				style: TextStyle(
																																					color: Color(0xFF667085),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(999),
																																										color: Color(0xFFEEF0F4),
																																									),
																																									margin: const EdgeInsets.only( right: 19),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(999),
																																													color: Color(0xFFFF3B7D),
																																												),
																																												width: 150,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"67%",
																																							style: TextStyle(
																																								color: Color(0xFFFF3B7D),
																																								fontSize: 13,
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
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 11, bottom: 11, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3ekc8kvt_expires_30_days.png",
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
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 5),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Hóa học",
																																							style: TextStyle(
																																								color: Color(0xFF17233C),
																																								fontSize: 16,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																						Container(
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4oyxh5vu_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"2/5 nhiệm vụ",
																																				style: TextStyle(
																																					color: Color(0xFF667085),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(999),
																																										color: Color(0xFFEEF0F4),
																																									),
																																									margin: const EdgeInsets.only( right: 17),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(999),
																																													color: Color(0xFFF29A45),
																																												),
																																												width: 90,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"40%",
																																							style: TextStyle(
																																								color: Color(0xFFF29A45),
																																								fontSize: 13,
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
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 11, bottom: 11, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ayzu9x6o_expires_30_days.png",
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
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 5),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Tin học",
																																							style: TextStyle(
																																								color: Color(0xFF17233C),
																																								fontSize: 16,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																						Container(
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0npl6lll_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"5/8 nhiệm vụ",
																																				style: TextStyle(
																																					color: Color(0xFF667085),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(999),
																																										color: Color(0xFFEEF0F4),
																																									),
																																									margin: const EdgeInsets.only( right: 17),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(999),
																																													color: Color(0xFF9563E8),
																																												),
																																												width: 141,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"63%",
																																							style: TextStyle(
																																								color: Color(0xFF9563E8),
																																								fontSize: 13,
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
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 11, bottom: 11, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 16),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0jdwjfya_expires_30_days.png",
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
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 5),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Tiếng Anh",
																																							style: TextStyle(
																																								color: Color(0xFF17233C),
																																								fontSize: 16,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																						Container(
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/gifh3so9_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"3/5 nhiệm vụ",
																																				style: TextStyle(
																																					color: Color(0xFF667085),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(999),
																																										color: Color(0xFFEEF0F4),
																																									),
																																									margin: const EdgeInsets.only( right: 18),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(999),
																																													color: Color(0xFF25B4B0),
																																												),
																																												width: 134,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"60%",
																																							style: TextStyle(
																																								color: Color(0xFF25B4B0),
																																								fontSize: 13,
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
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 11, bottom: 11, left: 12, right: 12),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														margin: const EdgeInsets.only( right: 12),
																														width: 44,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/aj53p3fg_expires_30_days.png",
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
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( bottom: 5),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Sinh học",
																																							style: TextStyle(
																																								color: Color(0xFF17233C),
																																								fontSize: 16,
																																								fontWeight: FontWeight.bold,
																																							),
																																						),
																																						Container(
																																							width: 14,
																																							height: 14,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/csbwkuxs_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"1/4 nhiệm vụ",
																																				style: TextStyle(
																																					color: Color(0xFF667085),
																																					fontSize: 13,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(999),
																																										color: Color(0xFFEEF0F4),
																																									),
																																									margin: const EdgeInsets.only( right: 19),
																																									width: double.infinity,
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											Container(
																																												decoration: BoxDecoration(
																																													borderRadius: BorderRadius.circular(999),
																																													color: Color(0xFF58AF69),
																																												),
																																												width: 56,
																																												height: 4,
																																												child: SizedBox(),
																																											),
																																										]
																																									),
																																								),
																																							),
																																						),
																																						Text(
																																							"25%",
																																							style: TextStyle(
																																								color: Color(0xFF58AF69),
																																								fontSize: 13,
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