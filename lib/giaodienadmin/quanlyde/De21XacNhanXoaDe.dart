import 'package:flutter/material.dart';
class De21XacNhanXoaDe extends StatefulWidget {
	const De21XacNhanXoaDe({super.key});
	@override
	De21XacNhanXoaDeState createState() => De21XacNhanXoaDeState();
}
class De21XacNhanXoaDeState extends State<De21XacNhanXoaDe> {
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
															color: Color(0x80000000),
															padding: const EdgeInsets.only( top: 292, bottom: 292, left: 40, right: 40),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(20),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 24),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(28),
																						),
																						margin: const EdgeInsets.only( bottom: 12),
																						width: 56,
																						height: 56,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(28),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6vy5r37o_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12),
																						child: Text(
																							"Xóa đề thi?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 20,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 31, right: 31),
																						width: double.infinity,
																						child: Text(
																							"Đề “Đề thi thử THPT 2026 – Toán (Đề 01)” sẽ bị xóa vĩnh viễn. Các câu hỏi trong ngân hàng không bị ảnh hưởng.",
																							style: TextStyle(
																								color: Color(0xFF6B7280),
																								fontSize: 14,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.symmetric(horizontal: 24),
																							width: double.infinity,
																							child: Row(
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
																													margin: const EdgeInsets.only( right: 12),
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
																											onTap: () { print('Pressed'); },
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFD92D20),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 12),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Xóa",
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