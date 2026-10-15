import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc03BoLoc.dart';
class TruongHoc04KhongCoKetQua extends StatefulWidget {
	const TruongHoc04KhongCoKetQua({super.key});
	@override
	TruongHoc04KhongCoKetQuaState createState() => TruongHoc04KhongCoKetQuaState();
}
class TruongHoc04KhongCoKetQuaState extends State<TruongHoc04KhongCoKetQua> {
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
																margin: const EdgeInsets.only( bottom: 19, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			onTap: () { Navigator.maybePop(context); },
																			child: Container(
																				margin: const EdgeInsets.only( right: 18),
																				width: 35,
																				height: 35,
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3jdpq9y4_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			),
																		),
																		Text(
																			"Quản lý trường học",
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
															margin: const EdgeInsets.only( bottom: 17),
															width: double.infinity,
															child: Column(
																children: [
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc03BoLoc()),); },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0x7D000000),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0x61D9D9D9),
																					),
																					padding: const EdgeInsets.only( top: 5, bottom: 5, left: 16, right: 16),
																					child: Row(
																						children: [
																							Container(
																								margin: const EdgeInsets.only( right: 194),
																								child: Text(
																									"Tất cả",
																									style: TextStyle(
																										color: Color(0xFF000000),
																										fontSize: 16,
																									),
																								),
																							),
																							Container(
																								width: 16,
																								height: 16,
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0onfaqfz_expires_30_days.png",
																									fit: BoxFit.fill,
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
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x80000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFFFFFF),
															),
															margin: const EdgeInsets.only( bottom: 19, left: 16, right: 16),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( left: 15, right: 8),
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/as688q9r_expires_30_days.png",
																			fit: BoxFit.fill,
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
																						hintText: "Xyz",
																						isDense: true,
																						contentPadding: const EdgeInsets.symmetric(vertical: 11),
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
															padding: const EdgeInsets.only( top: 74),
															margin: const EdgeInsets.only( bottom: 75, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 25),
																		width: 90,
																		height: 90,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ribp8zzc_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 8),
																		child: Text(
																			"Không tìm thấy trường học",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 18,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 254),
																		child: Text(
																			"Hãy thử từ khóa khác hoặc xóa bộ lọc",
																			style: TextStyle(
																				color: Color(0xFF6B7280),
																				fontSize: 14,
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 13),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.end,
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 15),
																		width: 70,
																		height: 70,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/b7uvlnpr_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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
