import 'package:flutter/material.dart';
class TruongHoc15TaiKhoanThuocTruong extends StatefulWidget {
	const TruongHoc15TaiKhoanThuocTruong({super.key});
	@override
	TruongHoc15TaiKhoanThuocTruongState createState() => TruongHoc15TaiKhoanThuocTruongState();
}
class TruongHoc15TaiKhoanThuocTruongState extends State<TruongHoc15TaiKhoanThuocTruong> {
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
															padding: const EdgeInsets.only( top: 36),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 19, left: 27, right: 27),
																				width: double.infinity,
																				child: Row(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 18),
																							width: 35,
																							height: 35,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rxp4ur0g_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Container(
																							margin: const EdgeInsets.only( top: 3, right: 18),
																							child: Text(
																								"Tài khoản thuộc trường",
																								style: TextStyle(
																									color: Color(0xFF072C56),
																									fontSize: 20,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Container(
																							width: 35,
																							height: 35,
																							child: SizedBox(),
																						),
																					]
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
																						border: Border.all(
																							color: Color(0x7D000000),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(10),
																						color: Color(0x61D9D9D9),
																					),
																					padding: const EdgeInsets.only( top: 5, bottom: 5, left: 16, right: 16),
																					margin: const EdgeInsets.only( bottom: 17),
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
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ldnz3w7s_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							),
																						]
																					),
																				),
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
																			padding: const EdgeInsets.symmetric(vertical: 7),
																			margin: const EdgeInsets.only( bottom: 19, left: 16, right: 16),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 15, right: 8),
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r4refsq6_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Tìm kiếm theo tên, email, chức vụ,...",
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
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFF8EDED),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																												margin: const EdgeInsets.only( right: 12),
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/g05fg1vi_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"NA",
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
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7),
																														child: Text(
																															"Nguyễn Văn A",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																															),
																														),
																													),
																													Text(
																														"Giáo viên • Toán",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 19, right: 19),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"GV",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFDF7D6),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.all(14),
																												margin: const EdgeInsets.only( right: 12),
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/kyenw37k_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"LE",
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
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7, right: 95),
																														child: Text(
																															"Lê Thị E",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																															),
																														),
																													),
																													Text(
																														"Trưởng bộ môn • Ngữ văn",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 14, right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"TBM",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFDFF0DC),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																												margin: const EdgeInsets.only( right: 12),
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/208o7dyc_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"TB",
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
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7, right: 47),
																														child: Text(
																															"Trần Thị B",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																															),
																														),
																													),
																													Text(
																														"Học sinh • Lớp 11A2",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 20, right: 20),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"HS",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFF6E4F6),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 14, bottom: 14, left: 12, right: 12),
																												margin: const EdgeInsets.only( right: 12),
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ywychvt6_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"HC",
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
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7, right: 12),
																														child: Text(
																															"Hoàng Văn C",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																															),
																														),
																													),
																													Text(
																														"Giáo viên • Vật lý",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 19, right: 19),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"GV",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFEEF1F7),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																							margin: const EdgeInsets.only( bottom: 8),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																												margin: const EdgeInsets.only( right: 12),
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/bspjaa9l_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"PD",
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
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7, right: 34),
																														child: Text(
																															"Phạm Văn D",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																															),
																														),
																													),
																													Text(
																														"Học sinh • Lớp 10A1",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 20, right: 20),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"HS",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF000000),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFDFF0DC),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, left: 14, right: 14),
																							width: double.infinity,
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																												margin: const EdgeInsets.only( right: 12),
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																													image: DecorationImage(
																														image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/1s1ex7vo_expires_30_days.png"),
																														fit: BoxFit.fill
																													),
																												),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														Text(
																															"NF",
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
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													Container(
																														margin: const EdgeInsets.only( bottom: 7, right: 37),
																														child: Text(
																															"Nguyễn Văn F",
																															style: TextStyle(
																																color: Color(0xFF000000),
																																fontSize: 14,
																															),
																														),
																													),
																													Text(
																														"Trưởng bộ môn • Toán",
																														style: TextStyle(
																															color: Color(0xFF000000),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(10),
																														color: Color(0xFF97A9EA),
																													),
																													padding: const EdgeInsets.only( top: 4, bottom: 4, left: 14, right: 14),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Text(
																																"TBM",
																																style: TextStyle(
																																	color: Color(0xFF011D56),
																																	fontSize: 14,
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