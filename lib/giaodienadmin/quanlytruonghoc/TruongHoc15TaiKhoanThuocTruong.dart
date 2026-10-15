import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc16LocTaiKhoanGVTBMHS .dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc17TimKiemTaiKhoan.dart';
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
																						InkWell(
																							onTap: () { Navigator.maybePop(context); },
																							child: Container(
																							margin: const EdgeInsets.only( right: 18),
																							width: 35,
																							height: 35,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rxp4ur0g_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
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
																		onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc16LocTaiKhoanGVTBMHS()),); },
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
																					InkWell(
																						onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TruongHoc17TimKiemTaiKhoan()),); },
																						child: Container(
																						margin: const EdgeInsets.only( left: 15, right: 8),
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/r4refsq6_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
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
																					_buildAccountCard(backgroundColor: const Color(0xFFF8EDED), avatarImageUrl: "g05fg1vi_expires_30_days.png", initials: "NA", avatarPadding: const EdgeInsets.only(top: 14, bottom: 14, left: 12, right: 12), name: "Nguyễn Văn A", subtitle: "Giáo viên • Toán", nameRightMargin: 0, badge: "GV", badgeHorizontalPadding: 19, bottomMargin: 8, detailsAlignment: CrossAxisAlignment.center),
																					_buildAccountCard(backgroundColor: const Color(0xFFFDF7D6), avatarImageUrl: "kyenw37k_expires_30_days.png", initials: "LE", avatarPadding: const EdgeInsets.all(14), name: "Lê Thị E", subtitle: "Trường bộ môn • Ngữ văn", nameRightMargin: 95, badge: "TBM", badgeHorizontalPadding: 14, bottomMargin: 8, detailsAlignment: CrossAxisAlignment.start),
																					_buildAccountCard(backgroundColor: const Color(0xFFDFF0DC), avatarImageUrl: "208o7dyc_expires_30_days.png", initials: "TB", avatarPadding: const EdgeInsets.only(top: 14, bottom: 14, left: 13, right: 13), name: "Trần Thị B", subtitle: "Học sinh • Lớp 12A2", nameRightMargin: 47, badge: "HS", badgeHorizontalPadding: 20, bottomMargin: 8, detailsAlignment: CrossAxisAlignment.start),
																					_buildAccountCard(backgroundColor: const Color(0xFFF6E4F6), avatarImageUrl: "ywychvt6_expires_30_days.png", initials: "HS", avatarPadding: const EdgeInsets.only(top: 14, bottom: 14, left: 12, right: 12), name: "Hoàng Văn C", subtitle: "GiÃ¡o viÃªn â€¢ Váº­t lÃ½", nameRightMargin: 12, badge: "GV", badgeHorizontalPadding: 19, bottomMargin: 8, detailsAlignment: CrossAxisAlignment.start),
																					_buildAccountCard(backgroundColor: const Color(0xFFEEF1F7), avatarImageUrl: "bspjaa9l_expires_30_days.png", initials: "HS", avatarPadding: const EdgeInsets.only(top: 14, bottom: 14, left: 13, right: 13), name: "Phạm Văn D", subtitle: "Học sinh • Lớp 12A1", nameRightMargin: 34, badge: "HS", badgeHorizontalPadding: 20, bottomMargin: 8, detailsAlignment: CrossAxisAlignment.start),
																					_buildAccountCard(backgroundColor: const Color(0xFFDFF0DC), avatarImageUrl: "1s1ex7vo_expires_30_days.png", initials: "NF", avatarPadding: const EdgeInsets.only(top: 14, bottom: 14, left: 13, right: 13), name: "Nguyễn Văn F", subtitle: "Trường bộ môn • Toán", nameRightMargin: 37, badge: "TBM", badgeHorizontalPadding: 14, bottomMargin: 0, detailsAlignment: CrossAxisAlignment.start),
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
	Widget _buildAccountCard({
		required Color backgroundColor,
		required String avatarImageUrl,
		required String initials,
		required EdgeInsets avatarPadding,
		required String name,
		required String subtitle,
		required double nameRightMargin,
		required String badge,
		required double badgeHorizontalPadding,
		required double bottomMargin,
		required CrossAxisAlignment detailsAlignment,
	}) {
		return IntrinsicHeight(
			child: Container(
				decoration: BoxDecoration(
					border: Border.all(color: const Color(0xFF000000), width: 1),
					borderRadius: BorderRadius.circular(10),
					color: backgroundColor,
				),
				padding: const EdgeInsets.only(top: 15, bottom: 15, left: 14, right: 14),
				margin: EdgeInsets.only(bottom: bottomMargin),
				width: double.infinity,
				child: Row(
					children: [
						IntrinsicWidth(
							child: IntrinsicHeight(
								child: Container(
									padding: avatarPadding,
									margin: const EdgeInsets.only(right: 12),
									decoration: BoxDecoration(
										borderRadius: BorderRadius.circular(10),
										image: DecorationImage(
											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/$avatarImageUrl"),
											fit: BoxFit.fill,
										),
									),
									child: Column(
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Text(
												initials,
												style: const TextStyle(
													color: Color(0xFF072C56),
													fontSize: 14,
													fontWeight: FontWeight.bold,
												),
											),
										],
									),
								),
							),
						),
						IntrinsicWidth(
							child: IntrinsicHeight(
								child: Column(
									crossAxisAlignment: detailsAlignment,
									children: [
										Container(
											margin: EdgeInsets.only(bottom: 7, right: nameRightMargin),
											child: Text(
												name,
												style: const TextStyle(color: Color(0xFF000000), fontSize: 14),
											),
										),
										Text(
											subtitle,
											style: const TextStyle(color: Color(0xFF000000), fontSize: 12),
										),
									],
								),
							),
						),
						Expanded(
							child: Container(width: double.infinity, child: const SizedBox()),
						),
						InkWell(
							onTap: () { print('Pressed'); },
							child: IntrinsicWidth(
								child: IntrinsicHeight(
									child: Container(
										decoration: BoxDecoration(
											borderRadius: BorderRadius.circular(10),
											color: const Color(0xFF97A9EA),
										),
										padding: EdgeInsets.only(top: 4, bottom: 4, left: badgeHorizontalPadding, right: badgeHorizontalPadding),
										child: Column(
											crossAxisAlignment: CrossAxisAlignment.start,
											children: [
												Text(
													badge,
													style: const TextStyle(
														color: Color(0xFF011D56),
														fontSize: 14,
														fontWeight: FontWeight.bold,
													),
												),
											],
										),
									),
								),
							),
						),
					],
				),
			),
		);
	}
}
