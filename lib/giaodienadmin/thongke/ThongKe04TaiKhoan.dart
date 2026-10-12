import 'package:flutter/material.dart';
class ThongKe04TaiKhoan extends StatefulWidget {
	const ThongKe04TaiKhoan({super.key});
	@override
	ThongKe04TaiKhoanState createState() => ThongKe04TaiKhoanState();
}
class ThongKe04TaiKhoanState extends State<ThongKe04TaiKhoan> {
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
																		Container(
																			margin: const EdgeInsets.only( right: 18),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/99lbn7or_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Thống kê hệ thống",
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
															margin: const EdgeInsets.only( bottom: 66, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( bottom: 2),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 6),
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tổng quan",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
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
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Trường học",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFF0D99FF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Tài khoản",
																																style: TextStyle(
																																	color: Color(0xFFFFFFFF),
																																	fontSize: 13,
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
																					IntrinsicHeight(
																						child: Container(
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
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Nội dung",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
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
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													margin: const EdgeInsets.only( right: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Học tập",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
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
																														border: Border.all(
																															color: Color(0xFF000000),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(18),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 6),
																													width: double.infinity,
																													child: Column(
																														children: [
																															Text(
																																"Hệ thống",
																																style: TextStyle(
																																	color: Color(0xFF072C56),
																																	fontSize: 13,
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF000000),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(12),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.only( top: 10, bottom: 10, left: 15, right: 15),
																									child: Row(
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 9),
																												child: Text(
																													"📅 30 ngày gần nhất",
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 13,
																													),
																												),
																											),
																											Text(
																												"▾",
																												style: TextStyle(
																													color: Color(0xFF757575),
																													fontSize: 12,
																												),
																											),
																										]
																									),
																								),
																							),
																						),
																					),
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(12),
																										color: Color(0xFFD9F0F4),
																									),
																									padding: const EdgeInsets.only( top: 9, bottom: 9, left: 14, right: 14),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"⬇ Xuất báo cáo",
																												style: TextStyle(
																													color: Color(0xFF072C56),
																													fontSize: 13,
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFFDF7D6),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"1.284",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"Tổng tài khoản",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 2, bottom: 2, left: 8, right: 8),
																													margin: const EdgeInsets.only( left: 12),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"+8,4%",
																																style: TextStyle(
																																	color: Color(0xFF168763),
																																	fontSize: 11,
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
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFD4E8D1),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"962",
																												style: TextStyle(
																													color: Color(0xFF0E4974),
																													fontSize: 22,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 3, left: 12),
																											child: Text(
																												"Hoạt động 30 ngày",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFFFFFFFF),
																													),
																													padding: const EdgeInsets.only( top: 2, bottom: 2, left: 8, right: 8),
																													margin: const EdgeInsets.only( left: 12),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"75%",
																																style: TextStyle(
																																	color: Color(0xFF168763),
																																	fontSize: 11,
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
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(14),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Text(
																										"Tài khoản theo vai trò",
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
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 43, bottom: 43, left: 33, right: 33),
																												margin: const EdgeInsets.only( right: 14),
																												decoration: BoxDecoration(
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/bo46zeg6_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Column(
																																	children: [
																																		Text(
																																			"1.284",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 20,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																		Text(
																																			"tài khoản",
																																			style: TextStyle(
																																				color: Color(0xFF757575),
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
																																margin: const EdgeInsets.only( bottom: 7),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uetfhawd_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Học sinh",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"1.120",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 7),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9dr1gu0c_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Giáo viên",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"130",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 7),
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/t36l2scw_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Trưởng bộ môn",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"28",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																														IntrinsicHeight(
																															child: Container(
																																width: double.infinity,
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 8),
																																			width: 10,
																																			height: 10,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fwcxm9ve_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Text(
																																			"Quản trị viên",
																																			style: TextStyle(
																																				color: Color(0xFF000000),
																																				fontSize: 12,
																																			),
																																		),
																																		Expanded(
																																			child: Container(
																																				width: double.infinity,
																																				child: SizedBox(),
																																			),
																																		),
																																		Text(
																																			"6",
																																			style: TextStyle(
																																				color: Color(0xFF072C56),
																																				fontSize: 12,
																																				fontWeight: FontWeight.bold,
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
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.all(14),
																			margin: const EdgeInsets.only( bottom: 10),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Tài khoản mới theo tuần",
																										style: TextStyle(
																											color: Color(0xFF072C56),
																											fontSize: 14,
																											fontWeight: FontWeight.bold,
																										),
																									),
																									Text(
																										"4 tuần gần nhất",
																										style: TextStyle(
																											color: Color(0xFF757575),
																											fontSize: 11,
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( top: 33),
																												child: Column(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 4),
																															child: Text(
																																"52",
																																style: TextStyle(
																																	color: Color(0xFF0E4974),
																																	fontSize: 10,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(6),
																																color: Color(0xFF0D99FF),
																															),
																															margin: const EdgeInsets.only( bottom: 4),
																															width: 34,
																															height: 35,
																															child: SizedBox(),
																														),
																														Text(
																															"Tuần 1",
																															style: TextStyle(
																																color: Color(0xFF757575),
																																fontSize: 10,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( bottom: 1),
																												margin: const EdgeInsets.only( top: 17),
																												child: Column(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 4),
																															child: Text(
																																"76",
																																style: TextStyle(
																																	color: Color(0xFF0E4974),
																																	fontSize: 10,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(6),
																																color: Color(0xFF0D99FF),
																															),
																															margin: const EdgeInsets.only( bottom: 4),
																															width: 34,
																															height: 51,
																															child: SizedBox(),
																														),
																														Text(
																															"Tuần 2",
																															style: TextStyle(
																																color: Color(0xFF757575),
																																fontSize: 10,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( bottom: 1),
																												margin: const EdgeInsets.only( top: 25),
																												child: Column(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 4),
																															child: Text(
																																"64",
																																style: TextStyle(
																																	color: Color(0xFF0E4974),
																																	fontSize: 10,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(6),
																																color: Color(0xFF0D99FF),
																															),
																															margin: const EdgeInsets.only( bottom: 4),
																															width: 34,
																															height: 43,
																															child: SizedBox(),
																														),
																														Text(
																															"Tuần 3",
																															style: TextStyle(
																																color: Color(0xFF757575),
																																fontSize: 10,
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( top: 2),
																												child: Column(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 4),
																															child: Text(
																																"98",
																																style: TextStyle(
																																	color: Color(0xFF0E4974),
																																	fontSize: 10,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(6),
																																color: Color(0xFF072C56),
																															),
																															margin: const EdgeInsets.only( bottom: 4),
																															width: 34,
																															height: 66,
																															child: SizedBox(),
																														),
																														Text(
																															"Tuần 4",
																															style: TextStyle(
																																color: Color(0xFF757575),
																																fontSize: 10,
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
																	IntrinsicHeight(
																		child: Container(
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFDFF0DC),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								margin: const EdgeInsets.only( right: 10),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2, left: 12),
																											child: Text(
																												"1.241",
																												style: TextStyle(
																													color: Color(0xFF168763),
																													fontSize: 20,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"Đang hoạt động",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(15),
																									color: Color(0xFFF8D7D3),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 12),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 2, left: 12),
																											child: Text(
																												"43",
																												style: TextStyle(
																													color: Color(0xFFC0392B),
																													fontSize: 20,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( left: 12),
																											child: Text(
																												"Đang bị khóa",
																												style: TextStyle(
																													color: Color(0xFF4A5B6B),
																													fontSize: 12,
																												),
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
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFD8EFF4),
															padding: const EdgeInsets.only( top: 14, bottom: 14, left: 22, right: 22),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 41),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/m7l5qy9h_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Container(
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/e7hjzj3z_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2np6ae4l_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3r4r1guj_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/vk5dlh6m_expires_30_days.png",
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