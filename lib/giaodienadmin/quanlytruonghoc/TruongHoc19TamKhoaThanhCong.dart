import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc01DanhSach.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc09ChiTietTruong.dart';
class TruongHoc19TamKhoaThanhCong extends StatefulWidget {
	const TruongHoc19TamKhoaThanhCong({super.key});
	@override
	TruongHoc19TamKhoaThanhCongState createState() => TruongHoc19TamKhoaThanhCongState();
}
class TruongHoc19TamKhoaThanhCongState extends State<TruongHoc19TamKhoaThanhCong> {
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
																margin: const EdgeInsets.only( bottom: 13, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			onTap: () { Navigator.maybePop(context); },
																			child: Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zwn97fr6_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		),
																		Text(
																			"Chi tiết trường học",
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
													IntrinsicHeight(
														child: Container(
															padding: const EdgeInsets.symmetric(vertical: 130),
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																children: [
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc09ChiTietTruong()),); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(48),
																						color: Color(0xFFD4E8D1),
																					),
																					padding: const EdgeInsets.only( top: 19, bottom: 19, left: 26, right: 26),
																					margin: const EdgeInsets.only( bottom: 12),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"✓",
																								style: TextStyle(
																									color: Color(0xFF168763),
																									fontSize: 48,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						]
																					),
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Đã tạm khóa thành công",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 20,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		child: Text(
																			"Trường THPT Nguyễn Du hiện ở trạng thái tạm khóa.",
																			style: TextStyle(
																				color: Color(0xFF4A5B6B),
																				fontSize: 13,
                                        
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		width: 100,
																		height: 12,
																		child: SizedBox(),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc09ChiTietTruong()),); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.only( bottom: 12, left: 30, right: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xem chi tiết trường",
																							style: TextStyle(
																								color: Color(0xFFFFFFFF),
																								fontSize: 15,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc01DanhSach()),); },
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
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				margin: const EdgeInsets.symmetric(horizontal: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Quay lại danh sách",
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
