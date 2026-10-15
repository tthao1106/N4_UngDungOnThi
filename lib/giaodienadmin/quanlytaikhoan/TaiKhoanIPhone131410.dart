import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131415.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone13149.dart';
class TaiKhoanIPhone131410 extends StatefulWidget {
	const TaiKhoanIPhone131410({super.key});
	@override
	TaiKhoanIPhone131410State createState() => TaiKhoanIPhone131410State();
}
class TaiKhoanIPhone131410State extends State<TaiKhoanIPhone131410> {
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
															padding: const EdgeInsets.only( top: 141),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 3),
																		width: 130,
																		height: 130,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/b13mxl6y_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 6),
																		child: Text(
																			"Thêm tài khoản thành công",
																			style: TextStyle(
																				color: Color(0xFF076823),
																				fontSize: 26,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 84),
																		child: Text(
																			"Tài khoản...... đã được thêm vào danh sách",
																			style: TextStyle(
																				color: Color(0xFF1F9436),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	InkWell(
																		onTap: () { 
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=> const TaiKhoanIPhone13149())); 
                                     },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0x82139036),
																					),
																					padding: const EdgeInsets.only( top: 13, bottom: 13, left: 52, right: 52),
																					margin: const EdgeInsets.only( bottom: 29),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Quay lại danh sách",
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
																		onTap: () { 
                                      Navigator.push(context, MaterialPageRoute(builder: (conext)=> const TaiKhoanIPhone131415()));
                                    },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0xD9159C30),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.only( top: 13, bottom: 13, left: 45, right: 45),
																					margin: const EdgeInsets.only( bottom: 48),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Thêm tài khoản khác",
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