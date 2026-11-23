
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De04TaoDeBuoc1ThongTin.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De07SoanDeTongQuanToan.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';

const _blue = Color(0xFF144497);
const _navy = Color(0xFF072C56);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);

class De05TaoDeBuoc2CauTrucToan extends StatefulWidget {
  final ExamDraft draft;
  const De05TaoDeBuoc2CauTrucToan({super.key, required this.draft});

  @override
  State<De05TaoDeBuoc2CauTrucToan> createState() =>
      _De05TaoDeBuoc2CauTrucToanState();
}

class _De05TaoDeBuoc2CauTrucToanState
    extends State<De05TaoDeBuoc2CauTrucToan> {
  late int _multipleChoiceCount;
  late int _trueFalseCount;
  late int _shortAnswerCount;
  @override 
  void initState()
  {
    super.initState();
    _multipleChoiceCount = widget.draft.multipleChoiceCount;
    _trueFalseCount = widget.draft.trueFalseCount;
    _shortAnswerCount = widget.draft.shortAnswerCount;
  }

  static const double _multipleChoicePoint = 0.25;
  static const double _trueFalseTotalPoint = 1.0;
  static const double _shortAnswerPoint = 0.5;

  int get _totalQuestions =>
      _multipleChoiceCount + _trueFalseCount + _shortAnswerCount;

  double get _totalPoints =>
      _multipleChoiceCount * _multipleChoicePoint +
      _trueFalseCount * _trueFalseTotalPoint +
      _shortAnswerCount * _shortAnswerPoint;

  void _changeCount(int part, int change) {

    setState(() {
      switch (part) {
        case 1:
          _multipleChoiceCount =
              (_multipleChoiceCount + change).clamp(0, 100);
          break;
        case 2:
          _trueFalseCount = (_trueFalseCount + change).clamp(0, 100);
          break;
        case 3:
          _shortAnswerCount = (_shortAnswerCount + change).clamp(0, 100);
          break;
      }
    });
    widget.draft.multipleChoiceCount = _multipleChoiceCount;
    widget.draft.trueFalseCount = _trueFalseCount;
    widget.draft.shortAnswerCount = _shortAnswerCount;
  }

  void _goBack() {
    Navigator.pop(context);
  }

  void _continue() {
    if (_totalQuestions == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn ít nhất một câu hỏi'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => De07SoanDeTongQuanToan(draft:widget.draft)
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildStepIndicator(),
                          const SizedBox(height: 20),

                          _buildPartCard(
                            partNumber: 'I',
                            title: 'Phần I – Nhiều lựa chọn',
                            subtitle: 'Chọn 1 trong 4 phương án A, B, C, D',
                            count: _multipleChoiceCount,
                            points: '0,25 điểm/câu',
                            total:
                                '${(_multipleChoiceCount * _multipleChoicePoint).toStringAsFixed(2).replaceAll('.', ',')} điểm',
                            part: 1,
                          ),

                          _buildPartCard(
                            partNumber: 'II',
                            title: 'Phần II – Đúng sai',
                            subtitle: 'Mỗi câu có 4 ý a), b), c), d)',
                            count: _trueFalseCount,
                            points: 'Tối đa 1,0 điểm/câu',
                            total:
                                '${(_trueFalseCount * _trueFalseTotalPoint).toStringAsFixed(1).replaceAll('.', ',')} điểm',
                            part: 2,
                            note:
                                'Chấm điểm theo số ý đúng trong mỗi câu.',
                          ),

                          _buildPartCard(
                            partNumber: 'III',
                            title: 'Phần III – Trả lời ngắn',
                            subtitle: 'Đáp án là số, tối đa 4 ký tự',
                            count: _shortAnswerCount,
                            points: '0,5 điểm/câu',
                            total:
                                '${(_shortAnswerCount * _shortAnswerPoint).toStringAsFixed(1).replaceAll('.', ',')} điểm',
                            part: 3,
                          ),

                          const SizedBox(height: 4),
                          _buildSummary(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: _background,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _goBack,
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: _navy,
                  size: 21,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 35,
                  minHeight: 35,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Cấu trúc đề',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Toán · 90 phút · Theo cấu trúc THPT',
            style: TextStyle(
              color: _blue,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    final steps = [
      'Thông tin',
      'Cấu trúc',
      'Chọn câu',
      'Xem lại',
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: List.generate(steps.length, (index) {
        final active = index <= 1;

        return SizedBox(
          width: (MediaQuery.of(context).size.width - 60) / 2,
          child: Row(
            children: [
              Container(
                width: 25,
                height: 25,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? _navy : Colors.white,
                  borderRadius: BorderRadius.circular(9),
                  border: active
                      ? null
                      : Border.all(color: const Color(0xFF9AA6BD)),
                ),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: active ? Colors.white : const Color(0xFF9AA6BD),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  steps[index],
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: active ? _navy : _grey,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildPartCard({
    required String partNumber,
    required String title,
    required String subtitle,
    required int count,
    required String points,
    required String total,
    required int part,
    String? note,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF174D94)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDBE6FB),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  partNumber,
                  style: const TextStyle(
                    color: _navy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _navy,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: _grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          LayoutBuilder(
            builder: (context, constraints) {
              final width = (constraints.maxWidth - 16) / 3;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: width,
                    child: _buildCountControl(count, part),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: width,
                    child: _buildInfoBox(
                      label: 'Điểm / câu',
                      value: points,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: width,
                    child: _buildInfoBox(
                      label: 'Tổng điểm',
                      value: total,
                      valueColor: _green,
                    ),
                  ),
                ],
              );
            },
          ),

          if (note != null) ...[
            const SizedBox(height: 12),
            Text(
              note,
              style: const TextStyle(
                color: _grey,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCountControl(int count, int part) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Số câu',
            style: TextStyle(
              color: _grey,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              _buildCounterButton(
                icon: Icons.remove,
                onTap: () => _changeCount(part, -1),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    '$count',
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              _buildCounterButton(
                icon: Icons.add,
                onTap: () => _changeCount(part, 1),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounterButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: const Color(0xFFDBE6FB),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: 27,
          height: 29,
          child: Icon(
            icon,
            color: _navy,
            size: 17,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBox({
    required String label,
    required String value,
    Color valueColor = _navy,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 70),
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: _grey,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFD4E8D1),
        border: Border.all(color: _green),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: _green,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Tổng: $_totalQuestions câu · '
              '${_totalPoints.toStringAsFixed(2).replaceAll('.', ',')} điểm',
              style: const TextStyle(
                color: _green,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      color: _background,
      padding: const EdgeInsets.fromLTRB(20, 13, 20, 20),
      child: Row(
        children: [
          Expanded(
            child: _buildBottomButton(
              label: 'Quay lại',
              background: const Color(0xFFEFD7D7),
              foreground: const Color(0xFF3A1818),
              onTap: _goBack,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildBottomButton(
              label: 'Tiếp tục',
              background: _green,
              foreground: Colors.white,
              onTap: _continue,
              icon: Icons.arrow_forward_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton({
    required String label,
    required Color background,
    required Color foreground,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return SizedBox(
      height: 49,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 7),
                Icon(
                  icon,
                  color: foreground,
                  size: 18,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
