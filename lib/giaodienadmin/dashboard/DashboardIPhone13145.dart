
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/dashboard/AdminNavigation.dart';

class DashboardIPhone13145 extends StatefulWidget {
  const DashboardIPhone13145({super.key});
  @override
  DashboardIPhone13145State createState() => DashboardIPhone13145State();
}

class DashboardIPhone13145State extends State<DashboardIPhone13145> {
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
                    color: Color(0xFFF0F4F8),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFFFFFFF),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x12000000),
                                    blurRadius: 10,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.only(
                                top: 25,
                                bottom: 25,
                                left: 18,
                                right: 18,
                              ),
                              margin: const EdgeInsets.only(bottom: 16),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    width: 64,
                                    height: 64,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6p0c3iii_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  margin: const EdgeInsets.only(
                                                    bottom: 2,
                                                    left: 12,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 6,
                                                            ),
                                                        width: 16,
                                                        height: 16,
                                                        child: Image.network(
                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/7wmmq4cv_expires_30_days.png",
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Chào buổi sáng!",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF5A7A8A,
                                                          ),
                                                          fontSize: 13,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 3,
                                                left: 12,
                                              ),
                                              child: Text(
                                                "Quản trị viên",
                                                style: TextStyle(
                                                  color: Color(0xFF0E4974),
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                left: 12,
                                              ),
                                              child: Text(
                                                "Hệ thống đang hoạt động tốt",
                                                style: TextStyle(
                                                  color: Color(0xFF7A9BB0),
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    key: const ValueKey(
                                      'admin-home-notifications',
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    onTap: () => Navigator.pushNamed(
                                      context,
                                      AdminRouteNames.notifications,
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      width: 40,
                                      height: 40,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/5u24d36j_expires_30_days.png",
                                          fit: BoxFit.fill,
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
                                bottom: 16,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AdminRouteNames.schools,
                                        );
                                      },
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFFE8F0F8),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            color: Color(0xFFFFFFFF),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0x0D000000),
                                                blurRadius: 8,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 31,
                                          ),
                                          margin: const EdgeInsets.only(
                                            right: 12,
                                          ),
                                          width: double.infinity,
                                          child: Column(
                                            children: [
                                              IntrinsicWidth(
                                                child: IntrinsicHeight(
                                                  child: Row(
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
                                                              right: 7,
                                                            ),
                                                        width: 36,
                                                        height: 36,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rvtrgtww_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      IntrinsicWidth(
                                                        child: IntrinsicHeight(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      bottom: 2,
                                                                      right: 34,
                                                                    ),
                                                                child: Text(
                                                                  "24",
                                                                  style: TextStyle(
                                                                    color: Color(
                                                                      0xFF072C56,
                                                                    ),
                                                                    fontSize:
                                                                        26,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                                ),
                                                              ),
                                                              Text(
                                                                "Trường học",
                                                                style: TextStyle(
                                                                  color: Color(
                                                                    0xFF6796C6,
                                                                  ),
                                                                  fontSize: 12,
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
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AdminRouteNames.accounts,
                                        );
                                      },
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFFE8F0F8),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            color: Color(0xFFFFFFFF),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0x0D000000),
                                                blurRadius: 8,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 31,
                                          ),
                                          width: double.infinity,
                                          child: Column(
                                            children: [
                                              IntrinsicWidth(
                                                child: IntrinsicHeight(
                                                  child: Row(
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
                                                              right: 8,
                                                            ),
                                                        width: 36,
                                                        height: 36,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          child: Image.network(
                                                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/zg47q9xx_expires_30_days.png",
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ),
                                                      IntrinsicWidth(
                                                        child: IntrinsicHeight(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      bottom: 2,
                                                                    ),
                                                                child: Text(
                                                                  "1.284",
                                                                  style: TextStyle(
                                                                    color: Color(
                                                                      0xFF072C56,
                                                                    ),
                                                                    fontSize:
                                                                        26,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                margin:
                                                                    const EdgeInsets.only(
                                                                      right: 18,
                                                                    ),
                                                                child: Text(
                                                                  "Tài khoản",
                                                                  style: TextStyle(
                                                                    color: Color(
                                                                      0xFF6796C6,
                                                                    ),
                                                                    fontSize:
                                                                        12,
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
                          IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0x2E174D94),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(18),
                                color: Color(0xFFFFFFFF),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x12000000),
                                    blurRadius: 10,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(16),
                              margin: const EdgeInsets.only(
                                bottom: 18,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  IntrinsicWidth(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        padding: const EdgeInsets.only(top: 1),
                                        margin: const EdgeInsets.only(
                                          top: 9,
                                          bottom: 9,
                                          left: 9,
                                          right: 25,
                                        ),
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/rdtt6mt3_expires_30_days.png",
                                            ),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 28,
                                                        bottom: 28,
                                                        left: 14,
                                                        right: 14,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: NetworkImage(
                                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4xtocy1n_expires_30_days.png",
                                                      ),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "98%",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF072C56,
                                                          ),
                                                          fontSize: 24,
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
                                  ),
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        width: double.infinity,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "Sức khỏe hệ thống",
                                                style: TextStyle(
                                                  color: Color(0xFF0E4974),
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            IntrinsicWidth(
                                              child: IntrinsicHeight(
                                                child: Container(
                                                  margin: const EdgeInsets.only(
                                                    bottom: 6,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 6,
                                                            ),
                                                        width: 10,
                                                        height: 10,
                                                        child: Image.network(
                                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/hi7hnonr_expires_30_days.png",
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Hoạt động ổn định",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF168763,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "Xem chi tiết vận hành và cảnh báo",
                                              style: TextStyle(
                                                color: Color(0xFF7A9BB0),
                                                fontSize: 12,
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
                          Container(
                            margin: const EdgeInsets.only(bottom: 10, left: 18),
                            child: Text(
                              "Cần xử lý",
                              style: TextStyle(
                                color: Color(0xFF0E4974),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: InkWell(
                              key: const ValueKey(
                                'admin-dashboard-pending-exams',
                              ),
                              onTap: () => Navigator.of(context)
                                  .pushNamed(AdminRouteNames.pending),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0x4D000000),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(5),
                                  color: Color(0xFFFFFFFF),
                                ),
                                padding: const EdgeInsets.only(
                                  top: 5,
                                  bottom: 5,
                                  left: 13,
                                  right: 13,
                                ),
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                  left: 20,
                                  right: 20,
                                ),
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(right: 6),
                                      width: 25,
                                      height: 25,
                                      child: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/d545dbac_expires_30_days.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Text(
                                      "8 đề mẫu chưa duyệt",
                                      style: TextStyle(
                                        color: Color(0xFFB41F1F),
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        width: double.infinity,
                                        child: SizedBox(),
                                      ),
                                    ),
                                    Container(
                                      width: 25,
                                      height: 25,
                                      child: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/tmc2xq2p_expires_30_days.png",
                                        fit: BoxFit.fill,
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
                                  color: Color(0x4D000000),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                                color: Color(0xFFFFFFFF),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              margin: const EdgeInsets.only(
                                bottom: 18,
                                left: 20,
                                right: 20,
                              ),
                              width: double.infinity,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(left: 44),
                                    child: Text(
                                      "12 Tài khoản cần xem xét",
                                      style: TextStyle(
                                        color: Color(0xFFB41F1F),
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    width: 25,
                                    height: 25,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/eraqs1cu_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(bottom: 10, left: 18),
                            child: Text(
                              "Truy cập nhanh",
                              style: TextStyle(
                                color: Color(0xFF0E4974),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 14,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: IntrinsicHeight(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xFFF5E878),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          color: Color(0xFFFDF7D6),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 13,
                                        ),
                                        margin: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "📝",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 22,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "Câu hỏi",
                                                style: TextStyle(
                                                  color: Color(0xFF8B7000),
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "8.540 đã duyệt",
                                              style: TextStyle(
                                                color: Color(0xFFB89A00),
                                                fontSize: 10,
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
                                            color: Color(0xFFDBA8DB),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          color: Color(0xFFF6E4F6),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 13,
                                        ),
                                        margin: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "📄",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 22,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "Đề thi",
                                                style: TextStyle(
                                                  color: Color(0xFF6B1A6B),
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "42 đề",
                                              style: TextStyle(
                                                color: Color(0xFF8B2E8B),
                                                fontSize: 10,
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
                                            color: Color(0xFF8ED4DF),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          color: Color(0xFFD9F0F4),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 13,
                                        ),
                                        margin: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "📚",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 22,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "Tài liệu",
                                                style: TextStyle(
                                                  color: Color(0xFF0B5A6B),
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "203 tài liệu",
                                              style: TextStyle(
                                                color: Color(0xFF0E7A8F),
                                                fontSize: 10,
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
                                            color: Color(0xFF8ED48B),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          color: Color(0xFFDFF0DC),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 13,
                                        ),
                                        width: double.infinity,
                                        child: Column(
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "🔔",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 22,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                "Thông báo",
                                                style: TextStyle(
                                                  color: Color(0xFF0B4D0B),
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "Hệ thống",
                                              style: TextStyle(
                                                color: Color(0xFF1A7A1A),
                                                fontSize: 10,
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
                          Container(
                            margin: const EdgeInsets.only(bottom: 8, left: 18),
                            child: Text(
                              "Hoạt động gần đây",
                              style: TextStyle(
                                color: Color(0xFF0E4974),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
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
                              padding: const EdgeInsets.only(
                                top: 21,
                                bottom: 21,
                                left: 12,
                                right: 12,
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 10,
                                left: 16,
                                right: 16,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right: 10),
                                    width: 29,
                                    height: 29,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/6xe5qzcb_expires_30_days.png",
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
                                              bottom: 2,
                                            ),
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
                                            margin: const EdgeInsets.only(
                                              right: 54,
                                            ),
                                            child: Text(
                                              "Cần kiểm tra và xử lý",
                                              style: TextStyle(
                                                color: Color(0xFF144497),
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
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
      bottomNavigationBar: SafeArea(
        top: false,
        child: const AdminBottomNavigation(currentIndex: 0),
      ),
    );
  }
}
