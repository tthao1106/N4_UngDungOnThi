import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlydanhmuc/DanhMuc03ThemMonHoc.dart';

class DanhMuc02DanhSachMonHoc extends StatefulWidget {
  const DanhMuc02DanhSachMonHoc({super.key});
  @override
  DanhMuc02DanhSachMonHocState createState() => DanhMuc02DanhSachMonHocState();
}

class DanhMuc02DanhSachMonHocState extends State<DanhMuc02DanhSachMonHoc> {
  void _openAddSubject() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const DanhMuc03ThemMonHoc()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        key: const ValueKey('subjects-add'),
        backgroundColor: const Color(0xFF0D99FF),
        onPressed: _openAddSubject,
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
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
                                    Container(
                                      margin: const EdgeInsets.only(right: 18),
                                      width: 35,
                                      height: 35,
                                      child: Image.network(
                                        "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/2rk5mg12_expires_30_days.png",
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Text(
                                      "Môn học",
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
                                bottom: 16,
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
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFF8EDED),
                                      ),
                                      padding: const EdgeInsets.all(15),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 3,
                                                          ),
                                                      child: Text(
                                                        "Toán",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Nhiều lựa chọn • Đúng/sai • Trả lời ngắn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF4A5B6B,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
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
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Đang dùng",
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
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFDFF0DC),
                                      ),
                                      padding: const EdgeInsets.all(15),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 3,
                                                          ),
                                                      child: Text(
                                                        "Ngữ văn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Text(
                                                      "Đọc hiểu • Viết",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF4A5B6B,
                                                        ),
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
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
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Đang dùng",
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
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFFDF7D6),
                                      ),
                                      padding: const EdgeInsets.all(15),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 3,
                                                          ),
                                                      child: Text(
                                                        "Tiếng Anh",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Nhiều lựa chọn • Đúng/sai • Trả lời ngắn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF4A5B6B,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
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
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Đang dùng",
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
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFF6E4F6),
                                      ),
                                      padding: const EdgeInsets.all(15),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 3,
                                                          ),
                                                      child: Text(
                                                        "Vật lí",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Nhiều lựa chọn • Đúng/sai • Trả lời ngắn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF4A5B6B,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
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
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Đang dùng",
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
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFEEF1F7),
                                      ),
                                      padding: const EdgeInsets.all(15),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 3,
                                                          ),
                                                      child: Text(
                                                        "Hóa học",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Nhiều lựa chọn • Đúng/sai • Trả lời ngắn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF4A5B6B,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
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
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Đang dùng",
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
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0xFFDFF0DC),
                                      ),
                                      padding: const EdgeInsets.all(15),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 3,
                                                          ),
                                                      child: Text(
                                                        "Giáo dục KT & PL",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF000000,
                                                          ),
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: Text(
                                                        "Nhiều lựa chọn • Đúng/sai • Trả lời ngắn",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xFF4A5B6B,
                                                          ),
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          IntrinsicWidth(
                                            child: IntrinsicHeight(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  color: Color(0xFFF8D7D3),
                                                ),
                                                padding: const EdgeInsets.only(
                                                  top: 4,
                                                  bottom: 4,
                                                  left: 10,
                                                  right: 10,
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Tạm ẩn",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFFC0392B,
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
                                  Container(
                                    margin: const EdgeInsets.only(right: 41),
                                    width: 30,
                                    height: 30,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/n0s2qpl0_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Container(
                                    width: 25,
                                    height: 25,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/gvpool36_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      child: SizedBox(),
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/4vtc1zxn_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      child: SizedBox(),
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wcaitf46_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      child: SizedBox(),
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/09ym2uzx_expires_30_days.png",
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
}
