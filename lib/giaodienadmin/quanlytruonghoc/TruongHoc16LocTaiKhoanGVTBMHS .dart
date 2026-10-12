import 'package:flutter/material.dart';
class TruongHoc16LocTaiKhoanGVTBMHS  extends StatefulWidget {
	const TruongHoc16LocTaiKhoanGVTBMHS ({super.key});
	@override
	TruongHoc16LocTaiKhoanGVTBMHSState createState() => TruongHoc16LocTaiKhoanGVTBMHSState();
}
class TruongHoc16LocTaiKhoanGVTBMHSState extends State<TruongHoc16LocTaiKhoanGVTBMHS > {
	String textField1 = '';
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
															padding: const EdgeInsets.only( top: 36),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 19, left: 27, right: 27),
																				width: double.infinity,
																				child: Row(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 18),
																							width: 35,
																							height: 35,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d63vzuw4_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Container(
																							margin: const EdgeInsets.only( top: 3, right: 18),
																							child: Text(
																								"Tài khoản thuộc trường",
																								style: TextStyle(
																									color: Color(0xFF072C56),
																									fontSize: 20,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Container(
																							width: 35,
																							height: 35,
																							child: SizedBox(),
																						),
																					]
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0x7D000000),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0x61D9D9D9),
																					),
																					padding: const EdgeInsets.only( top: 5, bottom: 5, left: 16, right: 16),
																					margin: const EdgeInsets.only( bottom: 76),
																					child: Row(
																						children: [
																							Container(
																								margin: const EdgeInsets.only( right: 194),
																								child: Text(
																									"Tất cả",
																									style: TextStyle(
																										color: Color(0xFF000000),
																										fontSize: 16,
																									),
																								),
																							),
																							Container(
																								width: 16,
																								height: 16,
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d5p8v8qx_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							),
																						]
																					),
																				),
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
																			width: double.infinity,
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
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
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFF8EDED),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																													margin: const EdgeInsets.only( bottom: 8),
																													width: double.infinity,
																													child: Row(
																														mainAxisAlignment: MainAxisAlignment.spaceBetween,
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ngteexml_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"NA",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFF97A9EA),
																																),
																																width: 60,
																																height: 25,
																																child: SizedBox(),
																															),
																														]
																													),
																												),
																											),
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFDF7D6),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																													margin: const EdgeInsets.only( bottom: 8),
																													width: double.infinity,
																													child: Row(
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.all(14),
																																		margin: const EdgeInsets.only( right: 12),
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/opz25u1s_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"LE",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 7, right: 95),
																																				child: Text(
																																					"Lê Thị E",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 14,
																																					),
																																				),
																																			),
																																			Text(
																																				"Trưởng bộ môn • Ngữ văn",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 12,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	width: double.infinity,
																																	child: SizedBox(),
																																),
																															),
																															InkWell(
																																onTap: () { print('Pressed'); },
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(10),
																																				color: Color(0xFF97A9EA),
																																			),
																																			padding: const EdgeInsets.only( top: 4, bottom: 4, left: 14, right: 14),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"TBM",
																																						style: TextStyle(
																																							color: Color(0xFF011D56),
																																							fontSize: 14,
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
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFDFF0DC),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																													margin: const EdgeInsets.only( bottom: 8),
																													width: double.infinity,
																													child: Row(
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																																		margin: const EdgeInsets.only( right: 12),
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d9l6qsrw_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"TB",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 7, right: 47),
																																				child: Text(
																																					"Trần Thị B",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 14,
																																					),
																																				),
																																			),
																																			Text(
																																				"Học sinh • Lớp 11A2",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 12,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	width: double.infinity,
																																	child: SizedBox(),
																																),
																															),
																															InkWell(
																																onTap: () { print('Pressed'); },
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(10),
																																				color: Color(0xFF97A9EA),
																																			),
																																			padding: const EdgeInsets.only( top: 4, bottom: 4, left: 20, right: 20),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"HS",
																																						style: TextStyle(
																																							color: Color(0xFF011D56),
																																							fontSize: 14,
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
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFF6E4F6),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																													margin: const EdgeInsets.only( bottom: 8),
																													width: double.infinity,
																													child: Row(
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																																		margin: const EdgeInsets.only( right: 12),
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/j76b1ndd_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"HC",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 7, right: 12),
																																				child: Text(
																																					"Hoàng Văn C",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 14,
																																					),
																																				),
																																			),
																																			Text(
																																				"Giáo viên • Vật lý",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 12,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	width: double.infinity,
																																	child: SizedBox(),
																																),
																															),
																															InkWell(
																																onTap: () { print('Pressed'); },
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(10),
																																				color: Color(0xFF97A9EA),
																																			),
																																			padding: const EdgeInsets.only( top: 4, bottom: 4, left: 19, right: 19),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"GV",
																																						style: TextStyle(
																																							color: Color(0xFF011D56),
																																							fontSize: 14,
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
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFEEF1F7),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																													margin: const EdgeInsets.only( bottom: 8),
																													width: double.infinity,
																													child: Row(
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																																		margin: const EdgeInsets.only( right: 12),
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wsyeeh5h_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"PD",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 7, right: 34),
																																				child: Text(
																																					"Phạm Văn D",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 14,
																																					),
																																				),
																																			),
																																			Text(
																																				"Học sinh • Lớp 10A1",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 12,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	width: double.infinity,
																																	child: SizedBox(),
																																),
																															),
																															InkWell(
																																onTap: () { print('Pressed'); },
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(10),
																																				color: Color(0xFF97A9EA),
																																			),
																																			padding: const EdgeInsets.only( top: 4, bottom: 4, left: 20, right: 20),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"HS",
																																						style: TextStyle(
																																							color: Color(0xFF011D56),
																																							fontSize: 14,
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
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFDFF0DC),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																													width: double.infinity,
																													child: Row(
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																																		margin: const EdgeInsets.only( right: 12),
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(10),
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/87yas7cm_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Text(
																																					"NF",
																																					style: TextStyle(
																																						color: Color(0xFF072C56),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( bottom: 7, right: 37),
																																				child: Text(
																																					"Nguyễn Văn F",
																																					style: TextStyle(
																																						color: Color(0xFF000000),
																																						fontSize: 14,
																																					),
																																				),
																																			),
																																			Text(
																																				"Trưởng bộ môn • Toán",
																																				style: TextStyle(
																																					color: Color(0xFF000000),
																																					fontSize: 12,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	width: double.infinity,
																																	child: SizedBox(),
																																),
																															),
																															InkWell(
																																onTap: () { print('Pressed'); },
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(10),
																																				color: Color(0xFF97A9EA),
																																			),
																																			padding: const EdgeInsets.only( top: 4, bottom: 4, left: 14, right: 14),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"TBM",
																																						style: TextStyle(
																																							color: Color(0xFF011D56),
																																							fontSize: 14,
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
																										]
																									),
																								),
																							),
																						]
																					),
																					Positioned(
																						top: 0,
																						left: 1,
																						right: 1,
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0x80000000),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 7, bottom: 7, left: 15),
																								transform: Matrix4.translationValues(0, -59, 0),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											width: 25,
																											height: 25,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mloop432_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																					Positioned(
																						top: 0,
																						left: 41,
																						right: 41,
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									border: Border.all(
																										color: Color(0xFF174D94),
																										width: 1,
																									),
																									borderRadius: BorderRadius.circular(10),
																									color: Color(0xFFFFFFFF),
																								),
																								padding: const EdgeInsets.only( top: 1),
																								transform: Matrix4.translationValues(0, -74, 0),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicHeight(
																											child: Container(
																												alignment: Alignment.center,
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(6),
																													color: Color(0xFFE8EEFB),
																												),
																												margin: const EdgeInsets.only( bottom: 12, left: 1, right: 1),
																												width: double.infinity,
																												child: TextField(
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 14,
																														fontWeight: FontWeight.bold,
																													),
																													onChanged: (value) { 
																														setState(() { textField1 = value; });
																													},
																													decoration: InputDecoration(
																														hintText: "Tất cả",
																														isDense: true,
																														contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 15, right: 15),
																														border: InputBorder.none,
																														focusedBorder: InputBorder.none,
																														filled: false,
																													),
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 23, left: 16),
																											child: Text(
																												"Giáo viên",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 23, left: 16),
																											child: Text(
																												"Trưởng bộ môn",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 14,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 12, left: 16),
																											child: Text(
																												"Học sinh",
																												style: TextStyle(
																													color: Color(0xFF000000),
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