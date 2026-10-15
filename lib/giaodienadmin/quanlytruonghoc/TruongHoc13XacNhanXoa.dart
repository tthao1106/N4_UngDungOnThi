import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc09ChiTietTruong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc14XoaThanhCong.dart';
class TruongHoc13XacNhanXoa extends StatefulWidget {
	const TruongHoc13XacNhanXoa({super.key});
	@override
	TruongHoc13XacNhanXoaState createState() => TruongHoc13XacNhanXoaState();
}
class TruongHoc13XacNhanXoaState extends State<TruongHoc13XacNhanXoa> {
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
															padding: const EdgeInsets.only( top: 146),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 23),
																		width: 150,
																		height: 150,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kvzm8nk5_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 45, left: 35, right: 35),
																		width: double.infinity,
																		child: Text(
																			"Bạn có chắc chắn muốn xóa trường THPT Nguyễn Du?",
																			style: TextStyle(
																				color: Color(0xFF0A2E7B),
																				fontSize: 24,
																				fontWeight: FontWeight.bold,
																			),
																			textAlign: TextAlign.center,
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc14XoaThanhCong()),); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xA3E10C0C),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.only( bottom: 38, left: 38, right: 38),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xóa trường",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 30,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc09ChiTietTruong()),); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					border: Border.all(
																						color: Color(0x82000000),
																						width: 1,
																					),
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFFF8EEEE),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.only( bottom: 169, left: 36, right: 36),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Hủy",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 30,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 37, left: 33, right: 33),
																		width: double.infinity,
																		child: Text(
																			"Toàn bộ dữ liệu và tài khoản thuộc trường sẽ bị xóa vĩnh viễn",
																			style: TextStyle(
																				color: Color(0xFFB10E0E),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																			textAlign: TextAlign.center,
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
