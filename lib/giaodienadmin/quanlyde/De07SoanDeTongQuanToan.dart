import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De01DanhSachDeThi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De05TaoDeBuoc2CauTrucToan.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De09ChonCauHoiChonChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De11XemNhanhCauHoi.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De15TaoDeBuoc4XemLai.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';

const Color _blue = Color(0xFF144497);
const Color _navy = Color(0xFF072C56);
const Color _green = Color(0xFF168763);
const Color _grey = Color(0xFF6B7280);
const Color _background = Color(0xFFF6F4F0);

class De07SoanDeTongQuanToan extends StatefulWidget {
  final ExamDraft draft;
  const De07SoanDeTongQuanToan({super.key, required this.draft});

  @override
  State<De07SoanDeTongQuanToan> createState() => De07SoanDeTongQuanToanState();
}

class De07SoanDeTongQuanToanState extends State<De07SoanDeTongQuanToan> {
  // Số câu cần có trong từng phần.
  int get _requiredPart1 => widget.draft.multipleChoiceCount;
  int get _requiredPart2 => widget.draft.trueFalseCount;
  int get _requiredPart3 => widget.draft.shortAnswerCount;

  int get _selectedPart1 => widget.draft.selectedMultipleChoice;
  int get _selectedPart2 => widget.draft.selectedTrueFalse;
  int get _selectedPart3 => widget.draft.selectedShortAnswer;

  int get _totalRequired => _requiredPart1 + _requiredPart2 + _requiredPart3;

  int get _totalSelected => _selectedPart1 + _selectedPart2 + _selectedPart3;

  int get _remaining => _totalRequired - _totalSelected;

  double get _progress =>
      _totalRequired == 0 ? 0 : _totalSelected / _totalRequired;

  bool get _isComplete => _totalSelected >= _totalRequired;

  double get _selectedPoints =>
      _selectedPart1 * 0.25 + _selectedPart2 * 1.0 + _selectedPart3 * 0.5;

  double get _totalPoints =>
      _requiredPart1 * 0.25 + _requiredPart2 * 1.0 + _requiredPart3 * 0.5;

  Future<void> _openQuestionBank(int partNumber) async {
    final result = await Navigator.push<List<ExamDraftQuestion>>(
      context,
      MaterialPageRoute(
        builder: (_) => De09ChonCauHoiChonChuyenDe(
          draft: widget.draft,
          partNumber: partNumber,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        widget.draft.questions.removeWhere((q) => q.partNumber == partNumber);

        widget.draft.questions.addAll(result);
      });
    }
  }

