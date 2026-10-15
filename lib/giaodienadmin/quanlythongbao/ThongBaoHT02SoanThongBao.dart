import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlythongbao/ThongBaoHT03ChonTruongNhan.dart';

class ThongBaoHT02SoanThongBao extends StatefulWidget {
  const ThongBaoHT02SoanThongBao({super.key});
  @override
  ThongBaoHT02SoanThongBaoState createState() =>
      ThongBaoHT02SoanThongBaoState();
}

class ThongBaoHT02SoanThongBaoState extends State<ThongBaoHT02SoanThongBao> {
  String textField1 = '';

  Widget _buildRecipientChip(
    String label, {
    bool selected = false,
    required bool hasRightMargin,
  }) {
    return InkWell(
      onTap: () {
        print('Pressed');
      },
      child: IntrinsicWidth(
        child: IntrinsicHeight(
          child: Container(
            decoration: BoxDecoration(
              border: selected
                  ? null
                  : Border.all(color: Color(0xFF000000), width: 1),
              borderRadius: BorderRadius.circular(16),
              color: selected ? Color(0xFF0D99FF) : Color(0xFFFFFFFF),
            ),
            padding: EdgeInsets.only(
              top: selected ? 7 : 8,
              bottom: selected ? 7 : 8,
              left: selected ? 14 : 15,
              right: selected ? 14 : 15,
            ),
            margin: hasRightMargin ? const EdgeInsets.only(right: 8) : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? Color(0xFFFFFFFF) : Color(0xFF072C56),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabeledField(String label, List<Widget> fieldContents) {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              child: Text(
                label,
                style: TextStyle(color: Color(0xFF072C56), fontSize: 13),
              ),
            ),
            ...fieldContents,
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionControl(String value) {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFF000000), width: 1),
          borderRadius: BorderRadius.circular(12),
          color: Color(0xFFFFFFFF),
        ),
        padding: const EdgeInsets.only(
          top: 13,
          bottom: 13,
          left: 15,
          right: 15,
        ),
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value,
              style: TextStyle(color: Color(0xFF000000), fontSize: 14),
            ),
            Text("▾", style: TextStyle(color: Color(0xFF757575), fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleField() {
    return _buildLabeledField("Tiêu đề", [
      IntrinsicHeight(
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFF000000), width: 1),
            borderRadius: BorderRadius.circular(12),
            color: Color(0xFFFFFFFF),
          ),
          width: double.infinity,
          child: TextField(
            style: TextStyle(color: Color(0xFF000000), fontSize: 14),
            onChanged: (value) {
              setState(() {
                textField1 = value;
              });
            },
            decoration: InputDecoration(
              hintText: "Nhập tiêu đề thông báo",
              isDense: true,
              contentPadding: const EdgeInsets.only(
                top: 13,
                bottom: 13,
                left: 15,
                right: 15,
              ),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
            ),
          ),
        ),
      ),
    ]);
  }

  Widget _buildContentField() {
    return _buildLabeledField("Nội dung", [
      IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFF000000), width: 1),
            borderRadius: BorderRadius.circular(12),
            color: Color(0xFFFFFFFF),
          ),
          padding: const EdgeInsets.only(top: 12, left: 15),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 81),
                child: Text(
                  "Nhập nội dung gửi tới người dùng...",
                  style: TextStyle(color: Color(0xFF000000), fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    ]);
  }

  Widget _buildRecipientField() {
    return _buildLabeledField("Đối tượng nhận", [
      IntrinsicHeight(
        child: Container(
          margin: const EdgeInsets.only(bottom: 6),
          width: double.infinity,
          child: Row(
            children: [
              _buildRecipientChip(
                'Tất cả',
                selected: true,
                hasRightMargin: true,
              ),
              _buildRecipientChip('Học sinh', hasRightMargin: true),
              _buildRecipientChip('Giáo viên', hasRightMargin: false),
            ],
          ),
        ),
      ),
      IntrinsicHeight(
        child: Container(
          width: double.infinity,
          child: Row(
            children: [
              _buildRecipientChip('Trưởng bộ môn', hasRightMargin: true),
              _buildRecipientChip('Quản trị viên', hasRightMargin: false),
            ],
          ),
        ),
      ),
    ]);
  }

  void _openRecipientSelection() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ThongBaoHT03ChonTruongNhan(),
      ),
    );
  }

  Widget _buildSchoolScopeField() {
    return _buildLabeledField("Phạm vi trường", [
      InkWell(
        onTap: _openRecipientSelection,
        child: _buildSelectionControl("Tất cả 24 trường"),
      ),
    ]);
  }

  Widget _buildScheduleField() {
    return _buildLabeledField("Thời gian gửi", [
      _buildSelectionControl("Gửi ngay"),
    ]);
  }

  Widget _buildReviewButton() {
    return InkWell(
      onTap: _openRecipientSelection,
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Color(0xFF0D99FF),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          width: double.infinity,
          child: Column(
            children: [
              Text(
                "Xem lại và gửi",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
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

  Widget _buildForm() {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 48, left: 15, right: 15),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleField(),
            _buildContentField(),
            _buildRecipientField(),
            _buildSchoolScopeField(),
            _buildScheduleField(),
            _buildReviewButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPageHeader() {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          margin: const EdgeInsets.only(bottom: 13, left: 27),
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.maybePop(context);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 18),
                  width: 35,
                  height: 35,
                  child: Image.network(
                    "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/xHFKX53ZpT/qpezhw8e_expires_30_days.png",
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Text(
                "Soạn thông báo",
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
                        children: [_buildPageHeader(), _buildForm()],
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
