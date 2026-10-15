import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytailieu/TaiLieu02DanhSachChuyenDe.dart';
class TaiLieu01DanhSachMon extends StatefulWidget {
	const TaiLieu01DanhSachMon({super.key});
	@override
	TaiLieu01DanhSachMonState createState() => TaiLieu01DanhSachMonState();
}
class TaiLieu01DanhSachMonState extends State<TaiLieu01DanhSachMon> {
	final List<_SubjectItem> _subjects = const [
		_SubjectItem('Toán', '8 chuyên đề • 42 tài liệu', Color(0xFFF8EDED)),
		_SubjectItem('Ngữ văn', '6 chuyên đề • 28 tài liệu', Color(0xFFDFF0DC)),
		_SubjectItem('Tiếng Anh', '7 chuyên đề • 35 tài liệu', Color(0xFFFDF7D6)),
		_SubjectItem('Vật lí', '7 chuyên đề • 31 tài liệu', Color(0xFFF6E4F6)),
		_SubjectItem('Hóa học', '6 chuyên đề • 26 tài liệu', Color(0xFFEEF1F7)),
		_SubjectItem('Sinh học', '6 chuyên đề • 24 tài liệu', Color(0xFFDFF0DC)),
		_SubjectItem('Lịch sử', '5 chuyên đề • 19 tài liệu', Color(0xFFFDF7D6)),
	];
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				bottom: false,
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
																		InkWell(
																			key: const ValueKey('admin-back-documents'),
																			borderRadius: BorderRadius.circular(18),
																			onTap: () => Navigator.maybePop(context),
																			child: Container(
																				margin: const EdgeInsets.only( right: 18),
																				width: 35,
																				height: 35,
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7qt2jnge_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			),
																		),
																		Text(
																			"Tài liệu chung",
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
															margin: const EdgeInsets.only( bottom: 122, left: 15, right: 15),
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
																				borderRadius: BorderRadius.circular(15),
																				color: Color(0xFFFFFFFF),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 11),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( left: 15, right: 8),
																						child: Text(
																							"🔍",
																							style: TextStyle(
																								color: Color(0xFF000000),
																								fontSize: 14,
																							),
																						),
																					),
																					Text(
																						"Tìm kiếm môn học...",
																						style: TextStyle(
																							color: Color(0xFF000000),
																							fontSize: 14,
																						),
																					),
																				]
																			),
																		),
																	),
																	..._subjects.map(_subjectCard),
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
			bottomNavigationBar: SafeArea(
				top: false,
				child: const AdminClassicBottomNavigation(
					currentIndex: 1,
					allowActiveTap: true,
				),
			),
		);
	}
	Widget _subjectCard(_SubjectItem subject) {
		return 																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFF000000),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(10),
																				color: subject.color,
																			),
																			padding: const EdgeInsets.all(15),
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 3),
																											child: InkWell(
																												onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiLieu02DanhSachChuyenDe())); },
																												child: Text(
																													subject.name,
																													style: TextStyle(
																														color: Color(0xFF000000),
																														fontSize: 14,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																										),
																										Text(
																											subject.subtitle,
																											style: TextStyle(
																												color: Color(0xFF4A5B6B),
																												fontSize: 12,
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					InkWell(
																						onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const TaiLieu02DanhSachChuyenDe())); },
																						child: Text(
																							"›",
																							style: TextStyle(
																								color: Color(0xFF0A3694),
																								fontSize: 22,
																							),
																						),
																					),
																				]
																			),
																		),
																	);
	}

}

class _SubjectItem {
	const _SubjectItem(this.name, this.subtitle, this.color);

	final String name;
	final String subtitle;
	final Color color;
}
