import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlytruonghoc/TruongHoc06ThemTruongThongTinBoSung.dart';

class TruongHoc05ThemTruongThongTinCoBan extends StatefulWidget {
  const TruongHoc05ThemTruongThongTinCoBan({super.key});
  @override
  TruongHoc05ThemTruongThongTinCoBanState createState() =>
      TruongHoc05ThemTruongThongTinCoBanState();
}

class TruongHoc05ThemTruongThongTinCoBanState
    extends State<TruongHoc05ThemTruongThongTinCoBan> {
  String textField1 = '';
  String textField2 = '';
  String textField3 = '';
  String textField4 = '';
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
                                  bottom: 11,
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
                                          right: 11,
                                        ),
                                        width: 35,
                                        height: 35,
                                        child: Image.network(
                                          "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/xiozvbig_expires_30_days.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Thêm trường học",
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
                                  color: Color(0x992540D8),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                color: Color(0xFFFFFFFF),
                              ),
                              padding: const EdgeInsets.only(top: 13),
                              margin: const EdgeInsets.only(
                                bottom: 31,
                                left: 19,
                                right: 19,
                              ),
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 1,
                                        left: 40,
                                        right: 25,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          _buildStepIcon(
                                            step: "1",
                                            imageUrl:
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/10i2fred_expires_30_days.png",
                                            padding: const EdgeInsets.only(
                                              top: 3,
                                              bottom: 3,
                                              left: 8,
                                              right: 8,
                                            ),
                                            rightMargin: 8,
                                          ),
                                          Expanded(
                                            child: Container(
                                              color: Color(0xFFD9D9D9),
                                              margin: const EdgeInsets.only(
                                                right: 7,
                                              ),
                                              height: 2,
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          _buildStepIcon(
                                            step: "2",
                                            imageUrl:
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/wg8pn4h9_expires_30_days.png",
                                            padding: const EdgeInsets.only(
                                              top: 3,
                                              bottom: 3,
                                              left: 7,
                                              right: 7,
                                            ),
                                            rightMargin: 7,
                                          ),
                                          Expanded(
                                            child: Container(
                                              color: Color(0xFFD9D9D9),
                                              margin: const EdgeInsets.only(
                                                right: 4,
                                              ),
                                              height: 2,
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          _buildStepIcon(
                                            step: "3",
                                            imageUrl:
                                                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/q1i7wqlo_expires_30_days.png",
                                            padding: const EdgeInsets.only(
                                              top: 3,
                                              bottom: 3,
                                              left: 7,
                                              right: 7,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  IntrinsicHeight(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 7,
                                        left: 11,
                                        right: 11,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                              right: 46,
                                            ),
                                            child: Text(
                                              "Thông tin cơ bản",
                                              style: TextStyle(
                                                color: Color(0xFF000000),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            "Thông tin bổ sung",
                                            style: TextStyle(
                                              color: Color(0xFF000000),
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: double.infinity,
                                              child: SizedBox(),
                                            ),
                                          ),
                                          Text(
                                            "Xác nhận",
                                            style: TextStyle(
                                              color: Color(0xFF000000),
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  ..._buildTextField(
                                    label: "Tên trường",
                                    hintText: "Nhập tên trường",
                                    onChanged: (value) => setState(() {
                                      textField1 = value;
                                    }),
                                    labelBottomMargin: 13,
                                    fieldBottomMargin: 16,
                                  ),
                                  ..._buildTextField(
                                    label: "Mã trường",
                                    hintText: "Nhập mã trường",
                                    onChanged: (value) => setState(() {
                                      textField2 = value;
                                    }),
                                    labelBottomMargin: 13,
                                    fieldBottomMargin: 20,
                                  ),
                                  ..._buildTextField(
                                    label: "Địa chỉ",
                                    hintText: "Nhập địa chỉ",
                                    onChanged: (value) => setState(() {
                                      textField3 = value;
                                    }),
                                    labelBottomMargin: 10,
                                    fieldBottomMargin: 20,
                                  ),
                                  ..._buildTextField(
                                    label: "Tỉnh / TP",
                                    hintText: "Nhập Tỉnh / TP",
                                    onChanged: (value) => setState(() {
                                      textField4 = value;
                                    }),
                                    labelBottomMargin: 16,
                                    fieldBottomMargin: 20,
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                      bottom: 13,
                                      left: 25,
                                    ),
                                    child: Text(
                                      "Cấp học",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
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
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color(0x40D9D9D9),
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 10,
                                        bottom: 10,
                                        left: 23,
                                        right: 23,
                                      ),
                                      margin: const EdgeInsets.only(
                                        bottom: 52,
                                        left: 16,
                                        right: 16,
                                      ),
                                      width: double.infinity,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Chọn cấp học",
                                            style: TextStyle(
                                              color: Color(0xFF000000),
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Container(
                                            width: 24,
                                            height: 24,
                                            child: Image.network(
                                              "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/ro5c9xzr_expires_30_days.png",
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
                          IntrinsicHeight(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 48),
                              width: double.infinity,
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const TruongHoc06ThemTruongThongTinBoSung(),
                                        ),
                                      );
                                    },
                                    child: IntrinsicWidth(
                                      child: IntrinsicHeight(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            color: Color(0xFF728EE9),
                                          ),
                                          padding: const EdgeInsets.only(
                                            top: 11,
                                            bottom: 11,
                                            left: 58,
                                            right: 58,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Tiếp theo",
                                                style: TextStyle(
                                                  color: Color(0xFF0E2C97),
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

  Widget _buildStepIcon({
    required String step,
    required String imageUrl,
    required EdgeInsets padding,
    double? rightMargin,
  }) {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          padding: padding,
          margin: rightMargin == null
              ? null
              : EdgeInsets.only(right: rightMargin),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                step,
                style: const TextStyle(
                  color: Color(0xFF000000),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildTextField({
    required String label,
    required String hintText,
    required ValueChanged<String> onChanged,
    required double labelBottomMargin,
    required double fieldBottomMargin,
  }) {
    return [
      Container(
        margin: EdgeInsets.only(bottom: labelBottomMargin, left: 25),
        child: Text(
          label,
          style: TextStyle(
            color: Color(0xFF000000),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      IntrinsicHeight(
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0x80000000), width: 1),
            borderRadius: BorderRadius.circular(10),
            color: Color(0x40D9D9D9),
          ),
          margin: EdgeInsets.only(
            bottom: fieldBottomMargin,
            left: 16,
            right: 16,
          ),
          width: double.infinity,
          child: TextField(
            style: TextStyle(
              color: Color(0xFF000000),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hintText,
              isDense: true,
              contentPadding: const EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 23,
                right: 23,
              ),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
            ),
          ),
        ),
      ),
    ];
  }
}
