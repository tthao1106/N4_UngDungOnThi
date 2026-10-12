import 'package:flutter/material.dart';
class CauHoi01DanhSachMonHoc extends StatefulWidget {
	const CauHoi01DanhSachMonHoc({super.key});
	@override
	CauHoi01DanhSachMonHocState createState() => CauHoi01DanhSachMonHocState();
}
class CauHoi01DanhSachMonHocState extends State<CauHoi01DanhSachMonHoc> {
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
																margin: const EdgeInsets.only( bottom: 17, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xd5cb15m_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Quản lý câu hỏi",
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
													Container(
														margin: const EdgeInsets.only( bottom: 12, left: 27),
														child: Text(
															"18.000 câu hỏi • 9 môn học",
															style: TextStyle(
																color: Color(0xFF144497),
																fontSize: 13,
																fontWeight: FontWeight.bold,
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
															margin: const EdgeInsets.only( bottom: 14, left: 16, right: 16),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 15, right: 8),
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zav8rpz3_expires_30_days.png",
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
																						fontSize: 15,
																						fontWeight: FontWeight.bold,
																					),
																					onChanged: (value) { 
																						setState(() { textField1 = value; });
																					},
																					decoration: InputDecoration(
																						hintText: "Tìm kiếm môn học...",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 11),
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
															margin: const EdgeInsets.only( bottom: 76, left: 15, right: 15),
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
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 17, right: 17),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qfap1tlt_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"T",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 122),
																										child: Text(
																											"Toán",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"3.200 câu hỏi • 7 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/u1opy049_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 17, right: 17),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/pqpoxiy1_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"V",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 95),
																										child: Text(
																											"Ngữ văn",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"1.400 câu hỏi • 4 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9t2c0o1w_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFDF7D6),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 17, right: 17),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wyqpy3ei_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"A",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 81),
																										child: Text(
																											"Tiếng Anh",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"2.800 câu hỏi • 6 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/jfc5jlt6_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFF6E4F6),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 18, right: 18),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4kxwxxht_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"L",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 113),
																										child: Text(
																											"Vật lý",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"2.100 câu hỏi • 7 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/a5oss0v3_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFEEF1F7),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 17, right: 17),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7f6ou7p5_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"H",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 98),
																										child: Text(
																											"Hóa học",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"2.300 câu hỏi • 6 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/yqszcmam_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFDFF0DC),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			margin: const EdgeInsets.only( bottom: 8),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 17, right: 17),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lzrkbo5p_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"S",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 92),
																										child: Text(
																											"Sinh học",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"1.900 câu hỏi • 6 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r3rjn0k4_expires_30_days.png",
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
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0xFFFDF7D6),
																			),
																			padding: const EdgeInsets.only( top: 12, bottom: 12, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 13, bottom: 13, left: 12, right: 12),
																								margin: const EdgeInsets.only( right: 12),
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(10),
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/x0e5fetp_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Sử",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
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
																										margin: const EdgeInsets.only( bottom: 8, right: 101),
																										child: Text(
																											"Lịch sử",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Text(
																										"1.500 câu hỏi • 5 chuyên đề",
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
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(10),
																						),
																						width: 28,
																						height: 28,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(10),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qfxnrj71_expires_30_days.png",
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
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 22, right: 22),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/8ql2yku6_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rrr3tqpu_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3ro8hkke_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/8tnjdkmq_expires_30_days.png",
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
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qzxi7ypo_expires_30_days.png",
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