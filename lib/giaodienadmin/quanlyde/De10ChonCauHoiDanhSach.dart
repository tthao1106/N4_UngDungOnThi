import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De08SoanDeChiTietPhanII.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De15TaoDeBuoc4XemLai.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Dữ liệu một câu hỏi trong ngân hàng
class _Question {
  final String code, text;
  final String? quickIcon; // biểu tượng "Xem nhanh"
  final String? usedNote; // ghi chú nếu câu đã có trong đề
  const _Question(this.code, this.text, {this.quickIcon, this.usedNote});
  bool get enabled => usedNote == null;
}

const _questions = [
  _Question('#Q-0112', 'Cho hàm số y = x⁴ − 4x² + 1. Xét tính đúng sai của các mệnh đề sau.',
      quickIcon: 'v2vm2g7i_expires_30_days.png'),
  _Question('#Q-0105', 'Cho hàm số y = (2x + 1)/(x − 1). Xét tính đúng sai của các mệnh đề sau.',
      quickIcon: 'hbd4zh76_expires_30_days.png'),
  _Question('#Q-0099', 'Cho hàm số y = x³ + 3x² − 9x + 5. Xét tính đúng sai của các mệnh đề sau.',
      quickIcon: '2sk8mzqp_expires_30_days.png'),
  _Question('#Q-0148', 'Cho hàm số f(x) = x³ − 3x. Xét tính đúng sai của các mệnh đề sau.',
      usedNote: 'Đã có trong đề · Câu 13'),
];

const _levels = ['Tất cả', 'Nhận biết', 'Thông hiểu', 'Vận dụng'];

class De10ChonCauHoiDanhSach extends StatefulWidget {
  const De10ChonCauHoiDanhSach({super.key});

  @override
  De10ChonCauHoiDanhSachState createState() => De10ChonCauHoiDanhSachState();
}

