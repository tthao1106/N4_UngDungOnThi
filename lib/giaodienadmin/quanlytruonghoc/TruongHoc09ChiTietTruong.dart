import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc10ChinhSua.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc13XacNhanXoa.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc15TaiKhoanThuocTruong.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc18XacNhanTamKhoa.dart';

class TruongHoc09ChiTietTruong extends StatefulWidget {
  const TruongHoc09ChiTietTruong({super.key});
  @override
  TruongHoc09ChiTietTruongState createState() =>
      TruongHoc09ChiTietTruongState();
}

class TruongHoc09ChiTietTruongState extends State<TruongHoc09ChiTietTruong> {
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
                                  bottom: 15,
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
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gmwvtqpp_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Chi tiết trường học ",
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
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xFF174D94),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                color: Color(0xFFFFFFFF),
                              ),
                              padding: const EdgeInsets.only(
                                top: 22,
                                bottom: 33,
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 16,
                                left: 20,
                                right: 20,
                              ),
                              width: double.infinity,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    width: 64,
                                    height: 64,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cz7gm0ya_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  IntrinsicWidth(
                                    child: IntrinsicHeight(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 4,
                                            ),
                                            child: Text(
                                              "THPT Nguyễn Du",
                                              style: TextStyle(
                                                color: Color(0xFF072C56),
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 13,
                                            ),
                                            child: Text(
                                              "Hà Nội • Mã trường: NDU-001",
                                              style: TextStyle(
                                                color: Color(0xFF000000),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          IntrinsicWidth(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  color: Color(0xFFD4E8D1),
                                                ),
                                                padding: const EdgeInsets.only(
                                                  top: 4,
                                                  bottom: 4,
                                                  left: 10,
                                                  right: 10,
                                                ),
                                                margin: const EdgeInsets.only(
                                                  left: 52,
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Hoạt động",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF168763,
                                                        ),
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 16,
                                left: 20,
                                right: 20,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xFF174D94),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          color: Color(0xFFFFFFFF),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 15,
                                        ),
                                        margin: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 3,
                                                left: 16,
                                              ),
                                              child: Text(
                                                "86",
                                                style: TextStyle(
                                                  color: Color(0xFF072C56),
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const TruongHoc15TaiKhoanThuocTruong(),
                                                  ),
                                                );
                                              },
                                              child: Container(
                                                margin: const EdgeInsets.only(
                                                  left: 16,
                                                ),
                                                child: Text(
                                                  "Giáo viên",
                                                  style: TextStyle(
                                                    color: Color(0xFF144497),
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xFF174D94),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          color: Color(0xFFFFFFFF),
                                        ),
                                        padding: const EdgeInsets.only(
                                          top: 15,
                                          bottom: 15,
                                          left: 16,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 3,
                                              ),
                                              child: Text(
                                                "1.250",
                                                style: TextStyle(
                                                  color: Color(0xFF072C56),
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "Học sinh",
                                              style: TextStyle(
                                                color: Color(0xFF144497),
                                                fontSize: 14,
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
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              margin: const EdgeInsets.only(
                                bottom: 132,
                                left: 20,
                                right: 20,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      bottom: 17,
                                      left: 15,
                                    ),
                                    child: Text(
                                      "Thông tin trường",
                                      style: TextStyle(
                                        color: Color(0xFF072C56),
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  ..._buildInfoFields(),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 8,
                                left: 31,
                                right: 31,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TruongHoc10ChinhSua(),
                                          ),
                                        );
                                      },
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                            color: Color(0xFF17449E),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                          margin: const EdgeInsets.only(
                                            right: 28,
                                          ),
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
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TruongHoc18XacNhanTamKhoa(),
                                          ),
                                        );
                                      },
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                            color: Color(0xDED71212),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                          width: double.infinity,
                                          child: Column(
                                            children: [
                                              Text(
                                                "Khóa trường",
                                                style: TextStyle(
                                                  color: Color(0xFFFFFFFF),
                                                  fontSize: 16,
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
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 19),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TruongHoc13XacNhanXoa(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "Xóa trường",
                                      style: TextStyle(
                                        color: Color(0xFFC0392B),
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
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

  List<Widget> _buildInfoFields() {
    const fields = [
      ['Mã trường', 'NDU-001'],
      ['Tỉnh / TP', 'Hà Nội'],
      ['Địa chỉ', 'Số 1 Đường Láng, Quận Đống Đa'],
      ['Email liên hệ', 'thptnguyendu@edu.vn'],
      ['Số điện thoại', '0123456789'],
    ];

    return [
      for (var index = 0; index < fields.length; index++) ...[
        Container(
          margin: const EdgeInsets.only(bottom: 3, left: 15),
          child: Text(
            fields[index][0],
            style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
          ),
        ),
        Container(
          margin: EdgeInsets.only(
            bottom: index == fields.length - 1 ? 0 : 13,
            left: 15,
          ),
          child: Text(
            fields[index][1],
            style: TextStyle(color: Color(0xFF000000), fontSize: 14),
          ),
        ),
      ],
    ];
  }
}
