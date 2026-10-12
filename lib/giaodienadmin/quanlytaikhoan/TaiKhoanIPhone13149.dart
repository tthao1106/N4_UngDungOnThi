import 'package:flutter/material.dart';
class TaiKhoanIPhone13149 extends StatefulWidget {
	const TaiKhoanIPhone13149({super.key});
	@override
	TaiKhoanIPhone13149State createState() => TaiKhoanIPhone13149State();
}
class TaiKhoanIPhone13149State extends State<TaiKhoanIPhone13149> {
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
											padding: const EdgeInsets.only( top: 36),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/69osk2sf_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Quản lý tài khoản",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 20,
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
															margin: const EdgeInsets.only( bottom: 6, left: 25, right: 13),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 8),
																				child: Row(
																					children: [
																						InkWell(
																							onTap: () { print('Pressed'); },
																							child: IntrinsicWidth(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(18),
																											color: Color(0xFF0D99FF),
																										),
																										padding: const EdgeInsets.only( top: 6, bottom: 6, left: 14, right: 14),
																										margin: const EdgeInsets.only( right: 8),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Tất cả",
																													style: TextStyle(
																														color: Color(0xFFFFFFFF),
																														fontSize: 13,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											]
																										),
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
																												color: Color(0xFF000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(18),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 6, bottom: 6, left: 12, right: 12),
																										margin: const EdgeInsets.only( right: 8),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Giáo viên",
																													style: TextStyle(
																														color: Color(0xFF072C56),
																														fontSize: 13,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											]
																										),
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
																												color: Color(0xFF000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(18),
																											color: Color(0xFFFFFFFF),
																										),
																										padding: const EdgeInsets.only( top: 6, bottom: 6, left: 14, right: 14),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Học sinh",
																													style: TextStyle(
																														color: Color(0xFF072C56),
																														fontSize: 13,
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
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																									margin: const EdgeInsets.only( right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Thí sinh tự do",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 13,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										]
																									),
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
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(18),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 6, bottom: 6, left: 8, right: 8),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Quản trị viên",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 13,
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
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x80000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFFFFFF),
															),
															margin: const EdgeInsets.only( bottom: 12, left: 24, right: 6),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 14, right: 18),
																		width: 20,
																		height: 20,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3wm0rr4f_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				alignment: Alignment.center,
																				margin: const EdgeInsets.only( right: 4),
																				width: double.infinity,
																				child: TextField(
																					style: TextStyle(
																						color: Color(0xFF000000),
																						fontSize: 13,
																						fontWeight: FontWeight.bold,
																					),
																					onChanged: (value) { 
																						setState(() { textField1 = value; });
																					},
																					decoration: InputDecoration(
																						hintText: "Tìm kiếm theo tên, trường, chức vụ,...",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 7),
																						border: InputBorder.none,
																						focusedBorder: InputBorder.none,
																						filled: false,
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
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFF8EDED),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mpj3zb08_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5, right: 54),
																						child: Text(
																							"Nguyễn Văn A ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Text(
																						"Hà Nội - THPT Nguyễn Du ",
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
																	Container(
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/t8ei7wmy_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFDAF2F0),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 14),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/g8m6242p_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 20),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 4),
																							child: Text(
																								"Trần Thị B   ",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 14,
																								),
																							),
																						),
																						Text(
																							"Hồ Chí Minh - THPT Nguyễn Du ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 12,
																							),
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
																	Container(
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/z46yco5d_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFD8F0DA),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/tw2li8q4_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 28),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 4),
																							child: Text(
																								"Hoàng Văn C ",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 14,
																								),
																							),
																						),
																						Text(
																							"Hải Phòng - THPT Lê Quý Đôn ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 12,
																							),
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
																	Container(
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/m03ixgr4_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFF1F2D3),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9ig21gxv_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Column(
																						children: [
																							Container(
																								width: 82,
																								child: Text(
																									"Phạm Hoàng D ",
																									style: TextStyle(
																										color: Color(0xFF000000),
																										fontSize: 14,
																									),
																								),
																							),
																						]
																					),
																					Positioned(
																						bottom: 0,
																						left: 0,
																						width: 70,
																						height: 12,
																						child: Container(
																							transform: Matrix4.translationValues(0, 3, 0),
																							child: Text(
																								"Quản trị viên ",
																								style: TextStyle(
																									color: Color(0xFF000000),
																									fontSize: 12,
																								),
																							),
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
																								"QTV",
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
																	Container(
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2yitnl0b_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFBE4FA),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 6, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lngzyda1_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5, right: 73),
																						child: Text(
																							"Lê Thị E ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Text(
																						"Hà Tĩnh - THPT Lê Lợi ",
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
																	Container(
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ng1px7cq_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFF8F5ED),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 6, left: 16, right: 16),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 14),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/g1wk5yji_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Nguyễn Văn F",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 13),
																						child: Text(
																							"Thí sinh tự do ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 12,
																							),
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
																					padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"TSTD",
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
																	Container(
																		width: 24,
																		height: 24,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9wdyvwu7_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFF8EDED),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 9, right: 9),
															margin: const EdgeInsets.only( bottom: 12, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 14),
																		width: 45,
																		height: 45,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/i4lhvcot_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Nguyễn Văn J",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 18),
																						child: Text(
																							"Quản trị viên ",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 12,
																							),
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
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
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
																																"QTV",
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
																									Container(
																										margin: const EdgeInsets.only( left: 59),
																										width: 24,
																										height: 24,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/p6lm6vjn_expires_30_days.png",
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
															margin: const EdgeInsets.only( bottom: 13),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.end,
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 11),
																		width: 70,
																		height: 70,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zj62tn79_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 22, right: 22),
															margin: const EdgeInsets.only( bottom: 2),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/o851cwjt_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/jl5px7vy_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5g0e0pza_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4upi5dgt_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/31uk1nz8_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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