  void _openPreview() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const De11XemNhanhCauHoi()),
    );
  }

  void _goBack() {
    Navigator.pop(context);
  }

  void _saveDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Chức năng lưu nháp sẽ được kết nối sau.')),
    );
  }

  void _continue() {
    if (!_isComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Bạn cần chọn thêm $_remaining câu để tiếp tục.'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => De15TaoDeBuoc4XemLai(draft: widget.draft),
      ),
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
                          const SizedBox(height: 18),

                          _buildOverallProgress(),
                          const SizedBox(height: 14),

                          _buildPartCard(
                            partNumber: 'I',
                            title: 'Phần I – Nhiều lựa chọn',
                            subtitle: '$_requiredPart1 câu',
                            selected: _selectedPart1,
                            required: _requiredPart1,
                            color: _green,
                            statusColor: _green,
                            statusText: _selectedPart1 >= _requiredPart1
                                ? 'Đã đủ câu'
                                : 'Còn thiếu ${_requiredPart1 - _selectedPart1} câu',
                          ),

                          _buildPartCard(
                            partNumber: 'II',
                            title: 'Phần II – Đúng sai',
                            subtitle: '$_requiredPart2 câu',
                            selected: _selectedPart2,
                            required: _requiredPart2,
                            color: const Color(0xFFF59E0B),
                            statusColor: const Color(0xFFB45309),
                            statusText: _selectedPart2 >= _requiredPart2
                                ? 'Đã đủ câu'
                                : 'Còn thiếu ${_requiredPart2 - _selectedPart2} câu',
                          ),

                          _buildPartCard(
                            partNumber: 'III',
                            title: 'Phần III – Trả lời ngắn',
                            subtitle: '$_requiredPart3 câu',
                            selected: _selectedPart3,
                            required: _requiredPart3,
                            color: _blue,
                            statusColor: _grey,
                            statusText: _selectedPart3 == 0
                                ? 'Chưa chọn câu nào'
                                : _selectedPart3 >= _requiredPart3
                                ? 'Đã đủ câu'
                                : 'Còn thiếu ${_requiredPart3 - _selectedPart3} câu',
                            showRandomButton: true,
                          ),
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
                constraints: const BoxConstraints(minWidth: 35, minHeight: 35),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Soạn đề',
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
            'Đề thi thử THPT 2026 – Toán (Đề 01)',
            style: TextStyle(
              color: _blue,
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

  Widget _buildStepIndicator() {
    final steps = ['Thông tin', 'Cấu trúc', 'Chọn câu', 'Xem lại'];

    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: List.generate(steps.length, (index) {
        final isDone = index < 2;
        final isActive = index == 2;

        final color = (isDone || isActive) ? _blue : const Color(0xFF9AA6BD);

        return SizedBox(
          width: (MediaQuery.of(context).size.width - 60) / 2,
          child: Row(
            children: [
              Container(
                width: 25,
                height: 25,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isActive
                      ? _blue
                      : isDone
                      ? const Color(0xFFDBE6FB)
                      : Colors.white,
                  border: Border.all(color: color),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: isActive ? Colors.white : color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  steps[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: color,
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

  Widget _buildOverallProgress() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF174D94)),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Đã chọn $_totalSelected/$_totalRequired câu',
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${_selectedPoints.toStringAsFixed(1).replaceAll('.', ',')} / '
                '${_totalPoints.toStringAsFixed(1).replaceAll('.', ',')} điểm',
                style: const TextStyle(
                  color: _green,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: _progress.clamp(0.0, 1.0),
              minHeight: 7,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF14AE5C),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _isComplete
                ? 'Đã chọn đủ số câu theo cấu trúc đề.'
                : 'Còn thiếu $_remaining câu mới có thể chuyển sang bước xem lại.',
            style: TextStyle(
              color: _isComplete ? _green : const Color(0xFFB45309),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartCard({
    required String partNumber,
    required String title,
    required String subtitle,
    required int selected,
    required int required,
    required Color color,
    required Color statusColor,
    required String statusText,
    bool showRandomButton = false,
  }) {
    final progress = required == 0 ? 0.0 : selected / required;
    final isComplete = selected >= required;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF174D94)),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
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
                    fontSize: 14,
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
                      style: const TextStyle(color: _grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isComplete
                      ? const Color(0xFFD4E8D1)
                      : const Color(0xFFFDE8CF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$selected/$required',
                  style: TextStyle(
                    color: isComplete ? _green : const Color(0xFFB45309),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),

          const SizedBox(height: 9),

          Text(statusText, style: TextStyle(color: statusColor, fontSize: 12)),

          const SizedBox(height: 13),

          LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 350;

              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: _buildActionButton(
                      label: 'Chọn từ ngân hàng',
                      icon: Icons.library_books_outlined,
                      foreground: Colors.white,
                      background: _blue,
                      onTap: () => _openQuestionBank(
                        partNumber == 'I'
                            ? 1
                            : partNumber == 'II'
                            ? 2
                            : 3,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color foreground,
    required Color background,
    required VoidCallback onTap,
    Color? borderColor,
  }) {
    return SizedBox(
      height: 43,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              border: borderColor == null
                  ? null
                  : Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: foreground, size: 17),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: foreground,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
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
              label: 'Lưu nháp',
              background: Colors.white,
              foreground: const Color(0xFF0B7124),
              borderColor: const Color(0xFF159D31),
              onTap: _saveDraft,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildBottomButton(
              label: 'Tiếp tục',
              background: _isComplete ? _green : const Color(0xFFCBD5E1),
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
    Color? borderColor,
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
          child: Container(
            decoration: BoxDecoration(
              border: borderColor == null
                  ? null
                  : Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: foreground,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 6),
                  Icon(icon, color: foreground, size: 18),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
