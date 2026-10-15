import 'package:flutter/material.dart';

class TruongHoc03BoLoc extends StatefulWidget {
  const TruongHoc03BoLoc({super.key});
  @override
  TruongHoc03BoLocState createState() => TruongHoc03BoLocState();
}

class TruongHoc03BoLocState extends State<TruongHoc03BoLoc> {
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
                                      onTap: () => Navigator.pop(
                                        context,
                                        _selectedStatus,
                                      ),
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 18,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/0xwizzl7_expires_30_days.png",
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
                              margin: const EdgeInsets.only(bottom: 76),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () async {
                                      final status = await showDialog<String>(
                                        context: context,
                                        builder: (context) => SimpleDialog(
                                          title: const Text(
                                            'Lọc theo trạng thái',
                                          ),
                                          children: [
                                            for (final option in [
                                              'Tất cả',
                                              'Hoạt động',
                                              'Tạm khóa',
                                            ])
                                              SimpleDialogOption(
                                                onPressed: () => Navigator.pop(
                                                  context,
                                                  option,
                                                ),
                                                child: Text(option),
                                              ),
                                          ],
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
                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xjg9ds7b_expires_30_days.png",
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
                              margin: const EdgeInsets.only(
                                bottom: 75,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      IntrinsicHeight(
                                        child: Container(
                                          width: double.infinity,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              if (_selectedStatus != 'Tạm khóa')
                                                IntrinsicHeight(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        width: 1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      color: Color(0xFFF8EDED),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 12,
                                                          right: 12,
                                                        ),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 8,
                                                        ),
                                                    width: double.infinity,
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                          ),
                                                          margin:
                                                              const EdgeInsets.only(
                                                                top: 17,
                                                                bottom: 17,
                                                                right: 12,
                                                              ),
                                                          width: 40,
                                                          height: 40,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                            child: Image.network(
                                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rihetgyj_expires_30_days.png",
                                                              fit: BoxFit.fill,
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          margin:
                                                              const EdgeInsets.only(
                                                                top: 41,
                                                              ),
                                                          child: Text(
                                                            "Hà Nội • 86 GV • 1.250 HS",
                                                            style: TextStyle(
                                                              color: Color(
                                                                0xFF000000,
                                                              ),
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            child: SizedBox(),
                                                          ),
                                                        ),
                                                        IntrinsicWidth(
                                                          child: IntrinsicHeight(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          12,
                                                                        ),
                                                                    color: Color(
                                                                      0xFFD4E8D1,
                                                                    ),
                                                                  ),
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    top: 4,
                                                                    bottom: 4,
                                                                    left: 10,
                                                                    right: 10,
                                                                  ),
                                                              margin:
                                                                  const EdgeInsets.only(
                                                                    top: 25,
                                                                  ),
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    "Hoạt động",
                                                                    style: TextStyle(
                                                                      color: Color(
                                                                        0xFF168763,
                                                                      ),
                                                                      fontSize:
                                                                          11,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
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
                                              for (final school in _schoolCards)
                                                if (_selectedStatus ==
                                                        'Tất cả' ||
                                                    school.status ==
                                                        _selectedStatus)
                                                  _buildFilteredSchoolCard(
                                                    school,
                                                  ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Positioned(
                                    top: 0,
                                    left: 1,
                                    right: 1,
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0x80000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          color: Color(0xFFFFFFFF),
                                        ),
                                        padding: const EdgeInsets.only(
                                          top: 7,
                                          bottom: 7,
                                          left: 15,
                                        ),
                                        transform: Matrix4.translationValues(
                                          0,
                                          -59,
                                          0,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 25,
                                              height: 25,
                                              child: Image.network(
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qcu7zmfl_expires_30_days.png",
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    left: 41,
                                    right: 41,
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xFF174D94),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: Color(0xFFFFFFFF),
                                        ),
                                        padding: const EdgeInsets.only(top: 1),
                                        transform: Matrix4.translationValues(
                                          0,
                                          -74,
                                          0,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            IntrinsicHeight(
                                              child: Container(
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                  color: Color(0xFFE8EEFB),
                                                ),
                                                margin: const EdgeInsets.only(
                                                  bottom: 12,
                                                  left: 1,
                                                  right: 1,
                                                ),
                                                width: double.infinity,
                                                child: TextField(
                                                  style: TextStyle(
                                                    color: Color(0xFF000000),
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  onChanged: (value) {
                                                    setState(() {
                                                      textField1 = value;
                                                    });
                                                  },
                                                  decoration: InputDecoration(
                                                    hintText: "Tất cả",
                                                    isDense: true,
                                                    contentPadding:
                                                        const EdgeInsets.only(
                                                          top: 10,
                                                          bottom: 10,
                                                          left: 15,
                                                          right: 15,
                                                        ),
                                                    border: InputBorder.none,
                                                    focusedBorder:
                                                        InputBorder.none,
                                                    filled: false,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 23,
                                                left: 16,
                                              ),
                                              child: Text(
                                                "Hoạt động",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
                                                left: 16,
                                              ),
                                              child: Text(
                                                "Tạm khóa",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 14,
                                                ),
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
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/cv09hjgg_expires_30_days.png",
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

  static const _schoolCards = <_FilteredSchoolCardData>[
    _FilteredSchoolCardData(
      name: "THPT Lê Quý Đôn",
      summary: "Hải Phòng • 74 GV • 1.080 HS",
      image: "0hxqxthd_expires_30_days.png",
      backgroundColor: Color(0xFFDFF0DC),
      nameRightMargin: 41,
      expandDetails: true,
    ),
    _FilteredSchoolCardData(
      name: "THPT Lê Lợi",
      summary: "Hà Tĩnh • 52 GV • 860 HS",
      image: "c17iy9pn_expires_30_days.png",
      backgroundColor: Color(0xFFFDF7D6),
      nameRightMargin: 67,
    ),
    _FilteredSchoolCardData(
      name: "THPT Minh Khai",
      summary: "TP.HCM • 91 GV • 1.420 HS",
      image: "2lwq63rx_expires_30_days.png",
      backgroundColor: Color(0xFFF6E4F6),
      nameRightMargin: 50,
    ),
    _FilteredSchoolCardData(
      name: "THPT Phan Chu Trinh",
      summary: "Đà Nẵng • 63 GV • 970 HS",
      image: "iblobe1u_expires_30_days.png",
      backgroundColor: Color(0xFFEEF1F7),
      status: "Tạm khóa",
      detailsAlignment: CrossAxisAlignment.center,
    ),
    _FilteredSchoolCardData(
      name: "THPT Trần Phú",
      summary: "Hà Nội • 68 GV • 1.100 HS",
      image: "j7thu4y4_expires_30_days.png",
      backgroundColor: Color(0xFFDFF0DC),
      nameRightMargin: 47,
      bottomMargin: 0,
    ),
  ];

  Widget _buildFilteredSchoolCard(_FilteredSchoolCardData school) {
    final isLocked = school.status == "Tạm khóa";
    final details = Column(
      crossAxisAlignment: school.detailsAlignment,
      children: [
        Container(
          margin: EdgeInsets.only(
            bottom: 7,
            right: school.expandDetails ? 0 : school.nameRightMargin,
          ),
          child: Text(
            school.name,
            style: const TextStyle(
              color: Color(0xFF000000),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          school.summary,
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
        margin: EdgeInsets.only(bottom: school.bottomMargin),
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
            if (school.expandDetails)
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    margin: EdgeInsets.only(right: school.nameRightMargin),
                    width: double.infinity,
                    child: details,
                  ),
                ),
              )
            else
              IntrinsicWidth(child: IntrinsicHeight(child: details)),
            Expanded(
              child: Container(width: double.infinity, child: const SizedBox()),
            ),
            IntrinsicWidth(
              child: IntrinsicHeight(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isLocked
                        ? const Color(0xFFF8D7D3)
                        : const Color(0xFFD4E8D1),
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
                          color: isLocked
                              ? const Color(0xFFC0392B)
                              : const Color(0xFF168763),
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

class _FilteredSchoolCardData {
  const _FilteredSchoolCardData({
    required this.name,
    required this.summary,
    required this.image,
    required this.backgroundColor,
    this.status = "Hoạt động",
    this.nameRightMargin = 0,
    this.expandDetails = false,
    this.detailsAlignment = CrossAxisAlignment.start,
    this.bottomMargin = 8,
  });

  final String name;
  final String summary;
  final String image;
  final Color backgroundColor;
  final String status;
  final double nameRightMargin;
  final bool expandDetails;
  final CrossAxisAlignment detailsAlignment;
  final double bottomMargin;
}
