import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
class GhiChu extends StatefulWidget {
	const GhiChu({super.key});
	@override
	GhiChuState createState() => GhiChuState();
}
class GhiChuState extends State<GhiChu> {
	bool _isPinned = false;

	String textField1 = '';
	String textField2 = '';
	String textField3 = '';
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
															padding: const EdgeInsets.only( top: 43),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 26, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					StudentBackButton(
																						iconWidth: 6,
																						iconHeight: 12,
																						icon: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3delaejb_expires_30_days.png",
																							fit: BoxFit.fill,
																						),
																					),
																					Text(
																						"Ghi chú",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/5vcvz98e_expires_30_days.png",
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
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFFE6EF),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																			margin: const EdgeInsets.only( bottom: 15, left: 28, right: 28),
																			width: double.infinity,
																			child: Row(
																				children: [
																					InkWell(
																						onTap: () => setState(() => _isPinned = !_isPinned),
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(8),
																										color: _isPinned
																											? Color(0xFFFFB4C9)
																											: Color(0xDEFFCDDD),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 2),
																									margin: const EdgeInsets.only( right: 14),
																									child: Column(
																										children: [
																											Container(
																												width: 47,
																												height: 47,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/z5cwz7c0_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( right: 26),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 13),
																											child: Text(
																												"Công thức quan trọng",
																												style: TextStyle(
																													color: Color(0xFFA3101A),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Text(
																											"Ngữ văn • 22/10//2026 • 12:30",
																											style: TextStyle(
																												color: Color(0xFF5B6472),
																												fontSize: 13,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						width: 19,
																						height: 19,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/2anuewcj_expires_30_days.png",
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
																				borderRadius: BorderRadius.circular(8),
																				color: Color(0x4FD9D9D9),
																			),
																			padding: const EdgeInsets.only( top: 9, bottom: 9, left: 6, right: 6),
																			margin: const EdgeInsets.only( bottom: 9, left: 29, right: 29),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 3),
																						child: Text(
																							"Đoạn văn",
																							style: TextStyle(
																								color: Color(0xFF292929),
																								fontSize: 13,
																							),
																						),
																					),
																					Container(
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/dh402c8u_expires_30_days.png",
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
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/azz789tk_expires_30_days.png",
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
																						width: 11,
																						height: 13,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4qaeyykb_expires_30_days.png",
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
																						width: 20,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4lhq9282_expires_30_days.png",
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
																						width: 24,
																						height: 24,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/cte9j2ak_expires_30_days.png",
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
																						width: 22,
																						height: 22,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fyv4raux_expires_30_days.png",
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
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFEFE),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 9),
																			margin: const EdgeInsets.only( bottom: 8, left: 22, right: 22),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFFFE6EF),
																							),
																							margin: const EdgeInsets.only( bottom: 13, left: 7, right: 7),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFFA3101A),
																									fontSize: 13,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField1 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Tác giả, tác phẩm",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 11, right: 11),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( left: 30),
																						width: 220,
																						child: Text(
																							"Tác giả\nNguyễn Du (1765 – 1820)\nQuê quán: Tiên Điền, Hà Tĩnh\nLà danh nhân văn hóa thế giới.\nTác phẩm\nTruyện Kiều – tác phẩm tiêu biểu\nThể loại: Truyện thơ Nôm\nBố cục: 3 phần\n",
																							style: TextStyle(
																								color: Color(0xFF777171),
																								fontSize: 13,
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
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFEFE),
																			),
																			padding: const EdgeInsets.only( top: 6),
																			margin: const EdgeInsets.only( bottom: 9, left: 22, right: 22),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFFFE6EF),
																							),
																							margin: const EdgeInsets.only( bottom: 13, left: 7, right: 7),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFFA3101A),
																									fontSize: 13,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField2 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Nội dung",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 11, bottom: 11, left: 10, right: 10),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 46, left: 10, right: 21),
																						width: double.infinity,
																						child: Text(
																							"Nội dung chính\nPhản ánh sâu sắc số phận con người trong xã hội phong kiến.\nĐề cao giá trị nhân đạo, ca ngợi vẻ đẹp của con người.\nTố cáo xã hội phong kiến bất công, tàn nhẫn.",
																							style: TextStyle(
																								color: Color(0xFF777171),
																								fontSize: 13,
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
																				borderRadius: BorderRadius.circular(12),
																				color: Color(0xFFFFFEFE),
																			),
																			padding: const EdgeInsets.only( top: 6),
																			margin: const EdgeInsets.only( bottom: 19, left: 22, right: 22),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFFFE6EF),
																							),
																							margin: const EdgeInsets.only( bottom: 13, left: 7, right: 7),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFFA3101A),
																									fontSize: 13,
																									fontWeight: FontWeight.bold,
																								),
																								onChanged: (value) { 
																									setState(() { textField3 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Nghệ thuật",
																									isDense: true,
																									contentPadding: const EdgeInsets.only( top: 11, bottom: 11, left: 10, right: 10),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 46, left: 10, right: 22),
																						width: double.infinity,
																						child: Text(
																							"Nghệ thuật \nNgôn ngữ giàu hình ảnh, giàu cảm xúc.\nNghệ thuật miêu tả tâm lý nhân vật đặc sắc.\nSử dụng thể thơ lục bát linh hoạt, uyển chuyển.\nKết hợp hài hòa giữa yếu tố hiện thực và lãng mạn.",
																							style: TextStyle(
																								color: Color(0xFF777171),
																								fontSize: 13,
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