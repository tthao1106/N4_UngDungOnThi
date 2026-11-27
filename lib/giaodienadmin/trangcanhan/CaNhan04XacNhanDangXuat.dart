import 'package:flutter/material.dart';
import 'package:ungdungonthi/api/api_service.dart';
import 'package:ungdungonthi/dangnhaptaikhoan/DangNhap.dart';
import 'package:ungdungonthi/services/auth_service.dart';
class CaNhan04XacNhanDangXuat extends StatefulWidget {
	const CaNhan04XacNhanDangXuat({super.key});
	@override
	CaNhan04XacNhanDangXuatState createState() => CaNhan04XacNhanDangXuatState();
}
class CaNhan04XacNhanDangXuatState extends State<CaNhan04XacNhanDangXuat> {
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
															color: Color(0x70000000),
															padding: const EdgeInsets.only( top: 310, bottom: 310, left: 30, right: 30),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 21),
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 12),
																						child: Text(
																							"Đăng xuất?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 17,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 29, right: 29),
																						width: double.infinity,
																						child: Text(
																							"Bạn sẽ cần đăng nhập lại để tiếp tục quản trị hệ thống.",
																							style: TextStyle(
																								color: Color(0xFF4A5B6B),
																								fontSize: 13,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
																					InkWell(
																						onTap: () async {
                                              final messenger = ScaffoldMessenger.of(context);
                                              final warning = await AuthService.logout();
                                              if (!mounted) return;
                                              ApiService.token = null;
                                              ApiService.fullName = null;
                                              ApiService.email = null;
                                              ApiService.roleName = null;
                                              Navigator.pushAndRemoveUntil(
                                                this.context,
                                                MaterialPageRoute(builder: (context) => const DangNhap()),
                                                (_) => false,
                                              );
                                              if (warning != null) {
                                                messenger.showSnackBar(
                                                  SnackBar(content: Text(warning)),
                                                );
                                              }
                                             },
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFC0392B),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Đăng xuất",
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
																						onTap: () {
                                              Navigator.pop(context);
                                             },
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
																								margin: const EdgeInsets.symmetric(horizontal: 20),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Hủy",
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