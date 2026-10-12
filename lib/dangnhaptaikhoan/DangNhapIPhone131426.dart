import 'package:flutter/material.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhapIphone131427.dart';

class DangNhapIPhone131426 extends StatefulWidget {
	const DangNhapIPhone131426({super.key});
	@override
	DangNhapIPhone131426State createState() => DangNhapIPhone131426State();
}
class DangNhapIPhone131426State extends State<DangNhapIPhone131426> {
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
										color: Color(0xFFF6F3F0),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0x66000000),
															padding: const EdgeInsets.only( top: 222, bottom: 222, left: 24, right: 24),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xBF000000),
																					width: 1,
																				),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.only( top: 31),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 12),
																							width: double.infinity,
																							child: Column(
																								children: [
																									Container(
																										width: 60,
																										height: 60,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/dm4xer6r_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 24, left: 42),
																						child: Text(
																							"Chọn tài khoản để tiếp tục ứng dụng",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						color: Color(0x33000000),
																						margin: const EdgeInsets.only( bottom: 11, left: 23, right: 23),
																						height: 1,
																						width: double.infinity,
																						child: SizedBox(),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 12, left: 24),
																								child: Row(
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 6, right: 6),
																													margin: const EdgeInsets.only( right: 9),
																													decoration: BoxDecoration(
																														image: DecorationImage(
																															image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ye0r73p5_expires_30_days.png"),
																															fit: BoxFit.fill
																														),
																													),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"MA",
																																style: TextStyle(
																																	color: Color(0xFF153FA2),
																																	fontSize: 15,
																																),
																															),
																														]
																													),
																												),
																											),
																										),
																										InkWell(
                                                            onTap: () {
                                                              Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) => DangNhapIPhone131427(),
                                                                ),
                                                              );
                                                            },
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 51),
																															child: Text(
																																"Nguyễn Minh A",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 15,
																																),
																															),
																														),
																														Text(
																															"anguyenminh@gmail.com",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 13,
																															),
																														),
																													]
																												),
																											
                                              ),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						color: Color(0x33000000),
																						margin: const EdgeInsets.only( bottom: 8, left: 23, right: 23),
																						height: 1,
																						width: double.infinity,
																						child: SizedBox(),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 13, left: 24),
																								child: Row(
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 6, right: 6),
																													margin: const EdgeInsets.only( right: 9),
																													decoration: BoxDecoration(
																														image: DecorationImage(
																															image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6kwtkrtm_expires_30_days.png"),
																															fit: BoxFit.fill
																														),
																													),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"QB",
																																style: TextStyle(
																																	color: Color(0xFF6E27A0),
																																	fontSize: 15,
																																),
																															),
																														]
																													),
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 52),
																															child: Text(
																																"Trần Quốc B",
																																style: TextStyle(
																																	color: Color(0xFF000000),
																																	fontSize: 15,
																																),
																															),
																														),
																														Text(
																															"btranquoc@gmail.com",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 13,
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
																					),
																					Container(
																						color: Color(0x33000000),
																						margin: const EdgeInsets.only( bottom: 8, left: 23, right: 23),
																						height: 1,
																						width: double.infinity,
																						child: SizedBox(),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 11, left: 24),
																								child: Row(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( right: 9),
																											width: 35,
																											height: 35,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/s3h6urab_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Text(
																											"Dùng tài khoản khác",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 13,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						color: Color(0x33000000),
																						margin: const EdgeInsets.only( bottom: 9, left: 23, right: 23),
																						height: 1,
																						width: double.infinity,
																						child: SizedBox(),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 11, left: 20, right: 35),
																						width: double.infinity,
																						child: Text(
																							"Để tiếp tục, Google sẽ chia sẻ tên, địa chỉ email và ảnh hồ sơ của bạn với Tên ứng dụng. Xem Chính sách quyền riêng tư và Điều khoản dịch vụ.",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 10,
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 13, left: 19, right: 19),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Text(
																										"Tiếng Việt",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 10,
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 26),
																										child: Text(
																											"Trợ giúp",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 10,
																											),
																										),
																									),
																									Text(
																										"Quyền riêng tư",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 10,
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