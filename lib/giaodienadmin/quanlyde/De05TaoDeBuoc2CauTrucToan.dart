import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De07SoanDeTongQuanToan.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

Widget _img(String file, double w, double h, {double radius = 0}) => SizedBox(
      width: w,
      height: h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Dữ liệu một phần của đề
class _Part {
  final String roman, title, subtitle, count, points, total;
  final String minusIcon, plusIcon;
  final double plusWidth;
  final String? note;
  const _Part({
    required this.roman,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.points,
    required this.total,
    required this.minusIcon,
    required this.plusIcon,
    this.plusWidth = 28,
    this.note,
  });
}

class De05TaoDeBuoc2CauTrucToan extends StatefulWidget
{
  const De05TaoDeBuoc2CauTrucToan({super.key});

  @override
  De05TaoDeBuoc2CauTrucToanState createState() => De05TaoDeBuoc2CauTrucToanState();
}

class De05TaoDeBuoc2CauTrucToanState extends State<De05TaoDeBuoc2CauTrucToan> {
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fxwbde8x_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Cấu trúc đề",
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
																						"Toán · 90 phút · theo quy định THPT quốc gia",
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
																							padding: const EdgeInsets.only( left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ws5iv9fe_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Thông tin",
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
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFF072C56),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 8, right: 8),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"2",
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
																														Text(
																															"Cấu trúc",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF9AA6BD),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"3",
																																				style: TextStyle(
																																					color: Color(0xFF9AA6BD),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														Text(
																															"Chọn câu",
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
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												width: double.infinity,
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF9AA6BD),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFFFFFFFF),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"4",
																																				style: TextStyle(
																																					color: Color(0xFF9AA6BD),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														Text(
																															"Xem lại",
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
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(15),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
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
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDBE6FB),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 16, right: 16),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"I",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần I – Nhiều lựa chọn",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"Chọn 1 trong 4 phương án A, B, C, D",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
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
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.only( top: 10, bottom: 10, right: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Số câu",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( left: 10),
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
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/f5kkfipp_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							)
																																						),
																																						Container(
																																							margin: const EdgeInsets.only( right: 13),
																																							child: Text(
																																								"12",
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
																																							width: 22,
																																							height: 28,
																																							child: ClipRRect(
																																								borderRadius: BorderRadius.circular(14),
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/j9ttedrm_expires_30_days.png",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Điểm / câu",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 10),
																																			child: Text(
																																				"0,25",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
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
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Tổng điểm",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 10),
																																			child: Text(
																																				"3,0",
																																				style: TextStyle(
																																					color: Color(0xFF168763),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDBE6FB),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 14, right: 14),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"II",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần II – Đúng sai",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"Mỗi câu có 4 ý a), b), c), d)",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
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
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.only( top: 10, bottom: 10, right: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Số câu",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( left: 10),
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
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r8rqyuvt_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							)
																																						),
																																						Container(
																																							margin: const EdgeInsets.only( right: 13),
																																							child: Text(
																																								"4",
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
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/15dldp7c_expires_30_days.png",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.only( top: 10, bottom: 10, left: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6),
																																			child: Text(
																																				"Điểm / câu",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Text(
																																			"tối đa 1,0",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 15,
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
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Tổng điểm",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 10),
																																			child: Text(
																																				"4,0",
																																				style: TextStyle(
																																					color: Color(0xFF168763),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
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
																									Container(
																										margin: const EdgeInsets.only( left: 15),
																										child: Text(
																											"Chấm theo số ý đúng: 1 ý 0,1 · 2 ý 0,25 · 3 ý 0,5 · 4 ý 1,0",
																											style: TextStyle(
																												color: Color(0xFF6B7280),
																												fontSize: 11,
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
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(15),
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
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
																																		borderRadius: BorderRadius.circular(18),
																																		color: Color(0xFFDBE6FB),
																																	),
																																	padding: const EdgeInsets.only( top: 9, bottom: 9, left: 12, right: 12),
																																	margin: const EdgeInsets.only( right: 12),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"III",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"Phần III – Trả lời ngắn",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"Đáp án là số, tối đa 4 ký tự",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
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
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.only( top: 10, bottom: 10, right: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Số câu",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				margin: const EdgeInsets.only( left: 10),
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
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/508uwe6t_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							)
																																						),
																																						Container(
																																							margin: const EdgeInsets.only( right: 12),
																																							child: Text(
																																								"6",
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
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xv6z8j8r_expires_30_days.png",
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
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Điểm / câu",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 10),
																																			child: Text(
																																				"0,5",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 15,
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
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 6, left: 10),
																																			child: Text(
																																				"Tổng điểm",
																																				style: TextStyle(
																																					color: Color(0xFF6B7280),
																																					fontSize: 11,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( left: 10),
																																			child: Text(
																																				"3,0",
																																				style: TextStyle(
																																					color: Color(0xFF168763),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF168763),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFD4E8D1),
																							),
																							margin: const EdgeInsets.only( bottom: 69),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(10),
																										),
																										margin: const EdgeInsets.only( left: 13, right: 10),
																										width: 20,
																										height: 20,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(10),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r9oa74lp_expires_30_days.png",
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
																														color: Color(0xFF168763),
																														fontSize: 14,
																														fontWeight: FontWeight.bold,
																													),
																													onChanged: (value) { 
																														setState(() { textField1 = value; });
																													},
																													decoration: InputDecoration(
																														hintText: "Tổng: 22 câu · 10,0 điểm · 90 phút",
																														isDense: true,
																														contentPadding: const EdgeInsets.symmetric(vertical: 14),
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
																							onTap: () { print('Pressed'); },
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
																												"Quay lại",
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
																												margin: const EdgeInsets.only( right: 11),
																												child: Text(
																													"Tiếp tục",
																													style: TextStyle(
																														color: Color(0xFFFFFFFF),
																														fontSize: 16,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5k3069mm_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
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