import 'package:flutter/material.dart';

class TruongHoc16LocTaiKhoanGVTBMHS extends StatefulWidget {
  const TruongHoc16LocTaiKhoanGVTBMHS({super.key});
  @override
  TruongHoc16LocTaiKhoanGVTBMHSState createState() =>
      TruongHoc16LocTaiKhoanGVTBMHSState();
}

class TruongHoc16LocTaiKhoanGVTBMHSState
    extends State<TruongHoc16LocTaiKhoanGVTBMHS> {
  String textField1 = '';

  static const _accountCards = <_AccountCardData>[
    _AccountCardData(
      backgroundColor: Color(0xFFFDF7D6),
      avatarImageUrl: "opz25u1s_expires_30_days.png",
      initials: "LE",
      avatarPadding: EdgeInsets.all(14),
      name: "Lê Thị E",
      subtitle: "Trường bộ môn • Ngữ văn",
      nameRightMargin: 95,
      badge: "TBM",
      badgeHorizontalPadding: 14,
      bottomMargin: 8,
    ),
    _AccountCardData(
      backgroundColor: Color(0xFFDFF0DC),
      avatarImageUrl: "d9l6qsrw_expires_30_days.png",
      initials: "TB",
      avatarPadding: EdgeInsets.only(top: 14, bottom: 14, left: 13, right: 13),
      name: "Trần Thị B",
      subtitle: "Học sinh • Lớp 12A2",
      nameRightMargin: 47,
      badge: "HS",
      badgeHorizontalPadding: 20,
      bottomMargin: 8,
    ),
    _AccountCardData(
      backgroundColor: Color(0xFFF6E4F6),
      avatarImageUrl: "j76b1ndd_expires_30_days.png",
      initials: "HS",
      avatarPadding: EdgeInsets.only(top: 14, bottom: 14, left: 12, right: 12),
      name: "Hoàng Văn C",
      subtitle: "Giáo viên • Vật lý",
      nameRightMargin: 12,
      badge: "GV",
      badgeHorizontalPadding: 19,
      bottomMargin: 8,
    ),
    _AccountCardData(
      backgroundColor: Color(0xFFEEF1F7),
      avatarImageUrl: "wsyeeh5h_expires_30_days.png",
      initials: "PD",
      avatarPadding: EdgeInsets.only(top: 14, bottom: 14, left: 13, right: 13),
      name: "Phạm Văn D",
      subtitle: "Học sinh • Lớp 12A1",
      nameRightMargin: 34,
      badge: "HS",
      badgeHorizontalPadding: 20,
      bottomMargin: 8,
    ),
    _AccountCardData(
      backgroundColor: Color(0xFFDFF0DC),
      avatarImageUrl: "87yas7cm_expires_30_days.png",
      initials: "HS",
      avatarPadding: EdgeInsets.only(top: 14, bottom: 14, left: 13, right: 13),
      name: "Nguyễn Văn F",
      subtitle: "Trường bộ môn • Toán",
      nameRightMargin: 37,
      badge: "TBM",
      badgeHorizontalPadding: 14,
      bottomMargin: 0,
    ),
  ];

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
                              padding: const EdgeInsets.only(top: 36),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  IntrinsicWidth(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          bottom: 19,
                                          left: 27,
                                          right: 27,
                                        ),
                                        width: double.infinity,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d63vzuw4_expires_30_days.png",
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                top: 3,
                                                right: 18,
                                              ),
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
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.maybePop(context);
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
                                          margin: const EdgeInsets.only(
                                            bottom: 76,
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
                                                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d5p8v8qx_expires_30_days.png",
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 48,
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
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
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
                                                            color: Color(
                                                              0xFFF8EDED,
                                                            ),
                                                          ),
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 15,
                                                                bottom: 15,
                                                                left: 14,
                                                                right: 14,
                                                              ),
                                                          margin:
                                                              const EdgeInsets.only(
                                                                bottom: 8,
                                                              ),
                                                          width:
                                                              double.infinity,
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              IntrinsicWidth(
                                                                child: IntrinsicHeight(
                                                                  child: Container(
                                                                    padding: const EdgeInsets.only(
                                                                      top: 14,
                                                                      bottom:
                                                                          14,
                                                                      left: 12,
                                                                      right: 12,
                                                                    ),
                                                                    decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                      image: DecorationImage(
                                                                        image: NetworkImage(
                                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ngteexml_expires_30_days.png",
                                                                        ),
                                                                        fit: BoxFit
                                                                            .fill,
                                                                      ),
                                                                    ),
                                                                    child: Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        Text(
                                                                          "NA",
                                                                          style: TextStyle(
                                                                            color: Color(
                                                                              0xFF072C56,
                                                                            ),
                                                                            fontSize:
                                                                                14,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        10,
                                                                      ),
                                                                  color: Color(
                                                                    0xFF97A9EA,
                                                                  ),
                                                                ),
                                                                width: 60,
                                                                height: 25,
                                                                child:
                                                                    SizedBox(),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      for (final account
                                                          in _accountCards)
                                                        _buildAccountCard(
                                                          account,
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
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                                padding: const EdgeInsets.only(
                                                  top: 7,
                                                  bottom: 7,
                                                  left: 15,
                                                ),
                                                transform:
                                                    Matrix4.translationValues(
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
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/mloop432_expires_30_days.png",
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
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                                padding: const EdgeInsets.only(
                                                  top: 1,
                                                ),
                                                transform:
                                                    Matrix4.translationValues(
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
                                                        alignment:
                                                            Alignment.center,
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                6,
                                                              ),
                                                          color: Color(
                                                            0xFFE8EEFB,
                                                          ),
                                                        ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              bottom: 12,
                                                              left: 1,
                                                              right: 1,
                                                            ),
                                                        width: double.infinity,
                                                        child: TextField(
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          onChanged: (value) {
                                                            setState(() {
                                                              textField1 =
                                                                  value;
                                                            });
                                                          },
                                                          decoration:
                                                              InputDecoration(
                                                                hintText:
                                                                    "Tất cả",
                                                                isDense: true,
                                                                contentPadding:
                                                                    const EdgeInsets.only(
                                                                      top: 10,
                                                                      bottom:
                                                                          10,
                                                                      left: 15,
                                                                      right: 15,
                                                                    ),
                                                                border:
                                                                    InputBorder
                                                                        .none,
                                                                focusedBorder:
                                                                    InputBorder
                                                                        .none,
                                                                filled: false,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 23,
                                                            left: 16,
                                                          ),
                                                      child: Text(
                                                        "Giáo viên",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 23,
                                                            left: 16,
                                                          ),
                                                      child: Text(
                                                        "Trường bộ môn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 12,
                                                            left: 16,
                                                          ),
                                                      child: Text(
                                                        "Học sinh",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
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

  Widget _buildAccountCard(_AccountCardData account) {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: account.backgroundColor,
        ),
        padding: const EdgeInsets.only(
          top: 15,
          bottom: 15,
          left: 14,
          right: 14,
        ),
        margin: EdgeInsets.only(bottom: account.bottomMargin),
        width: double.infinity,
        child: Row(
          children: [
            IntrinsicWidth(
              child: IntrinsicHeight(
                child: Container(
                  padding: account.avatarPadding,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/${account.avatarImageUrl}",
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.initials,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                        bottom: 7,
                        right: account.nameRightMargin,
                      ),
                      child: Text(
                        account.name,
                        style: const TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Text(
                      account.subtitle,
                      style: const TextStyle(
                        color: Color(0xFF000000),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(width: double.infinity, child: const SizedBox()),
            ),
            InkWell(
              onTap: () {
                print('Pressed');
              },
              child: IntrinsicWidth(
                child: IntrinsicHeight(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color(0xFF97A9EA),
                    ),
                    padding: EdgeInsets.only(
                      top: 4,
                      bottom: 4,
                      left: account.badgeHorizontalPadding,
                      right: account.badgeHorizontalPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          account.badge,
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

class _AccountCardData {
  const _AccountCardData({
    required this.backgroundColor,
    required this.avatarImageUrl,
    required this.initials,
    required this.avatarPadding,
    required this.name,
    required this.subtitle,
    required this.nameRightMargin,
    required this.badge,
    required this.badgeHorizontalPadding,
    required this.bottomMargin,
  });

  final Color backgroundColor;
  final String avatarImageUrl;
  final String initials;
  final EdgeInsets avatarPadding;
  final String name;
  final String subtitle;
  final double nameRightMargin;
  final String badge;
  final double badgeHorizontalPadding;
  final double bottomMargin;
}
