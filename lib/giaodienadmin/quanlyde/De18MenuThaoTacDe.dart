import 'package:flutter/material.dart';
class De18MenuThaoTacDe extends StatefulWidget {
	const De18MenuThaoTacDe({super.key});
	@override
	De18MenuThaoTacDeState createState() => De18MenuThaoTacDeState();
}
class De18MenuThaoTacDeState extends State<De18MenuThaoTacDe> {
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
															padding: const EdgeInsets.only( top: 444),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.only(
																					topLeft: Radius.circular(24),
																					topRight: Radius.circular(24),
																				),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 24, bottom: 24, left: 20, right: 20),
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
																									Container(
																										margin: const EdgeInsets.only( right: 3),
																										child: Text(
																											"Thao tác",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 18,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											height: 1,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										width: 22,
																										height: 22,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wxhewafo_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(18),
																										),
																										margin: const EdgeInsets.only( right: 14),
																										width: 36,
																										height: 36,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(18),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/z5z62jot_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Text(
																										"Sửa đề",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(18),
																										),
																										margin: const EdgeInsets.only( right: 14),
																										width: 36,
																										height: 36,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(18),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gsfjrguw_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Text(
																										"Nhân bản đề",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(18),
																										),
																										margin: const EdgeInsets.only( right: 14),
																										width: 36,
																										height: 36,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(18),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/nqhewyps_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Text(
																										"Xuất đề (PDF / Word)",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(18),
																										),
																										margin: const EdgeInsets.only( right: 14),
																										width: 36,
																										height: 36,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(18),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fwg27wg9_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Text(
																										"Chia sẻ đề",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 15,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( top: 10, bottom: 10, left: 6, right: 6),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(18),
																										),
																										margin: const EdgeInsets.only( right: 14),
																										width: 36,
																										height: 36,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(18),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qxi1lmrb_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																									Text(
																										"Xóa đề",
																										style: TextStyle(
																											color: Color(0xFFD92D20),
																											fontSize: 15,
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