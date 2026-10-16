import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De10ChonCauHoiDanhSach.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _grey = Color(0xFF6B7280);
const _base = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/';

// Màu 4 mức độ: nhận biết, thông hiểu, vận dụng, vận dụng cao
const _levelColors = [
  Color(0xFF14AE5C),
  Color(0xFF3B6FD4),
  Color(0xFFF59E0B),
  Color(0xFFD92D20),
];

Widget _img(String file, double size, {double radius = 0}) => SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network('$_base$file', fit: BoxFit.fill),
      ),
    );

/// Dữ liệu một chuyên đề: tên, số câu, biểu tượng, tỉ lệ 4 mức độ
class _Topic {
  final String name, count, icon;
  final List<int> levels;
  const _Topic(this.name, this.count, this.icon, this.levels);
}

const _topics = [
  _Topic('Hàm số và đồ thị', '96 câu', 'iv747tkl_expires_30_days.png', [61, 90, 90, 49]),
  _Topic('Mũ và Logarit', '64 câu', 'oaupby2f_expires_30_days.png', [64, 91, 91, 45]),
  _Topic('Nguyên hàm', '72 câu', 'up5frswb_expires_30_days.png', [65, 89, 89, 49]),
  _Topic('Hình học không gian', '58 câu', 'l3nfrkzj_expires_30_days.png', [60, 90, 90, 50]),
  _Topic('Tọa độ Oxyz', '61 câu', '1atbklau_expires_30_days.png', [67, 91, 91, 43]),
  _Topic('Xác suất – Thống kê', '48 câu', '4ed6d6ef_expires_30_days.png', [73, 91, 91, 36]),
];

class De09ChonCauHoiChonChuyenDe extends StatefulWidget {
  const De09ChonCauHoiChonChuyenDe({super.key});

  @override
  De09ChonCauHoiChonChuyenDeState createState() => De09ChonCauHoiChonChuyenDeState();
}

class De09ChonCauHoiChonChuyenDeState extends State<De09ChonCauHoiChonChuyenDe> {
	String textField1 = '';
	String textField2 = '';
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/47dx7kgl_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Chọn từ ngân hàng",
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
																						"Câu 16 · Phần II – Đúng sai · Toán",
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
																							alignment: Alignment.center,
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFE8EFFB),
																							),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: TextField(
																								style: TextStyle(
																									color: Color(0xFF144497),
																									fontSize: 12,
																								),
																								onChanged: (value) { 
																									setState(() { textField1 = value; });
																								},
																								decoration: InputDecoration(
																									hintText: "Chỉ hiển thị câu hỏi dạng Đúng sai trong ngân hàng câu hỏi.",
																									isDense: true,
																									contentPadding: const EdgeInsets.all(10),
																									border: InputBorder.none,
																									focusedBorder: InputBorder.none,
																									filled: false,
																								),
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/y4tcxarq_expires_30_days.png",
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
																														setState(() { textField2 = value; });
																													},
																													decoration: InputDecoration(
																														hintText: "Tìm kiếm chuyên đề...",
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
																					InkWell(
                                            onTap: (){
                                              Navigator.push(context, MaterialPageRoute(builder: (context) => const De10ChonCauHoiDanhSach()));
                                            },
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Text(
																														"Hàm số và đồ thị",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 10),
																														child: Text(
																															"96 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 20,
																														height: 20,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/iv747tkl_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15, right: 35),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														margin: const EdgeInsets.only( right: 2),
																														width: 61,
																														height: 6,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFFF59E0B),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 49,
																														height: 6,
																														child: SizedBox(),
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Text(
																														"Mũ và Logarit",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 10),
																														child: Text(
																															"64 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 20,
																														height: 20,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/oaupby2f_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15, right: 35),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														margin: const EdgeInsets.only( right: 2),
																														width: 64,
																														height: 6,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFFF59E0B),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 45,
																														height: 6,
																														child: SizedBox(),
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Text(
																														"Nguyên hàm",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 10),
																														child: Text(
																															"72 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 20,
																														height: 20,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/up5frswb_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15, right: 35),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														margin: const EdgeInsets.only( right: 2),
																														width: 65,
																														height: 6,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFFF59E0B),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 49,
																														height: 6,
																														child: SizedBox(),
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Text(
																														"Hình học không gian",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 11),
																														child: Text(
																															"58 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 20,
																														height: 20,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/l3nfrkzj_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15, right: 35),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														margin: const EdgeInsets.only( right: 2),
																														width: 60,
																														height: 6,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFFF59E0B),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 50,
																														height: 6,
																														child: SizedBox(),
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Text(
																														"Tọa độ Oxyz",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 10),
																														child: Text(
																															"61 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 20,
																														height: 20,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1atbklau_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15, right: 35),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														margin: const EdgeInsets.only( right: 2),
																														width: 67,
																														height: 6,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFFF59E0B),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 43,
																														height: 6,
																														child: SizedBox(),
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.symmetric(vertical: 13),
																							margin: const EdgeInsets.only( bottom: 200),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15, right: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Text(
																														"Xác suất – Thống kê",
																														style: TextStyle(
																															color: Color(0xFF072C56),
																															fontSize: 15,
																															fontWeight: FontWeight.bold,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 10),
																														child: Text(
																															"48 câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 12,
																															),
																														),
																													),
																													Container(
																														width: 20,
																														height: 20,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4ed6d6ef_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15, right: 35),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFF14AE5C),
																														),
																														margin: const EdgeInsets.only( right: 2),
																														width: 73,
																														height: 6,
																														child: SizedBox(),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFFF59E0B),
																															),
																															margin: const EdgeInsets.only( right: 3),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 36,
																														height: 6,
																														child: SizedBox(),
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