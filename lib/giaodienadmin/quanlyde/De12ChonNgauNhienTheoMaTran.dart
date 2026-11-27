import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De15TaoDeBuoc4XemLai.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _border = Color(0xFFCBD5E1);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double w, double h, {double radius = 0}) => SizedBox(
      width: w,
      height: h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

const _topics = [
  'Hàm số và đồ thị',
  'Mũ và Logarit',
  'Nguyên hàm – Tích phân',
  'Hình học không gian',
  'Tọa độ Oxyz',
  'Xác suất – Thống kê',
];

/// Một mức độ khó: nhãn, màu, số câu có sẵn, số câu cần bốc và 2 nút −/+
class _Level {
  final String name, available, count, minusIcon, plusIcon;
  final Color bg, fg;
  const _Level(this.name, this.bg, this.fg, this.available, this.count, this.minusIcon,
      this.plusIcon);
}

const _levels = [
  _Level('Nhận biết', Color(0xFFD4E8D1), _green, '120', '1',
      'sjm0lusd_expires_30_days.png', 'ixanugcu_expires_30_days.png'),
  _Level('Thông hiểu', Color(0xFFD6E4F7), _blue, '98', '2',
      '71xok9c3_expires_30_days.png', 'ngqo1de7_expires_30_days.png'),
  _Level('Vận dụng', Color(0xFFFDE8CF), Color(0xFFB45309), '74', '2',
      '3hjtvyy4_expires_30_days.png', 'a48r3fal_expires_30_days.png'),
  _Level('Vận dụng cao', Color(0xFFF8D7D3), Color(0xFFB42318), '31', '1',
      'gr5w313y_expires_30_days.png', 'ana11nad_expires_30_days.png'),
];

/// Hai tùy chọn dạng công tắc: nội dung và ảnh công tắc
const _options = [
  ('Loại trừ các câu đã có trong đề này', 'knajrv1g_expires_30_days.png'),
  ('Không lặp câu đã dùng ở đề thi thử khác', 'x8jq30dz_expires_30_days.png'),
];

class De12ChonNgauNhienTheoMaTran extends StatefulWidget {
  const De12ChonNgauNhienTheoMaTran({super.key});

  @override
  De12ChonNgauNhienTheoMaTranState createState() => De12ChonNgauNhienTheoMaTranState();
}

class De12ChonNgauNhienTheoMaTranState extends State<De12ChonNgauNhienTheoMaTran> {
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
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFF6F4F0),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 36),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
														key: const ValueKey('admin-exam-back'),
														onTap: () => Navigator.maybePop(context),
														child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xzi48z7u_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Chọn ngẫu nhiên",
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 17, left: 27),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Text(
																						"Phần III – Trả lời ngắn · Toán · cần 6 câu",
																						style: TextStyle(
																							color: Color(0xFF144497),
																							fontSize: 13,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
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
																											"Chuyên đề",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											padding: const EdgeInsets.only( right: 26),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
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
																																							borderRadius: BorderRadius.circular(14),
																																							color: Color(0xFF144497),
																																						),
																																						padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																																						margin: const EdgeInsets.only( right: 8),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Text(
																																									"Hàm số và đồ thị",
																																									style: TextStyle(
																																										color: Color(0xFFFFFFFF),
																																										fontSize: 12,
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
																																							borderRadius: BorderRadius.circular(14),
																																							color: Color(0xFF144497),
																																						),
																																						padding: const EdgeInsets.only( top: 6, bottom: 6, left: 13, right: 13),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Text(
																																									"Mũ và Logarit",
																																									style: TextStyle(
																																										color: Color(0xFFFFFFFF),
																																										fontSize: 12,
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
																													IntrinsicHeight(
																														child: Container(
																															margin: const EdgeInsets.only( bottom: 8),
																															width: double.infinity,
																															child: Row(
																																children: [
																																	Expanded(
																																		child: InkWell(
																																			onTap: () { print('Pressed'); },
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						borderRadius: BorderRadius.circular(14),
																																						color: Color(0xFF144497),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 6),
																																					margin: const EdgeInsets.only( right: 8),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Nguyên hàm – Tích phân",
																																								style: TextStyle(
																																									color: Color(0xFFFFFFFF),
																																									fontSize: 12,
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
																																			onTap: () { print('Pressed'); },
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						border: Border.all(
																																							color: Color(0xFF174D94),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(14),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.symmetric(vertical: 7),
																																					width: double.infinity,
																																					child: Column(
																																						children: [
																																							Text(
																																								"Hình học không gian",
																																								style: TextStyle(
																																									color: Color(0xFF072C56),
																																									fontSize: 12,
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
																																							color: Color(0xFF174D94),
																																							width: 1,
																																						),
																																						borderRadius: BorderRadius.circular(14),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14, right: 14),
																																					margin: const EdgeInsets.only( right: 8),
																																					child: Column(
																																						crossAxisAlignment: CrossAxisAlignment.start,
																																						children: [
																																							Text(
																																								"Tọa độ Oxyz",
																																								style: TextStyle(
																																									color: Color(0xFF072C56),
																																									fontSize: 12,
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
																																		onTap: () { },
																																		child: IntrinsicWidth(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					decoration: BoxDecoration(
																																						border: Border.all(
																																							color: Color(0xFF174D94),
																																							
																																						),
																																						borderRadius: BorderRadius.circular(14),
																																						color: Color(0xFFFFFFFF),
																																					),
																																					padding: const EdgeInsets.only( top: 7, bottom: 7, left: 14),
																																					child: Column(
																																						crossAxisAlignment: CrossAxisAlignment.start,
																																						children: [
                                                                              Flexible(child: 
																																							Text(
																																								"Xác suất – Thống kê",
                                                                                softWrap: true,
																																								style: TextStyle(
																																									color: Color(0xFF072C56),
																																									fontSize: 12,
																																									fontWeight: FontWeight.bold,
																																								),
																																							),
                                                                              )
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
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															margin: const EdgeInsets.only( right: 2),
																															width: double.infinity,
																															child: Text(
																																"Phân bổ theo độ khó",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 14,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																													),
																													Expanded(
																														child: Container(
																															height: 1,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFD4E8D1),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Tổng 6/6 câu",
																																			style: TextStyle(
																																				color: Color(0xFF168763),
																																				fontSize: 11,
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
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFD4E8D1),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 3),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Text(
																																			"Nhận biết",
																																			style: TextStyle(
																																				color: Color(0xFF168763),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 11),
																														child: Text(
																															"có 120 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																															),
																														),
																													),
																													Container(
  margin: const EdgeInsets.only(right: 8),
  height: 1,
  width: 12,
  color: Colors.transparent,
),
																												
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			margin: const EdgeInsets.only( right: 10),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sjm0lusd_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( right: 14),
																																			child: Text(
																																				"1",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ixanugcu_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFD6E4F7),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 3),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Text(
																																			"Thông hiểu",
																																			style: TextStyle(
																																				color: Color(0xFF144497),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 11),
																														child: Text(
																															"có 98 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																															),
																														),
																													),
																													Container(
  margin: const EdgeInsets.only(right: 8),
  height: 1,
  width: 12,
  color: Colors.transparent,
),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			margin: const EdgeInsets.only( right: 10),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/71xok9c3_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( right: 13),
																																			child: Text(
																																				"2",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ngqo1de7_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											margin: const EdgeInsets.only( bottom: 8),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFFDE8CF),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 3),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Text(
																																			"Vận dụng",
																																			style: TextStyle(
																																				color: Color(0xFFB45309),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 11),
																														child: Text(
																															"có 74 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																															),
																														),
																													),
																													Container(
  margin: const EdgeInsets.only(right: 8),
  height: 1,
  width: 12,
  color: Colors.transparent,
),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			margin: const EdgeInsets.only( right: 10),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3hjtvyy4_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( right: 13),
																																			child: Text(
																																				"2",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/a48r3fal_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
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
																													color: Color(0xFFCBD5E1),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.all(11),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFF8D7D3),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 3),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Text(
																																			"Vận dụng cao",
																																			style: TextStyle(
																																				color: Color(0xFFB42318),
																																				fontSize: 11,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 10),
																														child: Text(
																															"có 31 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																															),
																														),
																													),
																													Container(
  margin: const EdgeInsets.only(right: 8),
  height: 1,
  width: 12,
  color: Colors.transparent,
),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			margin: const EdgeInsets.only( right: 10),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gr5w313y_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( right: 14),
																																			child: Text(
																																				"1",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(14),
																																			),
																																			width: 28,
																																			height: 28,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(14),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ana11nad_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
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
																					Flexible(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
                                              
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
                                                  Flexible(child: 
																									Text(
																										"Loại trừ các câu đã có trong đề này",
                                                    softWrap: true,
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
                                                  ),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										width: 40,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/knajrv1g_expires_30_days.png",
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
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 126),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
                                                  Flexible(child: 
																									Text(
																										"Không lặp câu đã dùng ở đề thi thử khác",
                                                    softWrap: true,
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
                                                  ),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										width: 40,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/x8jq30dz_expires_30_days.png",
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
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () { 
                                                openAdminMenuItem(context, const De01DanhSachDeThi());
                                               },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFEFD7D7),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Hủy",
																												style: TextStyle(
																													color: Color(0xFF3A1818),
																													fontSize: 16,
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
																							onTap: () { 
                                                Navigator.pop(context);
                                               },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xD10B7024),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/iooqh6fz_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
                                                      Flexible(child:
																											Text(
																												"Bốc ngẫu nhiên",
                                                        softWrap: true,
																												style: TextStyle(
																													color: Color(0xFFFFFFFF),
																													fontSize: 16,
																													fontWeight: FontWeight.bold,
																												),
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