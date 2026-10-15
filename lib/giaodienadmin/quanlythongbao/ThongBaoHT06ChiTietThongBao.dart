import 'package:flutter/material.dart';

class _RoleReadData {
  const _RoleReadData(
    this.label,
    this.percentage, {
    this.barWidth,
    this.trackRightPadding,
    this.showTrack = true,
    this.withBottomMargin = true,
  });
  final String label;
  final String percentage;
  final double? barWidth;
  final double? trackRightPadding;
  final bool showTrack;
  final bool withBottomMargin;
}

class ThongBaoHT06ChiTietThongBao extends StatefulWidget {
  const ThongBaoHT06ChiTietThongBao({super.key});
  @override
  ThongBaoHT06ChiTietThongBaoState createState() =>
      ThongBaoHT06ChiTietThongBaoState();
}

class ThongBaoHT06ChiTietThongBaoState
    extends State<ThongBaoHT06ChiTietThongBao> {
  Widget _metricCard(
    String value,
    String label,
    Color color, {
    bool withRightMargin = false,
  }) {
    return Expanded(
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: color,
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: withRightMargin ? const EdgeInsets.only(right: 12) : null,
          width: double.infinity,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 2),
                child: Text(
                  value,
                  style: TextStyle(
                    color: Color(0xFF0E4974),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                label,
                style: TextStyle(color: Color(0xFF4A5B6B), fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleReadCard(_RoleReadData role) {
    final progressBar = Container(
      color: Color(0xFF0D99FF),
      height: 8,
      width: role.barWidth ?? double.infinity,
      child: SizedBox(),
    );
    final progress = role.showTrack
        ? IntrinsicHeight(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Color(0xFFEEF1F7),
              ),
              padding: role.trackRightPadding == null
                  ? EdgeInsets.zero
                  : EdgeInsets.only(right: role.trackRightPadding!),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [progressBar],
              ),
            ),
          )
        : progressBar;
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: Color(0xFFFFFFFF),
        ),
        padding: const EdgeInsets.only(
          top: 13,
          bottom: 13,
          left: 15,
          right: 15,
        ),
        margin: role.withBottomMargin
            ? const EdgeInsets.only(bottom: 12)
            : null,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicHeight(
              child: Container(
                margin: const EdgeInsets.only(bottom: 6),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      role.label,
                      style: TextStyle(color: Color(0xFF000000), fontSize: 13),
                    ),
                    Text(
                      role.percentage,
                      style: TextStyle(
                        color: Color(0xFF0E4974),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            progress,
          ],
        ),
      ),
    );
  }

  Widget _footerIcon(String imageUrl, {double size = 30, double? rightMargin}) {
    return Container(
      margin: rightMargin == null ? null : EdgeInsets.only(right: rightMargin),
      width: size,
      height: size,
      child: Image.network(imageUrl, fit: BoxFit.fill),
    );
  }

  Widget _footerSpacer() {
    return Expanded(
      child: Container(width: double.infinity, child: SizedBox()),
    );
  }

  Widget _buildFooter() {
    return IntrinsicHeight(
      child: Container(
        color: Color(0xFFD8EFF4),
        padding: const EdgeInsets.only(
          top: 14,
          bottom: 14,
          left: 21,
          right: 21,
        ),
        width: double.infinity,
        child: Row(
          children: [
            _footerIcon(
              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/9h62e07j_expires_30_days.png",
              rightMargin: 41,
            ),
            _footerIcon(
              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/398wxrgb_expires_30_days.png",
              size: 25,
            ),
            _footerSpacer(),
            _footerIcon(
              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/pki0cq07_expires_30_days.png",
            ),
            _footerSpacer(),
            _footerIcon(
              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/v7g5r44f_expires_30_days.png",
            ),
            _footerSpacer(),
            _footerIcon(
              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/01vx1alw_expires_30_days.png",
            ),
          ],
        ),
      ),
    );
  }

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
                      padding: const EdgeInsets.only(top: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicWidth(
                            child: IntrinsicHeight(
                              child: Container(
                                margin: const EdgeInsets.only(
                                  bottom: 13,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.maybePop(context);
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/is6s1oqi_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Chi tiết thông báo",
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 218,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Color(0xFFD9F0F4),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 6,
                                              left: 14,
                                            ),
                                            child: Text(
                                              "Bảo trì hệ thống đêm 15/09",
                                              style: TextStyle(
                                                color: Color(0xFF072C56),
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 6,
                                              left: 14,
                                            ),
                                            width: double.infinity,
                                            child: Text(
                                              "Hệ thống bảo trì từ 23:00 đến 01:00. Vui lòng lưu bài làm trước thời gian này.",
                                              style: TextStyle(
                                                color: Color(0xFF072C56),
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 14,
                                            ),
                                            child: Text(
                                              "Gửi 10/09/2026 08:00 • Tất cả 24 trường",
                                              style: TextStyle(
                                                color: Color(0xFF4A5B6B),
                                                fontSize: 11,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          _metricCard(
                                            "1.284",
                                            "Đã gửi",
                                            Color(0xFFD4E8D1),
                                            withRightMargin: true,
                                          ),
                                          _metricCard(
                                            "1.201",
                                            "Đã nhận",
                                            Color(0xFFFDF7D6),
                                            withRightMargin: true,
                                          ),
                                          _metricCard(
                                            "874",
                                            "Đã đọc",
                                            Color(0xFFF6E4F6),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: Text(
                                      "Tỷ lệ đọc theo vai trò",
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  ...const <_RoleReadData>[
                                    _RoleReadData(
                                      "Học sinh",
                                      "72%",
                                      barWidth: 239,
                                    ),
                                    _RoleReadData(
                                      "Giáo viên",
                                      "88%",
                                      trackRightPadding: 40,
                                    ),
                                    _RoleReadData(
                                      "Trường bộ môn",
                                      "95%",
                                      trackRightPadding: 17,
                                    ),
                                    _RoleReadData(
                                      "Quản trị viên",
                                      "100%",
                                      showTrack: false,
                                      withBottomMargin: false,
                                    ),
                                  ].map(_roleReadCard),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
