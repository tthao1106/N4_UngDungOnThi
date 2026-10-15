import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc03BoLoc.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc04KhongCoKetQua.dart';

class TruongHoc02TimKiem extends StatefulWidget {
  const TruongHoc02TimKiem({super.key});
  @override
  TruongHoc02TimKiemState createState() => TruongHoc02TimKiemState();
}

class TruongHoc02TimKiemState extends State<TruongHoc02TimKiem> {
  String textField1 = '';
  String _selectedStatus = 'Tất cả';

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
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/uer1dfre_expires_30_days.png",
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
                                    onTap: () async {
                                      final status =
                                          await Navigator.push<String>(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const TruongHoc03BoLoc(),
                                            ),
                                          );
                                      if (status != null) {
                                        setState(
                                          () => _selectedStatus = status,
                                        );
                                      }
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
                                                  _selectedStatus,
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
                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/s3kgqx8z_expires_30_days.png",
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
                              margin: const EdgeInsets.only(
                                bottom: 19,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      left: 15,
                                      right: 8,
                                    ),
                                    width: 25,
                                    height: 25,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/3nye3qd9_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        alignment: Alignment.center,
                                        margin: const EdgeInsets.only(right: 4),
                                        width: double.infinity,
                                        child: TextField(
                                          style: TextStyle(
                                            color: Color(0xFF000000),
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          onChanged: (value) {
                                            setState(() {
                                              textField1 = value;
                                            });
                                          },
                                          onSubmitted: (query) {
                                            const schoolNames = [
                                              'THPT Lê Quý Đôn',
                                              'THPT Lê Lợi',
                                            ];
                                            final normalizedQuery = query
                                                .trim()
                                                .toLowerCase();
                                            if (normalizedQuery.isNotEmpty &&
                                                !schoolNames.any(
                                                  (name) => name
                                                      .toLowerCase()
                                                      .contains(
                                                        normalizedQuery,
                                                      ),
                                                )) {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const TruongHoc04KhongCoKetQua(),
                                                ),
                                              );
                                            }
                                          },
                                          decoration: InputDecoration(
                                            hintText: "Lê",
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  vertical: 11,
                                                ),
                                            border: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                            filled: false,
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
                              margin: const EdgeInsets.only(
                                bottom: 407,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _schoolResultCard(
                                    imageUrl:
                                        'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/w48rl4kw_expires_30_days.png',
                                    name: 'THPT Lê Quý Đôn',
                                    details: 'Hải Phòng • 74 GV • 1.080 HS',
                                    backgroundColor: Color(0xFFDFF0DC),
                                    expandDetails: true,
                                    margin: const EdgeInsets.only(bottom: 8),
                                  ),
                                  _schoolResultCard(
                                    imageUrl:
                                        'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/w3dqlc0p_expires_30_days.png',
                                    name: 'THPT Lê Lợi',
                                    details: 'Hà Tĩnh • 52 GV • 860 HS',
                                    backgroundColor: Color(0xFFFDF7D6),
                                    expandDetails: false,
                                  ),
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
                                  Container(
                                    margin: const EdgeInsets.only(right: 15),
                                    width: 70,
                                    height: 70,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/bknd9dl2_expires_30_days.png",
                                      fit: BoxFit.fill,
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

  Widget _schoolResultCard({
    required String imageUrl,
    required String name,
    required String details,
    required Color backgroundColor,
    required bool expandDetails,
    EdgeInsetsGeometry? margin,
  }) {
    final schoolDetails = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: expandDetails
              ? const EdgeInsets.only(bottom: 7)
              : const EdgeInsets.only(bottom: 7, right: 67),
          child: Text(
            name,
            style: TextStyle(
              color: Color(0xFF000000),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(details, style: TextStyle(color: Color(0xFF000000), fontSize: 12)),
      ],
    );

    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: backgroundColor,
        ),
        padding: const EdgeInsets.only(
          top: 17,
          bottom: 17,
          left: 12,
          right: 12,
        ),
        margin: margin,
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
                child: Image.network(imageUrl, fit: BoxFit.fill),
              ),
            ),
            if (expandDetails)
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    margin: const EdgeInsets.only(right: 41),
                    width: double.infinity,
                    child: schoolDetails,
                  ),
                ),
              )
            else
              IntrinsicWidth(child: IntrinsicHeight(child: schoolDetails)),
            if (!expandDetails)
              Expanded(
                child: Container(width: double.infinity, child: SizedBox()),
              ),
            IntrinsicWidth(
              child: IntrinsicHeight(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xFFD4E8D1),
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
                        'Hoạt động',
                        style: TextStyle(
                          color: Color(0xFF168763),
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
