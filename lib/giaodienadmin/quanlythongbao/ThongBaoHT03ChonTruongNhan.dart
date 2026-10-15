import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT04XacNhanGui.dart';
class ThongBaoHT03ChonTruongNhan extends StatefulWidget {
	const ThongBaoHT03ChonTruongNhan({super.key});
	@override
	ThongBaoHT03ChonTruongNhanState createState() => ThongBaoHT03ChonTruongNhanState();
}
class ThongBaoHT03ChonTruongNhanState extends State<ThongBaoHT03ChonTruongNhan> {
	final List<String> _schoolNames = List.filled(6, '');
	static const List<String> _schoolHints = [
		"THPT Nguyễn Du • Hà Nội",
		"THPT Lê Quý Đôn • Hải Phòng",
		"THPT Lê Lợi • Hà Tĩnh",
		"THPT Minh Khai • TP.HCM",
		"THPT Phan Chu Trinh • Đà Nẵng",
		"THPT Trần Phú • Hà Nội",
	];

	Widget _schoolField(String hint, ValueChanged<String> onChanged) {
		return IntrinsicHeight(
			child: Container(
				decoration: BoxDecoration(
					border: Border.all(color: Color(0xFF000000), width: 1),
					borderRadius: BorderRadius.circular(10),
					color: Color(0xFFFFFFFF),
				),
				margin: const EdgeInsets.only(bottom: 12),
				width: double.infinity,
				child: Row(
					children: [
						Container(
							decoration: BoxDecoration(
								borderRadius: BorderRadius.circular(5),
								color: Color(0xFF0D99FF),
							),
							padding: const EdgeInsets.only(top: 2, bottom: 2, left: 4, right: 4),
							margin: const EdgeInsets.only(left: 15, right: 10),
							child: Text(
								"✅",
								style: TextStyle(
									color: Color(0xFFFFFFFF),
									fontSize: 14,
									fontWeight: FontWeight.bold,
								),
							),
						),
						Expanded(
							child: Container(
								alignment: Alignment.center,
								margin: const EdgeInsets.only(right: 4),
								width: double.infinity,
								child: TextField(
									style: TextStyle(color: Color(0xFF000000), fontSize: 14),
									onChanged: onChanged,
									decoration: InputDecoration(
										hintText: hint,
										isDense: true,
										contentPadding: const EdgeInsets.symmetric(vertical: 15),
										border: InputBorder.none,
										focusedBorder: InputBorder.none,
										filled: false,
									),
								),
							),
						),
					],
				),
			),
		);
	}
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9qfba3d1_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		),
																		Text(
																			"Chọn trường nhận thông báo",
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
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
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
																			padding: const EdgeInsets.symmetric(vertical: 11),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 15, right: 8),
																						child: Text(
																							"🔍",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Text(
																						"Tìm kiếm trường...",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 14,
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.symmetric(vertical: 4),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(5),
																									color: Color(0xFF0D99FF),
																								),
																								padding: const EdgeInsets.only( top: 2, bottom: 2, left: 4, right: 4),
																								margin: const EdgeInsets.only( right: 10),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"✅",
																											style: TextStyle(
																												color: Color(0xFFFFFFFF),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Text(
																						"Chọn tất cả (24 trường)",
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
							..._schoolHints.asMap().entries.map((entry) {
								return _schoolField(
									entry.value,
									(value) => setState(() => _schoolNames[entry.key] = value),
								);
							}),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12),
																		height: 4,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	InkWell(
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const ThongBaoHT04XacNhanGui()),); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(15),
																					color: Color(0xFF0D99FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Xác nhận (24 trường)",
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
