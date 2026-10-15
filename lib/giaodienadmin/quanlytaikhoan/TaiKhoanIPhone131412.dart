import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131411.dart';
class TaiKhoanIPhone131412 extends StatefulWidget {
	const TaiKhoanIPhone131412({super.key});
	@override
	TaiKhoanIPhone131412State createState() => TaiKhoanIPhone131412State();
}
class TaiKhoanIPhone131412State extends State<TaiKhoanIPhone131412> {
	String textField1 = '';
	String textField2 = '';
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
																margin: const EdgeInsets.only( bottom: 77, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qw4kss5s_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Thông tin đăng nhập",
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
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x992540D8),
																	width: 2,
																),
																borderRadius: BorderRadius.circular(15),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 13),
															margin: const EdgeInsets.only( bottom: 23, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 1, left: 40, right: 25),
																			width: double.infinity,
																			child: Row(
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 3, bottom: 3, left: 8, right: 8),
																								margin: const EdgeInsets.only( right: 8),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/usjx7t3t_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"1",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: Container(
																							color: Color(0xFF5DDA76),
																							margin: const EdgeInsets.only( right: 7),
																							height: 2,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																								margin: const EdgeInsets.only( right: 7),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/lclcgy75_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"2",
																											style: TextStyle(
																												color: Color(0xFF000000),
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: Container(
																							color: Color(0xFFD9D9D9),
																							margin: const EdgeInsets.only( right: 4),
																							height: 2,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 3, bottom: 3, left: 7, right: 7),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/jevqhfbv_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"3",
																											style: TextStyle(
																												color: Color(0xFF000000),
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 24, left: 19, right: 19),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Điền thông tin",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 10,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Text(
																						"Thông tin đăng nhập",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 10,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Text(
																						"Xác nhận",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 10,
																							fontWeight: FontWeight.bold,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12, left: 25),
																		child: Text(
																			"Email",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			alignment: Alignment.center,
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x80000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0x40D9D9D9),
																			),
																			margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																			width: double.infinity,
																			child: TextField(
																				style: TextStyle(
																					color: Color(0xFF000000),
																					fontSize: 16,
																					fontWeight: FontWeight.bold,
																				),
																				onChanged: (value) { 
																					setState(() { textField1 = value; });
																				},
																				decoration: InputDecoration(
																					hintText: "Lấy thông tin từ trang 1",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 12, left: 26),
																		child: Text(
																			"Số điện thoại",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			alignment: Alignment.center,
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x80000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0x40D9D9D9),
																			),
																			margin: const EdgeInsets.only( bottom: 12, left: 16, right: 16),
																			width: double.infinity,
																			child: TextField(
																				style: TextStyle(
																					color: Color(0xFF000000),
																					fontSize: 16,
																					fontWeight: FontWeight.bold,
																				),
																				onChanged: (value) { 
																					setState(() { textField2 = value; });
																				},
																				decoration: InputDecoration(
																					hintText: "Lấy thông tin từ trang 1",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 10, bottom: 10, left: 23, right: 23),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 13, left: 25),
																		child: Text(
																			"Mật khẩu",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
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
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0x40D9D9D9),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 5),
																			margin: const EdgeInsets.only( bottom: 60, left: 16, right: 16),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 23),
																						child: Text(
																							"Nhập mật khẩu",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 8),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qkhqwq0x_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Column(
																children: [
																	InkWell(
																		onTap: () { 
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => TaiKhoanIPhone131411()));
                                     },
																		child: IntrinsicWidth(
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0xFF728EE9),
																					),
																					padding: const EdgeInsets.only( top: 11, bottom: 11, left: 58, right: 58),
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							Text(
																								"Tiếp theo",
																								style: TextStyle(
																									color: Color(0xFF0E2C97),
																									fontSize: 18,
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