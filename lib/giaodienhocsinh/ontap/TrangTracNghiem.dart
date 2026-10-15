import 'package:flutter/material.dart';

class TrangTracNghiem extends StatefulWidget {
  const TrangTracNghiem({super.key});
  @override
  TrangTracNghiemState createState() => TrangTracNghiemState();
}

class TrangTracNghiemState extends State<TrangTracNghiem> {
  String textField1 = '';
  String textField2 = '';
  String textField3 = '';
  String textField4 = '';

  void _checkAnswer() {
    final answer = textField2
        .replaceAll(' ', '')
        .replaceAll(',', ';')
        .replaceAll('（', '(')
        .replaceAll('）', ')');
    final isCorrect = answer == '(0;2)' || answer == '0;2';

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isCorrect ? 'Chính xác!' : 'Chưa chính xác'),
        content: Text(
          isCorrect
              ? 'Câu trả lời của bạn chính xác.'
              : 'Câu trả lời chưa chính xác. Hãy thử lại.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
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
                    color: Color(0xFFEEF1F7),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Container(
                              color: Color(0xFFFCFCFC),
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              margin: const EdgeInsets.only(bottom: 33),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    width: 24,
                                    height: 24,
                                    child: Image.network(
                                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/5ps6a3YicO/1g7ips3g_expires_30_days.png",
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Text(
                                    "Tính đơn điệu của hàm số",
                                    style: TextStyle(
                                      color: Color(0xFF202124),
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(bottom: 8, left: 23),
                            child: Text(
                              "Câu 3/28",
                              style: TextStyle(
                                color: Color(0xFF000000),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: Color(0xFFE8EAF2),
                              ),
                              margin: const EdgeInsets.only(
                                bottom: 20,
                                left: 23,
                                right: 23,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      color: Color(0xFF5B67D9),
                                    ),
                                    width: 59,
                                    height: 10,
                                    child: SizedBox(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: 11,
                                left: 23,
                                right: 23,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFFE5E7EF),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(18),
                                        color: Color(0xFFFFFFFF),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0x12252B5C),
                                            blurRadius: 24,
                                            offset: Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 20,
                                        left: 20,
                                        right: 20,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 25),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          IntrinsicHeight(
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 16,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  IntrinsicWidth(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          color: Color(
                                                            0xFFEEF0FF,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.only(
                                                              top: 7,
                                                              bottom: 7,
                                                              left: 15,
                                                              right: 15,
                                                            ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 12,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "Nhận biến",
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xFF41488C,
                                                                ),
                                                                fontSize: 12,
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
                                                  Expanded(
                                                    child: Container(
                                                      height: 15,
                                                      width: double.infinity,
                                                      child: SizedBox(),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IntrinsicHeight(
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                top: 2,
                                                left: 1,
                                                right: 1,
                                              ),
                                              width: double.infinity,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 65,
                                                        ),
                                                    width: double.infinity,
                                                    child: Text(
                                                      "Cho hàm số y = x³ − 3x² + 2. Hàm số nghịch biến trên khoảng nào dưới đây?",
                                                      style: TextStyle(
                                                        color: Color(
                                                          0xFF000000,
                                                        ),
                                                        fontSize: 19,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      padding: const EdgeInsets.only(
                                        top: 8,
                                        left: 4,
                                        right: 4,
                                      ),
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFFE5E7EF),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                color: Color(0xFFFFFFFF),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color(0x12252B5C),
                                                    blurRadius: 24,
                                                    offset: Offset(0, 8),
                                                  ),
                                                ],
                                              ),
                                              margin: const EdgeInsets.only(
                                                bottom: 15,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  IntrinsicWidth(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          color: Color(
                                                            0xFFEEF0FF,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.only(
                                                              top: 7,
                                                              bottom: 7,
                                                              left: 15,
                                                              right: 15,
                                                            ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              left: 15,
                                                              right: 25,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "A",
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xFF41488C,
                                                                ),
                                                                fontSize: 12,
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
                                                  Expanded(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 4,
                                                            ),
                                                        width: double.infinity,
                                                        child: TextField(
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 19,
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
                                                                    "(−∞;0)",
                                                                isDense: true,
                                                                contentPadding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          16,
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
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFFE5E7EF),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                color: Color(0xFFFFFFFF),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color(0x12252B5C),
                                                    blurRadius: 24,
                                                    offset: Offset(0, 8),
                                                  ),
                                                ],
                                              ),
                                              margin: const EdgeInsets.only(
                                                bottom: 15,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  IntrinsicWidth(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          color: Color(
                                                            0xFFEEF0FF,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.only(
                                                              top: 7,
                                                              bottom: 7,
                                                              left: 16,
                                                              right: 16,
                                                            ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              left: 15,
                                                              right: 23,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "B",
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xFF41488C,
                                                                ),
                                                                fontSize: 12,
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
                                                  Expanded(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 4,
                                                            ),
                                                        width: double.infinity,
                                                        child: TextField(
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 19,
                                                          ),
                                                          onChanged: (value) {
                                                            setState(() {
                                                              textField2 =
                                                                  value;
                                                            });
                                                          },
                                                          decoration:
                                                              InputDecoration(
                                                                hintText:
                                                                    "(0;2)",
                                                                isDense: true,
                                                                contentPadding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          14,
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
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFFE5E7EF),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                color: Color(0xFFFFFFFF),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color(0x12252B5C),
                                                    blurRadius: 24,
                                                    offset: Offset(0, 8),
                                                  ),
                                                ],
                                              ),
                                              margin: const EdgeInsets.only(
                                                bottom: 12,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  IntrinsicWidth(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          color: Color(
                                                            0xFFEEF0FF,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.only(
                                                              top: 7,
                                                              bottom: 7,
                                                              left: 16,
                                                              right: 16,
                                                            ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              left: 15,
                                                              right: 25,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "C",
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xFF41488C,
                                                                ),
                                                                fontSize: 12,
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
                                                  Expanded(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 4,
                                                            ),
                                                        width: double.infinity,
                                                        child: TextField(
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 19,
                                                          ),
                                                          onChanged: (value) {
                                                            setState(() {
                                                              textField3 =
                                                                  value;
                                                            });
                                                          },
                                                          decoration:
                                                              InputDecoration(
                                                                hintText:
                                                                    "(2;+∞)",
                                                                isDense: true,
                                                                contentPadding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          16,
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
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          IntrinsicHeight(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xFFE5E7EF),
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                color: Color(0xFFFFFFFF),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color(0x12252B5C),
                                                    blurRadius: 24,
                                                    offset: Offset(0, 8),
                                                  ),
                                                ],
                                              ),
                                              margin: const EdgeInsets.only(
                                                bottom: 129,
                                              ),
                                              width: double.infinity,
                                              child: Row(
                                                children: [
                                                  IntrinsicWidth(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          color: Color(
                                                            0xFFEEF0FF,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.only(
                                                              top: 7,
                                                              bottom: 7,
                                                              left: 16,
                                                              right: 16,
                                                            ),
                                                        margin:
                                                            const EdgeInsets.only(
                                                              left: 15,
                                                              right: 23,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "D",
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xFF41488C,
                                                                ),
                                                                fontSize: 12,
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
                                                  Expanded(
                                                    child: IntrinsicHeight(
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        margin:
                                                            const EdgeInsets.only(
                                                              right: 4,
                                                            ),
                                                        width: double.infinity,
                                                        child: TextField(
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF000000,
                                                            ),
                                                            fontSize: 19,
                                                          ),
                                                          onChanged: (value) {
                                                            setState(() {
                                                              textField4 =
                                                                  value;
                                                            });
                                                          },
                                                          decoration:
                                                              InputDecoration(
                                                                hintText:
                                                                    "(−∞;2)",
                                                                isDense: true,
                                                                contentPadding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          14,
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
                          IntrinsicHeight(
                            child: Container(
                              color: Color(0xFFFFFFFF),
                              padding: const EdgeInsets.only(
                                top: 10,
                                bottom: 10,
                                left: 15,
                                right: 15,
                              ),
                              width: double.infinity,
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () => Navigator.maybePop(context),
                                    child: IntrinsicWidth(
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF000000),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            color: Color(0xFFFFFFFF),
                                          ),
                                          padding: const EdgeInsets.only(
                                            top: 23,
                                            bottom: 23,
                                            left: 39,
                                            right: 39,
                                          ),
                                          margin: const EdgeInsets.only(
                                            right: 11,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                " Câu trước",
                                                style: TextStyle(
                                                  color: Color(0xFF000000),
                                                  fontSize: 15,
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
                                      onTap: _checkAnswer,
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            color: Color(0xFF0034E1),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 21,
                                          ),
                                          width: double.infinity,
                                          child: Column(
                                            children: [
                                              Text(
                                                "Kiểm tra",
                                                style: TextStyle(
                                                  color: Color(0xFFFFFFFF),
                                                  fontSize: 18,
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
