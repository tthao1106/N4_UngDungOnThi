import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardIPhone13145.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/DashboardMenuMoRong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De02BoLocDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De04TaoDeBuoc1ThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/thongke/ThongKe01TongQuan.dart';
import 'package:ungdungonthi/giaodienadmin/trangcanhan/CaNhan01HoSo.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _base =
    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

/// Dữ liệu một thẻ đề thi
class _Exam {
  final String subject, type, status, title, info, date, icon;
  final Color bg, tagBg, tagFg, statusColor;
  final bool outlinedType;
  const _Exam({
    required this.subject,
    required this.type,
    required this.status,
    required this.title,
    required this.info,
    required this.date,
    required this.icon,
    required this.bg,
    required this.tagBg,
    required this.tagFg,
    required this.statusColor,
    this.outlinedType = false,
  });
}

const _exams = [
  _Exam(
    subject: 'Toán',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Toán (Đề 01)',
    info: '22 câu · 90 phút · 10,0 điểm',
    date: 'Cập nhật 05/10/2026',
    icon: 'z3rzruzj_expires_30_days.png',
    bg: Color(0xFFF8EDED),
    tagBg: Color(0xFFF8D7D3),
    tagFg: Color(0xFFB42318),
    statusColor: _green,
  ),
  _Exam(
    subject: 'Ngữ văn',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Ngữ văn (Đề 01)',
    info: '2 phần · 120 phút · 10,0 điểm',
    date: 'Cập nhật 03/10/2026',
    icon: 'qe4jtk7l_expires_30_days.png',
    bg: Color(0xFFDFF0DC),
    tagBg: Color(0xFFD4E8D1),
    tagFg: _green,
    statusColor: _green,
  ),
  _Exam(
    subject: 'Vật lí',
    type: 'Đề ôn',
    status: 'Bản nháp',
    title: 'Đề ôn Vật lí – Dao động cơ',
    info: 'Đã chọn 19/28 câu · 50 phút',
    date: 'Cập nhật 02/10/2026',
    icon: 'qc9q8cwk_expires_30_days.png',
    bg: Color(0xFFF6E4F6),
    tagBg: Color(0xFFF6E4F6),
    tagFg: Color(0xFF86198F),
    statusColor: _grey,
    outlinedType: true,
  ),
  _Exam(
    subject: 'Tiếng Anh',
    type: 'Đề thi',
    status: 'Đã xuất bản',
    title: 'Đề thi thử THPT 2026 – Tiếng Anh (Đề 02)',
    info: '40 câu · 50 phút · 10,0 điểm',
    date: 'Cập nhật 28/09/2026',
    icon: 'w843kgcj_expires_30_days.png',
    bg: Color(0xFFFDF7D6),
    tagBg: Color(0xFFFDE8CF),
    tagFg: Color(0xFFB45309),
    statusColor: _green,
  ),
];

const _filters = ['Tất cả', 'Đề thi', 'Đề ôn', 'Bản nháp'];

const _navIcons = [
  
  Icons.home,
  Icons.format_list_bulleted,
  Icons.book,
  Icons.bar_chart,
  Icons.person
];

Widget _img(IconData icon, double size, {double radius=0, VoidCallback? onTap,}) => SizedBox (
  width: size, 
  height: size,
  child: IconButton(
    onPressed: onTap,
    icon: Icon(icon),
    iconSize: size*0.7,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),
  )
  
);

class De01DanhSachDeThi extends StatefulWidget {
  const De01DanhSachDeThi({super.key});

  @override
  De01DanhSachDeThiState createState() => De01DanhSachDeThiState();
}

