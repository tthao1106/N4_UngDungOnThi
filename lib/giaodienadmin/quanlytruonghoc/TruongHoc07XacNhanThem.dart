import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc06ThemTruongThongTinBoSung.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc08ThemThanhCong.dart';
class TruongHoc07XacNhanThem extends StatefulWidget {
	const TruongHoc07XacNhanThem({super.key});
	@override
	TruongHoc07XacNhanThemState createState() => TruongHoc07XacNhanThemState();
}
class TruongHoc07XacNhanThemState extends State<TruongHoc07XacNhanThem> {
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
															padding: const EdgeInsets.only( top: 49),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 1),
																				child: Row(
																					children: [
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.only( top: 7, bottom: 7, left: 8, right: 8),
																									margin: const EdgeInsets.only( right: 8),
																									decoration: BoxDecoration(
																										image: DecorationImage(
																											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sqov99y9_expires_30_days.png"),
																											fit: BoxFit.fill
																										),
																									),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"1",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										]
																									),
																								),
																							),
																						),
																						Container(
																							color: Color(0xFF5DDA76),
																							margin: const EdgeInsets.only( right: 7),
																							width: 89,
																							height: 2,
																							child: SizedBox(),
																						),
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.all(7),
																									margin: const EdgeInsets.only( right: 7),
																									decoration: BoxDecoration(
																										image: DecorationImage(
																											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/w7gbo8f9_expires_30_days.png"),
																											fit: BoxFit.fill
																										),
																									),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"2",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 15,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										]
																									),
																								),
																							),
																						),
																						Container(
																							color: Color(0xFF5DDA76),
																							margin: const EdgeInsets.only( right: 4),
																							width: 95,
																							height: 2,
																							child: SizedBox(),
																						),
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.all(7),
																									decoration: BoxDecoration(
																										image: DecorationImage(
																											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/54cb76k8_expires_30_days.png"),
																											fit: BoxFit.fill
																										),
																									),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"3",
																												style: TextStyle(
																													color: Color(0xFF000000),
																													fontSize: 15,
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 13, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 46),
																						child: Text(
																							"Thông tin cơ bản",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 10,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"Thông tin bổ sung",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 10,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Text(
																						"Xác nhận",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 10,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 8),
																		child: Text(
																			"Xác nhận thông tin",
																			style: TextStyle(
																				color: Color(0xFF096D26),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0x75AEE0F5),
																			),
																			padding: const EdgeInsets.only( top: 24),
																			margin: const EdgeInsets.only( bottom: 50, left: 35, right: 35),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 23, left: 19),
																								child: Row(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 9),
																											width: 65,
																											height: 65,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/18mlngau_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Container(
																											margin: const EdgeInsets.only( top: 16),
																											child: Text(
																												"Thông tin trường học",
																												style: TextStyle(
																													color: Color(0xFF0D2A8B),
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
																					Container(
																						margin: const EdgeInsets.only( bottom: 13, left: 24),
																						child: Text(
																							"Tên trường: THPT Nguyễn Du",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 16, left: 24),
																						child: Text(
																							"Mã trường: NDU-001",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 13, left: 24),
																						child: Text(
																							"Địa chỉ: Số 1 Đường Láng, Đống Đa",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 16, left: 24),
																						child: Text(
																							"Tỉnh / TP: Hà Nội",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 13, left: 24),
																						child: Text(
																							"Cấp học: THPT",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 16, left: 24),
																						child: Text(
																							"Số điện thoại: 0123456789",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 16, left: 24),
																						child: Text(
																							"Hiệu trưởng: Nguyễn Văn A",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 41, left: 24),
																						child: Text(
																							"Email: thptnguyendu@edu.vn",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 48),
																				child: Row(
																					children: [
																						InkWell(
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc06ThemTruongThongTinBoSung()),); },
																							child: IntrinsicWidth(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0x3B000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0x99A7D1EF),
																										),
																										padding: const EdgeInsets.only( top: 10, bottom: 10, left: 30, right: 30),
																										margin: const EdgeInsets.only( right: 47),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Quay lại ",
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 16,
																													),
																												),
																											]
																										),
																									),
																								),
																							),
																						),
																						InkWell(
																							onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc08ThemThanhCong()),); },
																							child: IntrinsicWidth(
																								child: IntrinsicHeight(
																									child: Container(
																										decoration: BoxDecoration(
																											border: Border.all(
																												color: Color(0x3B000000),
																												width: 1,
																											),
																											borderRadius: BorderRadius.circular(10),
																											color: Color(0xFFA6E5B8),
																										),
																										padding: const EdgeInsets.only( top: 10, bottom: 10, left: 25, right: 25),
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Text(
																													"Xác nhận ",
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 16,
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
