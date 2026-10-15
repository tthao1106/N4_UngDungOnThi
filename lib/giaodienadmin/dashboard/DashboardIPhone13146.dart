
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';
class DashboardIPhone13146 extends StatefulWidget {
  const DashboardIPhone13146({super.key});

  @override
  State<DashboardIPhone13146> createState() =>
      _DashboardIPhone13146State();
}

class _DashboardIPhone13146State
    extends State<DashboardIPhone13146> {
  int _selectedFilter = 0;

  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Có 12 tài khoản chờ duyệt',
      'subtitle': 'Cần kiểm tra và xử lý',
      'time': '10:34',
      'icon': Icons.person_add_alt_1,
      'color': _blue,
      'unread': true,
    },
    {
      'title': 'Đề mẫu “Thi thử môn Toán”',
      'subtitle': 'đã được duyệt',
      'time': '09:15',
      'icon': Icons.assignment_turned_in_outlined,
      'color': _green,
      'unread': true,
    },
    {
      'title': 'Hệ thống bảo trì lúc 22:00',
      'subtitle': 'ngày 30/9',
      'time': '18:00',
      'icon': Icons.build_outlined,
      'color': _blue,
      'unread': false,
    },
    {
      'title': 'Xuất hiện câu hỏi trùng lặp',
      'subtitle': 'Cần kiểm tra',
      'time': 'Hôm qua',
      'icon': Icons.content_copy,
      'color': _blue,
      'unread': false,
    },
    {
      'title': 'THPT Nguyễn Du',
      'subtitle': 'Đã thêm 2 tài khoản mới',
      'time': '28/09',
      'icon': Icons.school_outlined,
      'color': _blue,
      'unread': false,
    },
  ];

  List<Map<String, dynamic>> get _visibleNotifications {
    if (_selectedFilter == 1) {
      return _notifications
          .where((item) => item['unread'] == true)
          .toList();
    }
    return _notifications;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Column(
                  children: [
                    _header(),
                    _filters(),
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          isWide ? 24 : 15,
                          8,
                          isWide ? 24 : 15,
                          28,
                        ),
                        itemCount: _visibleNotifications.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          return _notificationCard(
                            _visibleNotifications[index],
                            isWide,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
      child: const Row(
        children: [
          Icon(
            Icons.notifications_none,
            color: _navy,
            size: 34,
          ),
          SizedBox(width: 18),
          Text(
            'Thông báo',
            style: TextStyle(
              color: _navy,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _filters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
      child: Row(
        children: [
          Expanded(
            child: _filterButton('Tất cả', 0),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _filterButton('Chưa đọc', 1),
          ),
        ],
      ),
    );
  }

  Widget _filterButton(String label, int index) {
    final selected = _selectedFilter == index;

    return Material(
      color: selected ? const Color(0xFF0E4974) : _white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          setState(() => _selectedFilter = index);
        },
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected
                  ? Colors.transparent
                  : const Color(0x33000000),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? _white : _green,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _notificationCard(
    Map<String, dynamic> item,
    bool isWide,
  ) {
    return Material(
      color: _white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          // TODO: Mở chi tiết thông báo.
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 20 : 13,
            vertical: 20,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0x33000000),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                item['icon'] as IconData,
                color: item['color'] as Color,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] as String,
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item['subtitle'] as String,
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(child: Text(
                item['time'] as String,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),)
            ],
          ),
        ),
      ),
    );
  }
}
class DashboardIPhone13146State extends State<DashboardIPhone13146> {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			key: const ValueKey('admin-notifications-all'),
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
																margin: const EdgeInsets.only( bottom: 49, left: 27),
																child: Row(
																	children: [
																		InkWell(
																			key: const ValueKey('admin-back-notifications-all'),
																			borderRadius: BorderRadius.circular(18),
																			onTap: () => Navigator.maybePop(context),
																			child: Container(
																				margin: const EdgeInsets.only( right: 22),
																				width: 35,
																				height: 35,
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ul1z2zeu_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			),
																		),
																		Text(
																			"Thông báo",
																			style: TextStyle(
																				color: Color(0xFF072C56),
																				fontSize: 24,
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
															margin: const EdgeInsets.only( bottom: 51, left: 37, right: 37),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: InkWell(
																			key: const ValueKey('admin-notifications-all-tab'),
																			onTap: () {},
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0xFF0E4974),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 8),
																					margin: const EdgeInsets.only( right: 13),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Tất cả",
																								style: TextStyle(
																									color: Color(0xFFFFFFFF),
																									fontSize: 20,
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
																			key: const ValueKey('admin-notifications-unread-tab'),
																			onTap: () => Navigator.pushReplacementNamed(
																				context,
																				AdminRouteNames.unreadNotifications,
																			),
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						border: Border.all(
																							color: Color(0x66000000),
																							width: 1,
																						),
																						borderRadius: BorderRadius.circular(15),
																						color: Color(0xFFFFFFFF),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 8),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Chưa đọc",
																								style: TextStyle(
																									color: Color(0xFF0A8118),
																									fontSize: 20,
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
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 13, right: 13),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 10),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zy61kvr6_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Có 12 tài khoản chờ duyệt",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 54),
																						child: Text(
																							"Cần kiểm tra và xử lý",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
																							),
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
																	Text(
																		"10 : 34",
																		style: TextStyle(
																			color: Color(0xFF000000),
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
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 13, right: 13),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 10),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2j663n3x_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 47),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"Đề mẫu “Thi thử môn Toán”",
																								style: TextStyle(
																									color: Color(0xFF144497),
																									fontSize: 14,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Text(
																							"đã được duyệt",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Text(
																		"09 : 15",
																		style: TextStyle(
																			color: Color(0xFF000000),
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
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 18, right: 18),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 6),
																		width: 29,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2nbmasn4_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Hệ thống bảo trì lúc 22:00",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 116),
																						child: Text(
																							"ngày 30/9",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
																							),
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
																	Text(
																		"18 : 00",
																		style: TextStyle(
																			color: Color(0xFF000000),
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
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 17, right: 17),
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 6),
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/he5f1t9c_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Xuất hiện câu hỏi trùng lặp",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 108),
																						child: Text(
																							"Cần kiểm tra",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
																							),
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
																	Text(
																		"Hôm qua",
																		style: TextStyle(
																			color: Color(0xFF000000),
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
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0x4D000000),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(10),
																color: Color(0xFFFFFFFF),
															),
															padding: const EdgeInsets.only( top: 24, bottom: 24, left: 20, right: 20),
															margin: const EdgeInsets.only( bottom: 48, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		margin: const EdgeInsets.only( right: 11),
																		width: 22,
																		height: 22,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/af46s2zn_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 5, right: 25),
																						child: Text(
																							"THPT Nguyễn Du",
																							style: TextStyle(
																								color: Color(0xFF144497),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Text(
																						"Đã thêm 2 tài khoản mới",
																						style: TextStyle(
																							color: Color(0xFF144497),
																							fontSize: 12,
																							fontWeight: FontWeight.bold,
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
																	Text(
																		"28/09",
																		style: TextStyle(
																			color: Color(0xFF000000),
																			fontSize: 14,
																			fontWeight: FontWeight.bold,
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
