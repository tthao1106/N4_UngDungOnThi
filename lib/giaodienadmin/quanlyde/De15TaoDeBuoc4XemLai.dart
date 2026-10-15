
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De16TaoDeThanhCong.dart';

const _navy = Color(0xFF072C56);
const _blue = Color(0xFF144497);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _bg = Color(0xFFF6F4F0);
const _border = Color(0xFFCBD5E1);

class De15TaoDeBuoc4XemLai extends StatefulWidget {
  const De15TaoDeBuoc4XemLai({super.key});

  @override
  State<De15TaoDeBuoc4XemLai> createState() =>
      _De15TaoDeBuoc4XemLaiState();
}

class _De15TaoDeBuoc4XemLaiState
    extends State<De15TaoDeBuoc4XemLai> {
  bool _shuffle = false;
  bool _createCodes = true;

  void _saveDraft() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const De01DanhSachDeThi(),
      ),
      (route) => route.isFirst,
    );
  }

  void _publish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const De16TaoDeThanhCong(),
      ),
    );
  }

  Widget _card({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _navy,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Container(
        constraints: const BoxConstraints(minHeight: 66),
        padding: const EdgeInsets.symmetric(
          horizontal: 4,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkRow(String text, {Color color = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle,
            color: _green,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              softWrap: true,
              style: TextStyle(
                color: color,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _switchRow(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Switch(
            value: value,
            activeThumbColor: _green,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _stepItem(
    String number,
    String label, {
    bool active = false,
  }) {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 11,
            backgroundColor:
                active ? _navy : const Color(0xFFE5E7EB),
            child: Text(
              number,
              style: TextStyle(
                color: active ? Colors.white : _grey,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: active ? _navy : _grey,
                fontSize: 10,
                fontWeight:
                    active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepBar() {
    return Row(
      children: [
        _stepItem('1', 'Thông tin'),
        const SizedBox(width: 4),
        _stepItem('2', 'Cấu trúc'),
        const SizedBox(width: 4),
        _stepItem('3', 'Chọn câu'),
        const SizedBox(width: 4),
        _stepItem('4', 'Xem lại', active: true),
      ],
    );
  }

  Widget _difficultyCard() {
    return _card(
      title: 'Ma trận độ khó',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: const Row(
              children: [
                Expanded(
                  flex: 8,
                  child: SizedBox(
                    height: 7,
                    child: ColoredBox(color: Color(0xFF14AE5C)),
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: SizedBox(
                    height: 7,
                    child: ColoredBox(color: Color(0xFF3B6FD4)),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: SizedBox(
                    height: 7,
                    child: ColoredBox(color: Color(0xFFF59E0B)),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 7,
                    child: ColoredBox(color: Color(0xFFD92D20)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 14,
            runSpacing: 8,
            children: [
              _Legend('Nhận biết 8', Color(0xFF14AE5C)),
              _Legend('Thông hiểu 7', Color(0xFF3B6FD4)),
              _Legend('Vận dụng 5', Color(0xFFF59E0B)),
              _Legend('Vận dụng cao 2', Color(0xFFD92D20)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomButtons({required bool narrow}) {
    final saveButton = OutlinedButton(
      onPressed: _saveDraft,
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF0B7124),
        backgroundColor: Colors.white,
        side: const BorderSide(color: Color(0xFF159D31)),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Text(
        'Lưu nháp',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );

    final publishButton = ElevatedButton.icon(
      onPressed: _publish,
      icon: const Icon(Icons.check_circle_outline, size: 18),
      label: const Text(
        'Xuất bản',
        textAlign: TextAlign.center,
      ),
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF0B7024),
        padding: const EdgeInsets.symmetric(vertical: 14),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    return Container(
      width: double.infinity,
      color: _bg,
      padding: EdgeInsets.fromLTRB(
        narrow ? 12 : 20,
        12,
        narrow ? 12 : 20,
        12,
      ),
      child: narrow
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: publishButton,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: saveButton,
                ),
              ],
            )
          : Row(
              children: [
                Expanded(child: saveButton),
                const SizedBox(width: 12),
                Expanded(child: publishButton),
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final narrow = width < 360;
        final horizontalPadding = width < 400 ? 12.0 : 20.0;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  color: _bg,
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    18,
                    horizontalPadding,
                    18,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: _navy,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 40,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Xem lại đề',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _navy,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 14,
                  ),
                  child: _stepBar(),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      16,
                    ),
                    children: [
                      _card(
                        title: 'Đề thi thử THPT 2026 – Toán (Đề 01)',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                _Tag(
                                  'Toán',
                                  Color(0xFFF8D7D3),
                                  Color(0xFFB42318),
                                ),
                                _Tag('Đề thi', _blue, Colors.white),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                _stat('22', 'câu'),
                                const SizedBox(width: 8),
                                _stat('90', 'phút'),
                                const SizedBox(width: 8),
                                _stat('10,0', 'điểm'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      _difficultyCard(),
                      _card(
                        title: 'Kiểm tra đề',
                        child: Column(
                          children: [
                            _checkRow(
                              'Đủ 12 / 4 / 6 câu theo cấu trúc THPT quốc gia',
                            ),
                            _checkRow('Tổng điểm đạt 10,0'),
                            _checkRow(
                              'Chuyên đề Hàm số và đồ thị chiếm 9/22 câu',
                              color: const Color(0xFFB45309),
                            ),
                          ],
                        ),
                      ),
                      _switchRow(
                        'Trộn thứ tự câu và phương án khi làm bài',
                        _shuffle,
                        (value) => setState(() => _shuffle = value),
                      ),
                      _switchRow(
                        'Tạo 4 mã đề (101 – 104)',
                        _createCodes,
                        (value) => setState(() => _createCodes = value),
                      ),
                    ],
                  ),
                ),
                _bottomButtons(narrow: narrow),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color background;
  final Color foreground;

  const _Tag(this.text, this.background, this.foreground);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: foreground,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final String text;
  final Color color;

  const _Legend(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            color: _grey,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _TaoDeThanhCongPage extends StatelessWidget {
  const _TaoDeThanhCongPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 48,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: _green,
                          size: 76,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Tạo đề thành công!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _navy,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Đề thi thử THPT 2026 – Toán (Đề 01)',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _grey,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const De01DanhSachDeThi(),
                                ),
                                (route) => route.isFirst,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                              ),
                            ),
                            child: const Text('Về danh sách đề'),
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Quay lại xem đề'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
class De15TaoDeBuoc4XemLaiState extends State<De15TaoDeBuoc4XemLai> {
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
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFFF6F4F0),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 36),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
														key: const ValueKey('admin-exam-back'),
														onTap: () => Navigator.maybePop(context),
														child: Container(
																						margin: const EdgeInsets.only( left: 27, right: 18),
																						width: 35,
																						height: 35,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/py8l6lor_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					)),
																					Text(
																						"Xem lại đề",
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
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 18, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							padding: const EdgeInsets.only( left: 6, right: 6),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/fraxoeba_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Thông tin",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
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
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mgfow621_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Cấu trúc",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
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
																												margin: const EdgeInsets.only( right: 14),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(11),
																															),
																															margin: const EdgeInsets.only( right: 5),
																															width: 22,
																															height: 22,
																															child: ClipRRect(
																																borderRadius: BorderRadius.circular(11),
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/eqgukuj4_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															)
																														),
																														Text(
																															"Chọn câu",
																															style: TextStyle(
																																color: Color(0xFF6B7280),
																																fontSize: 11,
																																fontWeight: FontWeight.bold,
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
																												child: Row(
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(11),
																																		color: Color(0xFF072C56),
																																	),
																																	padding: const EdgeInsets.only( top: 4, bottom: 4, left: 7, right: 7),
																																	margin: const EdgeInsets.only( right: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Text(
																																				"4",
																																				style: TextStyle(
																																					color: Color(0xFFFFFFFF),
																																					fontSize: 11,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														Text(
																															"Xem lại",
																															style: TextStyle(
																																color: Color(0xFF072C56),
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
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 10, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFFF8D7D3),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																margin: const EdgeInsets.only( right: 6),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Toán",
																																			style: TextStyle(
																																				color: Color(0xFFB42318),
																																				fontSize: 11,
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
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(12),
																																	color: Color(0xFF144497),
																																),
																																padding: const EdgeInsets.only( top: 4, bottom: 4, left: 10, right: 10),
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Text(
																																			"Đề thi",
																																			style: TextStyle(
																																				color: Color(0xFFFFFFFF),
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
																									Container(
																										margin: const EdgeInsets.only( bottom: 10, left: 15),
																										child: Text(
																											"Đề thi thử THPT 2026 – Toán (Đề 01)",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"22",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"câu",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																margin: const EdgeInsets.only( right: 8),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"90",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"phút",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																																	borderRadius: BorderRadius.circular(10),
																																	color: Color(0xFFF6F4F0),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 10),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 2),
																																			child: Text(
																																				"10,0",
																																				style: TextStyle(
																																					color: Color(0xFF072C56),
																																					fontSize: 18,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"điểm",
																																			style: TextStyle(
																																				color: Color(0xFF6B7280),
																																				fontSize: 11,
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
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 15),
																										child: Text(
																											"Ma trận độ khó",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF14AE5C),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Expanded(
																														child: Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.circular(3),
																																color: Color(0xFF3B6FD4),
																															),
																															margin: const EdgeInsets.only( right: 2),
																															height: 6,
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFF59E0B),
																														),
																														margin: const EdgeInsets.only( right: 3),
																														width: 70,
																														height: 6,
																														child: SizedBox(),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(3),
																															color: Color(0xFFD92D20),
																														),
																														width: 28,
																														height: 6,
																														child: SizedBox(),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( left: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( bottom: 4),
																																child: Row(
																																	children: [
																																		IntrinsicWidth(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					margin: const EdgeInsets.only( right: 12),
																																					child: Row(
																																						children: [
																																							Container(
																																								margin: const EdgeInsets.only( right: 5),
																																								width: 8,
																																								height: 8,
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/tb3odxwh_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							),
																																							Text(
																																								"Nhận biết 8",
																																								style: TextStyle(
																																									color: Color(0xFF6B7280),
																																									fontSize: 11,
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
																																					margin: const EdgeInsets.only( right: 12),
																																					child: Row(
																																						children: [
																																							Container(
																																								margin: const EdgeInsets.only( right: 5),
																																								width: 8,
																																								height: 8,
																																								child: Image.network(
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sh0lcfzt_expires_30_days.png",
																																									fit: BoxFit.fill,
																																								)
																																							),
																																							Text(
																																								"Thông hiểu 7",
																																								style: TextStyle(
																																									color: Color(0xFF6B7280),
																																									fontSize: 11,
																																								),
																																							),
																																						]
																																					),
																																				),
																																			),
																																		),
																																		IntrinsicWidth(
																																			child: IntrinsicHeight(
																																				child: Row(
																																					children: [
																																						Container(
																																							margin: const EdgeInsets.only( right: 5),
																																							width: 8,
																																							height: 8,
																																							child: Image.network(
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/nkit9l0k_expires_30_days.png",
																																								fit: BoxFit.fill,
																																							)
																																						),
																																						Text(
																																							"Vận dụng 5",
																																							style: TextStyle(
																																								color: Color(0xFF6B7280),
																																								fontSize: 11,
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
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Row(
																																children: [
																																	Container(
																																		margin: const EdgeInsets.only( right: 5),
																																		width: 8,
																																		height: 8,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2azz2ilr_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Text(
																																		"Vận dụng cao 2",
																																		style: TextStyle(
																																			color: Color(0xFF6B7280),
																																			fontSize: 11,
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
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFF174D94),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(15),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 8, left: 15),
																										child: Text(
																											"Kiểm tra đề",
																											style: TextStyle(
																												color: Color(0xFF072C56),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 8, left: 15),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 8),
																															width: 18,
																															height: 18,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ziepmpiu_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Text(
																															"Đủ 12 / 4 / 6 câu theo cấu trúc THPT quốc gia",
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
																									IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( bottom: 8, left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 8),
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/a1srk26c_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Tổng điểm đạt 10,0",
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
																											margin: const EdgeInsets.only( left: 15),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 8),
																														width: 18,
																														height: 18,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/snwvgbog_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Text(
																														"Chuyên đề Hàm số và đồ thị chiếm 9/22 câu",
																														style: TextStyle(
																															color: Color(0xFFB45309),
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
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 10),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Trộn thứ tự câu và phương án khi làm bài",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										width: 40,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/z2gdhnvz_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										)
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFCBD5E1),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(10),
																								color: Color(0xFFFFFFFF),
																							),
																							padding: const EdgeInsets.all(13),
																							margin: const EdgeInsets.only( bottom: 131),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									Text(
																										"Tạo 4 mã đề (101 – 104)",
																										style: TextStyle(
																											color: Color(0xFF000000),
																											fontSize: 13,
																										),
																									),
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(11),
																										),
																										width: 40,
																										height: 22,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(11),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/sj0v0sbw_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
																			color: Color(0xFFF6F4F0),
																			padding: const EdgeInsets.only( top: 12, bottom: 28, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Expanded(
																						child: InkWell(
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF159D31),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xFFFFFFFF),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 13),
																									margin: const EdgeInsets.only( right: 16),
																									width: double.infinity,
																									child: Column(
																										children: [
																											Text(
																												"Lưu nháp",
																												style: TextStyle(
																													color: Color(0xFF0B7124),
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
																							onTap: () { print('Pressed'); },
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(10),
																										color: Color(0xD10B7024),
																									),
																									padding: const EdgeInsets.symmetric(vertical: 12),
																									width: double.infinity,
																									child: Row(
																										mainAxisAlignment: MainAxisAlignment.center,
																										children: [
																											Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(10),
																												),
																												margin: const EdgeInsets.only( right: 8),
																												width: 18,
																												height: 18,
																												child: ClipRRect(
																													borderRadius: BorderRadius.circular(10),
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/18hwywut_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												)
																											),
																											Text(
																												"Xuất bản",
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
