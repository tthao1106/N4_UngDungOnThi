import 'package:flutter/material.dart';
class KetQuaBaiLam extends StatefulWidget {
	const KetQuaBaiLam({super.key});
	@override
	KetQuaBaiLamState createState() => KetQuaBaiLamState();
}
class KetQuaBaiLamState extends State<KetQuaBaiLam> {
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
															padding: const EdgeInsets.only( top: 47),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 5),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								children: [
																									Text(
																										"Kết quả bài làm",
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
																					Container(
																						margin: const EdgeInsets.only( left: 11),
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/f09hb5u6_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						height: 97,
																						width: double.infinity,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fs4d48u1_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 14),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Text(
																						"Hoàn thành bài thi!",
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 13),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						width: 177,
																						child: Text(
																							"Đề thi thử THPTQG 2024 - Đề 1\nMôn toán",
																							style: TextStyle(
																								color: Color(0xFF5B6472),
																								fontSize: 12,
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
																			margin: const EdgeInsets.only( bottom: 25, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFFE2E7F0),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(12),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 15),
																								margin: const EdgeInsets.only( right: 20),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 12),
																											child: Text(
																												"Điểm số",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"8.4/10",
																											style: TextStyle(
																												color: Color(0xFF00B667),
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFFE2E7F0),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(12),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 15),
																								margin: const EdgeInsets.only( right: 20),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 9),
																											child: Text(
																												"Số câu đúng",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"42/50",
																											style: TextStyle(
																												color: Color(0xFF00B667),
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFFE2E7F0),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(12),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											child: Text(
																												"Thời gian làm",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 14,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"85 phút",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 22,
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(10),
																					color: Color(0xFF4587E0),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 15),
																				margin: const EdgeInsets.only( bottom: 10, left: 20, right: 20),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xem đáp án và giải thích",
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					border: Border.all(
																						color: Color(0xFF4587E0),
																						width: 2,
																					),
																					borderRadius: BorderRadius.circular(10),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 15),
																				margin: const EdgeInsets.only( bottom: 27, left: 20, right: 20),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Làm lại đề này",
																							style: TextStyle(
																								color: Color(0xFF1C5FBA),
																								fontSize: 18,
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
																			margin: const EdgeInsets.only( bottom: 38, left: 13, right: 13),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Text(
																						"Thống kê theo mức độ",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 18,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 25),
																								child: Row(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(4),
																												color: Color(0xFF21D2A0),
																											),
																											margin: const EdgeInsets.only( right: 8),
																											width: 16,
																											height: 16,
																											child: SizedBox(),
																										),
																										Text(
																											"Đúng",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(4),
																											color: Color(0xFFFF9698),
																										),
																										margin: const EdgeInsets.only( right: 7),
																										width: 16,
																										height: 16,
																										child: SizedBox(),
																									),
																									Text(
																										"Sai",
																										style: TextStyle(
																											color: Color(0xFF5B6472),
																											fontSize: 12,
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
																			margin: const EdgeInsets.only( bottom: 100, left: 20, right: 8),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 27),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 12, left: 6),
																											child: Text(
																												"18",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 12),
																												width: double.infinity,
																												child: Row(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.only(
																																	topLeft: Radius.circular(8),
																																	topRight: Radius.circular(8),
																																),
																																gradient: LinearGradient(
																																	begin: Alignment(-1, -1),
																																	end: Alignment(-1, 1),
																																	colors: [
																																		Color(0xFFBCFDE4),
																																		Color(0xFF21D19F),
																																	],
																																),
																															),
																															margin: const EdgeInsets.only( right: 7),
																															width: 30,
																															height: 96,
																															child: SizedBox(),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( top: 48),
																																	child: Column(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 11),
																																				child: Text(
																																					"2",
																																					style: TextStyle(
																																						color: Color(0xFF5B6472),
																																						fontSize: 15,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			),
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.only(
																																						topLeft: Radius.circular(8),
																																						topRight: Radius.circular(8),
																																					),
																																					gradient: LinearGradient(
																																						begin: Alignment(-1, -1),
																																						end: Alignment(-1, 1),
																																						colors: [
																																							Color(0xFFFF9698),
																																							Color(0xFFEB6466),
																																						],
																																					),
																																				),
																																				width: 30,
																																				height: 25,
																																				child: SizedBox(),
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
																										Container(
																											margin: const EdgeInsets.only( left: 3),
																											child: Text(
																												"Nhận biết",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 3),
																								margin: const EdgeInsets.only( top: 20, right: 32),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 12),
																												width: double.infinity,
																												child: Row(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 7),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 9),
																																				child: Text(
																																					"15",
																																					style: TextStyle(
																																						color: Color(0xFF5B6472),
																																						fontSize: 15,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			),
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.only(
																																						topLeft: Radius.circular(8),
																																						topRight: Radius.circular(8),
																																					),
																																					gradient: LinearGradient(
																																						begin: Alignment(-1, -1),
																																						end: Alignment(-1, 1),
																																						colors: [
																																							Color(0xFFBCFDE4),
																																							Color(0xFF21D19F),
																																						],
																																					),
																																				),
																																				width: 30,
																																				height: 75,
																																				child: SizedBox(),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( top: 32),
																																	child: Column(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 9),
																																				child: Text(
																																					"5",
																																					style: TextStyle(
																																						color: Color(0xFF5B6472),
																																						fontSize: 15,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			),
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.only(
																																						topLeft: Radius.circular(8),
																																						topRight: Radius.circular(8),
																																					),
																																					gradient: LinearGradient(
																																						begin: Alignment(-1, -1),
																																						end: Alignment(-1, 1),
																																						colors: [
																																							Color(0xFFFF9698),
																																							Color(0xFFEB6466),
																																						],
																																					),
																																				),
																																				width: 30,
																																				height: 44,
																																				child: SizedBox(),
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
																										Text(
																											"Thông hiểu",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 13,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( top: 38, right: 16),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 12, left: 11),
																											child: Text(
																												"7\n",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 13),
																												width: double.infinity,
																												child: Row(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.only(
																																	topLeft: Radius.circular(8),
																																	topRight: Radius.circular(8),
																																),
																																gradient: LinearGradient(
																																	begin: Alignment(-1, -1),
																																	end: Alignment(-1, 1),
																																	colors: [
																																		Color(0xFFBCFDE4),
																																		Color(0xFF21D19F),
																																	],
																																),
																															),
																															margin: const EdgeInsets.only( right: 7),
																															width: 30,
																															height: 59,
																															child: SizedBox(),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( top: 11),
																																	child: Column(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 11),
																																				child: Text(
																																					"2",
																																					style: TextStyle(
																																						color: Color(0xFF5B6472),
																																						fontSize: 15,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			),
																																			Container(
																																				decoration: BoxDecoration(
																																					borderRadius: BorderRadius.only(
																																						topLeft: Radius.circular(8),
																																						topRight: Radius.circular(8),
																																					),
																																					gradient: LinearGradient(
																																						begin: Alignment(-1, -1),
																																						end: Alignment(-1, 1),
																																						colors: [
																																							Color(0xFFFF9698),
																																							Color(0xFFEB6466),
																																						],
																																					),
																																				),
																																				width: 30,
																																				height: 25,
																																				child: SizedBox(),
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
																										Container(
																											margin: const EdgeInsets.only( left: 4),
																											child: Text(
																												"Vận dụng",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( top: 71),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( left: 21),
																											child: Text(
																												"2",
																												style: TextStyle(
																													color: Color(0xFF5B6472),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 1),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.end,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 21),
																															child: Text(
																																"1",
																																style: TextStyle(
																																	color: Color(0xFF5B6472),
																																	fontSize: 15,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																													]
																												),
																											),
																										),
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 13, left: 11, right: 11),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.only(
																																	topLeft: Radius.circular(8),
																																	topRight: Radius.circular(8),
																																),
																																gradient: LinearGradient(
																																	begin: Alignment(-1, -1),
																																	end: Alignment(-1, 1),
																																	colors: [
																																		Color(0xFFBCFDE4),
																																		Color(0xFF21D19F),
																																	],
																																),
																															),
																															margin: const EdgeInsets.only( right: 7),
																															width: 30,
																															height: 25,
																															child: SizedBox(),
																														),
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.only(
																																	topLeft: Radius.circular(8),
																																	topRight: Radius.circular(8),
																																),
																																gradient: LinearGradient(
																																	begin: Alignment(-1, -1),
																																	end: Alignment(-1, 1),
																																	colors: [
																																		Color(0xFFFF9698),
																																		Color(0xFFEB6466),
																																	],
																																),
																															),
																															width: 30,
																															height: 16,
																															child: SizedBox(),
																														),
																													]
																												),
																											),
																										),
																										Text(
																											"Vận dụng cao",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 13,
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
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFFFFFFFF),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/uu87a6xk_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Trang chủ",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xx4pegpf_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Đề thi",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/w04jl29d_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Lịch học",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/xkdsux4g_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Tài liệu",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.symmetric(vertical: 7),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(16),
																											),
																											margin: const EdgeInsets.only( bottom: 4),
																											width: 56,
																											height: 32,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(16),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/2unvdfii_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										Text(
																											"Cá nhân",
																											style: TextStyle(
																												color: Color(0xFF49454F),
																												fontSize: 12,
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