class De01DanhSachDeThiState extends State<De01DanhSachDeThi> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/b3mfh0hy_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Quản lý đề thi",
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
																						"42 đề • 7 môn học",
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
																			padding: const EdgeInsets.symmetric(vertical: 16),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													border: Border.all(
																														color: Color(0xFF000000),
																														width: 1,
																													),
																													borderRadius: BorderRadius.circular(15),
																													color: Color(0xFFFFFFFF),
																												),
																												margin: const EdgeInsets.only( right: 10),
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
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/70cvxfr6_expires_30_days.png",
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
																																			hintText: "Tìm kiếm đề thi...",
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
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(12),
																										),
																										width: 42,
																										height: 42,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(12),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/b2dkoxwd_expires_30_days.png",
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
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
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
																																"Tất cả",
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
																																"Đề thi",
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
																																"Đề ôn",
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
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"Bản nháp",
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
																							padding: const EdgeInsets.only( top: 13, bottom: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8, left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFFF8D7D3),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 6),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Toán",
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
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFF144497),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 6),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Đề thi",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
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
																															margin: const EdgeInsets.only( right: 6),
																															width: 130,
																															height: 1,
																															child: SizedBox(),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 5),
																																			width: 8,
																																			height: 8,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/z3rzruzj_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Đã xuất bản",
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
																													]
																												),
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 13),
																										child: Text(
																											"Đề thi thử THPT 2026 – Toán (Đề 01)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 3),
																															child: Text(
																																"22 câu · 90 phút · 10,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 12,
																																),
																															),
																														),
																														Container(
																															width: 55,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"Cập nhật 05/10/2026",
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
																							padding: const EdgeInsets.only( top: 13, bottom: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8, left: 13),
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
																																				"Ngữ văn",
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
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFF144497),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 6),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Đề thi",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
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
																															margin: const EdgeInsets.only( right: 6),
																															width: 112,
																															height: 1,
																															child: SizedBox(),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 5),
																																			width: 8,
																																			height: 8,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qe4jtk7l_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Đã xuất bản",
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
																													]
																												),
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 13),
																										child: Text(
																											"Đề thi thử THPT 2026 – Ngữ văn (Đề 01)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 3),
																															child: Text(
																																"2 phần · 120 phút · 10,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 12,
																																),
																															),
																														),
																														Container(
																															width: 49,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"Cập nhật 03/10/2026",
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
																							padding: const EdgeInsets.only( top: 13, bottom: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8, left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFFF6E4F6),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																	margin: const EdgeInsets.only( right: 6),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Vật lí",
																																				style: TextStyle(
																																					color: Color(0xFF86198F),
																																					fontSize: 11,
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
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF144497),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(12),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.only( top: 5, bottom: 5, left: 11, right: 11),
																																	margin: const EdgeInsets.only( right: 6),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"Đề ôn",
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
																															margin: const EdgeInsets.only( right: 6),
																															width: 143,
																															height: 1,
																															child: SizedBox(),
																														),
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 5),
																																			width: 8,
																																			height: 8,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qc9q8cwk_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Bản nháp",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 13),
																										child: Text(
																											"Đề ôn Vật lí – Dao động cơ",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 1),
																															child: Text(
																																"Đã chọn 19/28 câu · 50 phút",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 12,
																																),
																															),
																														),
																														Container(
																															width: 53,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"Cập nhật 02/10/2026",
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
																							padding: const EdgeInsets.only( top: 13, bottom: 13, right: 13),
																							margin: const EdgeInsets.only( bottom: 64, left: 20, right: 20),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 13),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFFDE8CF),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 6),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Tiếng Anh",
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
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFF144497),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 6),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Đề thi",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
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
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 5),
																																			width: 8,
																																			height: 8,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/w843kgcj_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Đã xuất bản",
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
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 13),
																										child: Text(
																											"Đề thi thử THPT 2026 – Tiếng Anh (Đề 02)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( left: 13),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 2),
																															child: Text(
																																"40 câu · 50 phút · 10,0 điểm",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 12,
																																),
																															),
																														),
																														Container(
																															width: 53,
																															height: 1,
																															child: SizedBox(),
																														),
																														Text(
																															"Cập nhật 28/09/2026",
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
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.end,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(35),
																										),
																										margin: const EdgeInsets.only( right: 11),
																										width: 70,
																										height: 70,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(35),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/13ta8v2p_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/dd2sg0x6_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Container(
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5p9cwhgd_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ik4vzea1_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kwwbqlfo_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gck85fb8_expires_30_days.png",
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
