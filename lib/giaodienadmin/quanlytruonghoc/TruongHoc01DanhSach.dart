import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc02TimKiem.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc03BoLoc.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc05ThemTruongThongTinCoBan.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc09ChiTietTruong.dart';

class TruongHoc01DanhSach extends StatefulWidget {
  const TruongHoc01DanhSach({super.key});
  @override
  TruongHoc01DanhSachState createState() => TruongHoc01DanhSachState();
}

class TruongHoc01DanhSachState extends State<TruongHoc01DanhSach> {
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
                                  bottom: 19,
                                  left: 27,
                                ),
                                child: Row(
                                  children: [
                                    InkWell(
                                      key: const ValueKey('admin-back-schools'),
                                      borderRadius: BorderRadius.circular(18),
                                      onTap: () => Navigator.maybePop(context),
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ooqr5ks9_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Quản lý trường học",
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
                              margin: const EdgeInsets.only(bottom: 17),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TruongHoc03BoLoc(),
                                        ),
                                      );
                                    },
                                    child: IntrinsicWidth(
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0x7D000000),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            color: Color(0x61D9D9D9),
                                          ),
                                          padding: const EdgeInsets.only(
                                            top: 5,
                                            bottom: 5,
                                            left: 16,
                                            right: 16,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                margin: const EdgeInsets.only(
                                                  right: 194,
                                                ),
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
                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rn85qda3_expires_30_days.png",
                                                  fit: BoxFit.fill,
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
                              margin: const EdgeInsets.only(
                                bottom: 19,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TruongHoc02TimKiem(),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        left: 15,
                                        right: 8,
                                      ),
                                      width: 25,
                                      height: 25,
                                      child: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6459di51_expires_30_days.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Tìm kiếm theo tên, tỉnh / thành phố,...",
                                    style: TextStyle(
                                      color: Color(0xFF000000),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 75,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (final school in _schoolCards)
                                    _buildSchoolCard(school),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 13),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TruongHoc05ThemTruongThongTinCoBan(),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(right: 15),
                                      width: 70,
                                      height: 70,
                                      child: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/oh7c3sny_expires_30_days.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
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
            ],
          ),
        ),
      ),
    );
  }

  static const _schoolCards = <_SchoolListCardData>[
    _SchoolListCardData(
      name: "THPT Nguyễn Du",
      summary: "Hà Nội • 86 GV • 1.250 HS",
      image: "gq4k21sv_expires_30_days.png",
      backgroundColor: Color(0xFFF8EDED),
    ),
    _SchoolListCardData(
      name: "THPT Lê Quý Đôn",
      summary: "Hải Phòng • 74 GV • 1.080 HS",
      image: "0xsl9ns1_expires_30_days.png",
      backgroundColor: Color(0xFFDFF0DC),
    ),
    _SchoolListCardData(
      name: "THPT Lê Lợi",
      summary: "Hà Tĩnh • 52 GV • 860 HS",
      image: "sgnl6ho2_expires_30_days.png",
      backgroundColor: Color(0xFFFDF7D6),
    ),
    _SchoolListCardData(
      name: "THPT Minh Khai",
      summary: "TP.HCM • 91 GV • 1.420 HS",
      image: "rarea1m7_expires_30_days.png",
      backgroundColor: Color(0xFFF6E4F6),
    ),
    _SchoolListCardData(
      name: "THPT Phan Chu Trinh",
      summary: "Đà Nẵng • 63 GV • 970 HS",
      image: "zqrrarmk_expires_30_days.png",
      backgroundColor: Color(0xFFEEF1F7),
      status: "Tạm khóa",
      detailsAlignment: CrossAxisAlignment.center,
    ),
    _SchoolListCardData(
      name: "THPT Trần Phú",
      summary: "Hà Nội • 68 GV • 1.100 HS",
      image: "32t4wp3r_expires_30_days.png",
      backgroundColor: Color(0xFFDFF0DC),
    ),
  ];

  Widget _buildSchoolCard(_SchoolListCardData school) {
    final isLocked = school.status == "Tạm khóa";
    final statusColor = isLocked
        ? const Color(0xFFC0392B)
        : const Color(0xFF168763);
    final statusBackground = isLocked
        ? const Color(0xFFF8D7D3)
        : const Color(0xFFD4E8D1);
    final details = Column(
      crossAxisAlignment: school.detailsAlignment,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 7),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TruongHoc09ChiTietTruong(),
                ),
              );
            },
            child: Text(
              school.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF000000),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Text(
          school.summary,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Color(0xFF000000), fontSize: 12),
        ),
      ],
    );

    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: school.backgroundColor,
        ),
        padding: const EdgeInsets.only(
          top: 17,
          bottom: 17,
          left: 12,
          right: 12,
        ),
        margin: const EdgeInsets.only(bottom: 8),
        width: double.infinity,
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              margin: const EdgeInsets.only(right: 12),
              width: 40,
              height: 40,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/${school.image}",
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: details,
              ),
            ),
            IntrinsicWidth(
              child: IntrinsicHeight(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: statusBackground,
                  ),
                  padding: const EdgeInsets.only(
                    top: 4,
                    bottom: 4,
                    left: 10,
                    right: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        school.status,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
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

class _SchoolListCardData {
  const _SchoolListCardData({
    required this.name,
    required this.summary,
    required this.image,
    required this.backgroundColor,
    this.status = "Hoạt động",
    this.detailsAlignment = CrossAxisAlignment.start,
  });

  final String name;
  final String summary;
  final String image;
  final Color backgroundColor;
  final String status;
  final CrossAxisAlignment detailsAlignment;
}