class De10ChonCauHoiDanhSachState extends State<De10ChonCauHoiDanhSach> {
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
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															width: double.infinity,
															child: Stack(
																clipBehavior: Clip.none,
																children: [
																	Column(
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/nxfxqd5o_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)),
																											Text(
																												"Chọn câu hỏi",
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
																												"Câu 16 · Đúng sai › Hàm số và đồ thị",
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
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(15),
																														color: Color(0xFFFFFFFF),
																													),
																													margin: const EdgeInsets.only( bottom: 10),
																													width: double.infinity,
																													child: Row(
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(15),
																																),
																																margin: const EdgeInsets.only( left: 15, right: 10),
																																width: 22,
																																height: 22,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(15),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2meo3os3_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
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
																																				hintText: "Tìm kiếm câu hỏi...",
																																				isDense: true,
																																				contentPadding: const EdgeInsets.symmetric(vertical: 12),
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
																													margin: const EdgeInsets.only( bottom: 10),
																													width: double.infinity,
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
																																						"Tất cả",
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
																																			margin: const EdgeInsets.only( right: 8),
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"Nhận biết",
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
																																			margin: const EdgeInsets.only( right: 8),
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"Thông hiểu",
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
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"Vận dụng",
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
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF144497),
																															width: 2,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.all(14),
																													margin: const EdgeInsets.only( bottom: 10),
																													width: double.infinity,
																													child: Row(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(6),
																																),
																																margin: const EdgeInsets.only( right: 10),
																																width: 22,
																																height: 22,
																																child: ClipRRect(
																																	borderRadius: BorderRadius.circular(6),
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1t4d6110_expires_30_days.png",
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
																																						margin: const EdgeInsets.only( bottom: 6),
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
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
																																											width: double.infinity,
																																											child: Column(
																																												children: [
																																													Text(
																																														"Đúng sai",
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
																																								Expanded(
																																									child: IntrinsicHeight(
																																										child: Container(
																																											decoration: BoxDecoration(
																																												borderRadius: BorderRadius.circular(12),
																																												color: Color(0xFFFDE8CF),
																																											),
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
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
																																								Expanded(
																																									child: Container(
																																										margin: const EdgeInsets.only( right: 6),
																																										height: 1,
																																										width: double.infinity,
																																										child: SizedBox(),
																																									),
																																								),
																																								Text(
																																									"#Q-0112",
																																									style: TextStyle(
																																										color: Color(0xFF6B7280),
																																										fontSize: 11,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																				Container(
																																					margin: const EdgeInsets.only( bottom: 6),
																																					width: double.infinity,
																																					child: Text(
																																						"Cho hàm số y = x⁴ − 4x² + 1. Xét tính đúng sai của các mệnh đề sau.",
																																						style: TextStyle(
																																							color: Color(0xFF000000),
																																							fontSize: 13,
																																						),
																																					),
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Row(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( right: 4),
																																									width: 14,
																																									height: 14,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/v2vm2g7i_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Text(
																																									"Xem nhanh",
																																									style: TextStyle(
																																										color: Color(0xFF144497),
																																										fontSize: 12,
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
																															color: Color(0xFFCBD5E1),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.all(13),
																													margin: const EdgeInsets.only( bottom: 10),
																													width: double.infinity,
																													child: Row(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF9AA6BD),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(6),
																																	color: Color(0xFFFFFFFF),
																																),
																																margin: const EdgeInsets.only( right: 10),
																																width: 22,
																																height: 22,
																																child: SizedBox(),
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
																																						margin: const EdgeInsets.only( bottom: 6),
																																						width: double.infinity,
																																						child: Row(
																																							children: [
																																								IntrinsicWidth(
																																									child: IntrinsicHeight(
																																										child: Container(
																																											decoration: BoxDecoration(
																																												borderRadius: BorderRadius.circular(12),
																																												color: Color(0xFFD4E8D1),
																																											),
																																											padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																											margin: const EdgeInsets.only( right: 6),
																																											child: Column(
																																												crossAxisAlignment: CrossAxisAlignment.start,
																																												children: [
																																													Text(
																																														"Đúng sai",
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
																																								Expanded(
																																									child: IntrinsicHeight(
																																										child: Container(
																																											decoration: BoxDecoration(
																																												borderRadius: BorderRadius.circular(12),
																																												color: Color(0xFFFDE8CF),
																																											),
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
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
																																								Expanded(
																																									child: Container(
																																										margin: const EdgeInsets.only( right: 6),
																																										height: 1,
																																										width: double.infinity,
																																										child: SizedBox(),
																																									),
																																								),
																																								Text(
																																									"#Q-0105",
																																									style: TextStyle(
																																										color: Color(0xFF6B7280),
																																										fontSize: 11,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																				Container(
																																					margin: const EdgeInsets.only( bottom: 6),
																																					width: double.infinity,
																																					child: Text(
																																						"Cho hàm số y = (2x + 1)/(x − 1). Xét tính đúng sai của các mệnh đề sau.",
																																						style: TextStyle(
																																							color: Color(0xFF000000),
																																							fontSize: 13,
																																						),
																																					),
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Row(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( right: 4),
																																									width: 14,
																																									height: 14,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/hbd4zh76_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Text(
																																									"Xem nhanh",
																																									style: TextStyle(
																																										color: Color(0xFF144497),
																																										fontSize: 12,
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
																															color: Color(0xFFCBD5E1),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.all(13),
																													margin: const EdgeInsets.only( bottom: 10),
																													width: double.infinity,
																													child: Row(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF9AA6BD),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(6),
																																	color: Color(0xFFFFFFFF),
																																),
																																margin: const EdgeInsets.only( right: 10),
																																width: 22,
																																height: 22,
																																child: SizedBox(),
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
																																						margin: const EdgeInsets.only( bottom: 6),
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
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
																																											width: double.infinity,
																																											child: Column(
																																												children: [
																																													Text(
																																														"Đúng sai",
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
																																								Expanded(
																																									child: IntrinsicHeight(
																																										child: Container(
																																											decoration: BoxDecoration(
																																												borderRadius: BorderRadius.circular(12),
																																												color: Color(0xFFFDE8CF),
																																											),
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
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
																																								Expanded(
																																									child: Container(
																																										margin: const EdgeInsets.only( right: 6),
																																										height: 1,
																																										width: double.infinity,
																																										child: SizedBox(),
																																									),
																																								),
																																								Text(
																																									"#Q-0099",
																																									style: TextStyle(
																																										color: Color(0xFF6B7280),
																																										fontSize: 11,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																				Container(
																																					margin: const EdgeInsets.only( bottom: 6),
																																					width: double.infinity,
																																					child: Text(
																																						"Cho hàm số y = x³ + 3x² − 9x + 5. Xét tính đúng sai của các mệnh đề sau.",
																																						style: TextStyle(
																																							color: Color(0xFF000000),
																																							fontSize: 13,
																																						),
																																					),
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Row(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( right: 4),
																																									width: 14,
																																									height: 14,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2sk8mzqp_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Text(
																																									"Xem nhanh",
																																									style: TextStyle(
																																										color: Color(0xFF144497),
																																										fontSize: 12,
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
																															color: Color(0xFFE5E7EB),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.all(13),
																													margin: const EdgeInsets.only( bottom: 86),
																													width: double.infinity,
																													child: Row(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																decoration: BoxDecoration(
																																	border: Border.all(
																																		color: Color(0xFF9AA6BD),
																																		width: 1,
																																	),
																																	borderRadius: BorderRadius.circular(6),
																																	color: Color(0xFFFFFFFF),
																																),
																																margin: const EdgeInsets.only( right: 10),
																																width: 22,
																																height: 22,
																																child: SizedBox(),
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
																																						margin: const EdgeInsets.only( bottom: 6),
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
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
																																											width: double.infinity,
																																											child: Column(
																																												children: [
																																													Text(
																																														"Đúng sai",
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
																																								Expanded(
																																									child: IntrinsicHeight(
																																										child: Container(
																																											decoration: BoxDecoration(
																																												borderRadius: BorderRadius.circular(12),
																																												color: Color(0xFFFDE8CF),
																																											),
																																											padding: const EdgeInsets.symmetric(vertical: 4),
																																											margin: const EdgeInsets.only( right: 6),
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
																																								Expanded(
																																									child: Container(
																																										margin: const EdgeInsets.only( right: 6),
																																										height: 1,
																																										width: double.infinity,
																																										child: SizedBox(),
																																									),
																																								),
																																								Text(
																																									"#Q-0148",
																																									style: TextStyle(
																																										color: Color(0xFF6B7280),
																																										fontSize: 11,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																				Container(
																																					margin: const EdgeInsets.only( bottom: 6),
																																					width: double.infinity,
																																					child: Text(
																																						"Cho hàm số f(x) = x³ − 3x. Xét tính đúng sai của các mệnh đề sau.",
																																						style: TextStyle(
																																							color: Color(0xFF000000),
																																							fontSize: 13,
																																						),
																																					),
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Container(
																																							decoration: BoxDecoration(
																																								borderRadius: BorderRadius.circular(12),
																																								color: Color(0xFFFDE8CF),
																																							),
																																							padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																							child: Column(
																																								crossAxisAlignment: CrossAxisAlignment.start,
																																								children: [
																																									Text(
																																										"Đã có trong đề · Câu 13",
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
																							IntrinsicHeight(
																								child: Container(
																									color: Color(0xFFF6F4F0),
																									padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																									width: double.infinity,
																									child: Row(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Expanded(
																												child: IntrinsicHeight(
																													child: Container(
																														margin: const EdgeInsets.only( right: 12),
																														width: double.infinity,
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																Container(
																																	margin: const EdgeInsets.only( bottom: 2),
																																	child: Text(
																																		"Đã chọn 1 câu",
																																		style: TextStyle(
																																			color: Color(0xFF072C56),
																																			fontSize: 14,
																																			fontWeight: FontWeight.bold,
																																		),
																																	),
																																),
																																Text(
																																	"Còn trống 1 vị trí (Câu 16)",
																																	style: TextStyle(
																																		color: Color(0xFF6B7280),
																																		fontSize: 11,
																																	),
																																),
																															]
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
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gtpwsrb5_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		)
																																	),
																																	Text(
																																		"Thêm vào đề (1)",
																																		style: TextStyle(
																																			color: Color(0xFFFFFFFF),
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
																		top: 174,
																		right: 0,
																		width: 107,
																		height: 29,
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF174D94),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(14),
																				color: Color(0xFFFFFFFF),
																			),
																			transform: Matrix4.translationValues(92, 0, 0),
																			width: 107,
																			height: 29,
																			child: SizedBox(),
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