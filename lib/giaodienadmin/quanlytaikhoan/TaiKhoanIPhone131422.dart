import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131414.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytaikhoan/TaiKhoanIPhone131423.dart';
class TaiKhoanIPhone131422 extends StatefulWidget {
	const TaiKhoanIPhone131422({super.key});
	@override
	TaiKhoanIPhone131422State createState() => TaiKhoanIPhone131422State();
}
class TaiKhoanIPhone131422State extends State<TaiKhoanIPhone131422> {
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
											padding: const EdgeInsets.symmetric(vertical: 40),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 15, left: 27),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 22),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/g8t8xliw_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Chi tiết tài khoản",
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
																	color: Color(0x66000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 20, bottom: 20, left: 15, right: 15),
															margin: const EdgeInsets.only( bottom: 9, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 14),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 19),
																						width: 75,
																						height: 75,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wd32py2d_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Expanded(
																															child: Container(
																																margin: const EdgeInsets.only( right: 25),
																																width: double.infinity,
																																child: Text(
																																	"Nguyễn Văn A",
																																	style: TextStyle(
																																		color: Color(0xFF000000),
																																		fontSize: 15,
																																	),
																																),
																															),
																														),
																														Expanded(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		border: Border.all(
																																			color: Color(0xFF149B3A),
																																			width: 1,
																																		),
																																		borderRadius: BorderRadius.circular(10),
																																		color: Color(0xFFB6F1C2),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 2),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"Đang hoạt động",
																																				style: TextStyle(
																																					color: Color(0xFF037110),
																																					fontSize: 12,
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
																										Text(
																											"Giáo viên • Hà Nội",
																											style: TextStyle(
																												color: Color(0xFF0D31CF),
																												fontSize: 15,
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
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(10),
																				color: Color(0x3BD9D9D9),
																			),
																			padding: const EdgeInsets.only( top: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 21, left: 9),
																						child: Text(
																							"Thông tin tài khoản",
																							style: TextStyle(
																								color: Color(0xFF062564),
																								fontSize: 16,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 25, left: 21),
																						child: Text(
																							"Họ tên : Nguyễn Văn A",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 27, left: 20),
																						child: Text(
																							"Email: nguyenvana@gmail.com",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 30, left: 21),
																						child: Text(
																							"Số điện thoại: 0123456789",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 30, left: 20),
																						child: Text(
																							"Trường: THPT Nguyễn Du",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 37, left: 20),
																						child: Text(
																							"Môn giảng dạy: Toán",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 15,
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
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x40000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xADE6F1FB),
															),
															padding: const EdgeInsets.only( top: 10, bottom: 10, left: 15),
															margin: const EdgeInsets.only( bottom: 15, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 5),
																		child: Text(
																			"Ngày tạo tài khoản",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 14,
																			),
																		),
																	),
																	Text(
																		"12/09/2026  15 : 45",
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
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x33000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0x7DC2EFC3),
															),
															padding: const EdgeInsets.only( top: 10, right: 13),
															margin: const EdgeInsets.only( bottom: 21, left: 20, right: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 14, left: 11),
																		child: Text(
																			"Lịch sử hoạt động",
																			style: TextStyle(
																				color: Color(0xFF000000),
																				fontSize: 15,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x2E000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0x66D9D9D9),
																			),
																			padding: const EdgeInsets.only( top: 2, bottom: 2, left: 12, right: 12),
																			margin: const EdgeInsets.only( bottom: 8, left: 13),
																			width: double.infinity,
																			child: Row(
  children: [
    Expanded(
      child: Text(
        "Đăng nhập lần cuối  01/10/2026",
        style: const TextStyle(
          color: Color(0xFF000000),
          fontSize: 13,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    ),
    const SizedBox(width: 8),
    const Text(
      "7 : 30",
      style: TextStyle(
        color: Color(0xFF000000),
        fontSize: 13,
      ),
    ),
  ],
),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0x2E000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0x66D9D9D9),
																			),
																			padding: const EdgeInsets.only( top: 3, bottom: 3, left: 10, right: 10),
																			margin: const EdgeInsets.only( bottom: 8, left: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Thêm thành công 1 đề ",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 13,
																						),
																					),
																					Text(
																						"01/10",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 13,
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
																					color: Color(0x2E000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0x66D9D9D9),
																			),
																			padding: const EdgeInsets.only( top: 1, bottom: 1, left: 11, right: 11),
																			margin: const EdgeInsets.only( bottom: 32, left: 13),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Sửa hai câu hỏi trùng lặp ",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 13,
																						),
																					),
																					Text(
																						"20/09",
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
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.symmetric(horizontal: 31),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: InkWell(
																			onTap: () { 
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => TaiKhoanIPhone131423()));
                                       },
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(5),
																						color: Color(0xFF17449E),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 10),
																					margin: const EdgeInsets.only( right: 28),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Chỉnh sửa",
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
																	Expanded(
																		child: InkWell(
																			onTap: () { 
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => TaiKhoanIPhone131414()));
                                     },
                                       
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(5),
																						color: Color(0xDED71212),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 10),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Khóa tài khoản",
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