import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu03DanhSachTaiLieu.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu05ChiTietTaiLieu.dart';
class TaiLieu06XacNhanXoa extends StatefulWidget {
	const TaiLieu06XacNhanXoa({super.key});
	@override
	TaiLieu06XacNhanXoaState createState() => TaiLieu06XacNhanXoaState();
}
class TaiLieu06XacNhanXoaState extends State<TaiLieu06XacNhanXoa> {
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
															padding: const EdgeInsets.only( top: 302, bottom: 302, left: 30, right: 30),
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
																							"Xóa tài liệu?",
																							style: TextStyle(
																								color: Color(0xFF072C56),
																								fontSize: 17,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 12, left: 26, right: 26),
																						width: double.infinity,
																						child: Text(
																							"Tài liệu “Tóm tắt lý thuyết hàm số” sẽ bị xóa khỏi chuyên đề Hàm số và đồ thị. Học sinh sẽ không còn truy cập được.",
																							style: TextStyle(
																								color: Color(0xFF4A5B6B),
																								fontSize: 13,
																							),
																							textAlign: TextAlign.center,
																						),
																					),
_actionButton(label: 'Xóa tài liệu', backgroundColor: Color(0xFFC0392B), textColor: Color(0xFFFFFFFF), margin: const EdgeInsets.only(bottom: 12, left: 20, right: 20), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiLieu03DanhSachTaiLieu()),); }),
_actionButton(label: 'Hủy', backgroundColor: Color(0xFFFFFFFF), textColor: Color(0xFF072C56), margin: const EdgeInsets.symmetric(horizontal: 20), outlined: true, onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiLieu05ChiTietTaiLieu()),); }),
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
	Widget _actionButton({
	  required String label,
	  required Color backgroundColor,
	  required Color textColor,
	  required EdgeInsetsGeometry margin,
	  required VoidCallback onTap,
	  bool outlined = false,
	}) {
		return 																					InkWell(
																						onTap: onTap,
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
												border: outlined ? Border.all(color: Color(0xFF000000), width: 1) : null,
																									borderRadius: BorderRadius.circular(15),
																									color: backgroundColor,
																								),
																								padding: const EdgeInsets.symmetric(vertical: 14),
																								margin: margin,
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											label,
																											style: TextStyle(
																												color: textColor,
																												fontSize: 15,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																					);
	}
}
