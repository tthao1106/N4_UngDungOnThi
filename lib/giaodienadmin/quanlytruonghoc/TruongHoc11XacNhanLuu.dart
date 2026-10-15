import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc10ChinhSua.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc12CapNhatThanhCong.dart';
class TruongHoc11XacNhanLuu extends StatefulWidget {
	const TruongHoc11XacNhanLuu({super.key});
	@override
	TruongHoc11XacNhanLuuState createState() => TruongHoc11XacNhanLuuState();
}
class TruongHoc11XacNhanLuuState extends State<TruongHoc11XacNhanLuu> {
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
															color: Color(0x80000000),
															padding: const EdgeInsets.only( top: 317, bottom: 317, left: 35, right: 35),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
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
																			padding: const EdgeInsets.symmetric(vertical: 23),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 18),
																						child: Text(
																							"Lưu thay đổi?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 18,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 52, left: 30, right: 30),
																						width: double.infinity,
																						child: Text(
																							"Bạn có chắc chắn muốn lưu thay đổi thông tin của trường THPT Nguyễn Du?",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.symmetric(horizontal: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: InkWell(
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc10ChinhSua()),); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0x33000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFEFD6D6),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 10),
																													margin: const EdgeInsets.only( right: 40),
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
																											onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc12CapNhatThanhCong()),); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xD10B7024),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 10),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Lưu",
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
