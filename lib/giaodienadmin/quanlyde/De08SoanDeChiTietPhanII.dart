
import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De09ChonCauHoiChonChuyenDe.dart';
import 'package:ungdungonthi/giaodienadmin/quanlyde/De12ChonNgauNhienTheoMaTran.dart';
import 'package:ungdungonthi/models/admin/exam_draft.dart';

const _navy = Color(0xFF072C56);
const _blue = Color(0xFF144497);
const _green = Color(0xFF168763);
const _grey = Color(0xFF6B7280);
const _background = Color(0xFFF6F4F0);
const _border = Color(0xFFCBD5E1);

class De08SoanDeChiTietPhanII extends StatefulWidget {
  final ExamDraft draft;
  const De08SoanDeChiTietPhanII({super.key, required this.draft});

  @override
  State<De08SoanDeChiTietPhanII> createState() =>
      De08SoanDeChiTietPhanIIState();
}

class De08SoanDeChiTietPhanIIState
    extends State<De08SoanDeChiTietPhanII> {
  final List<Map<String, String>> _questions = [
    {
      'number': '13',
      'level': 'Vận dụng',
      'code': '#Q-0148',
      'content':
          'Cho hàm số f(x) = x³ − 3x. Xét tính đúng sai của các mệnh đề sau.',
    },
    {
      'number': '14',
      'level': 'Thông hiểu',
      'code': '#Q-0126',
      'content':
          'Cho hàm số y = (x − 1)/(x + 2). Xét tính đúng sai của các mệnh đề sau.',
    },
    {
      'number': '15',
      'level': 'Vận dụng',
      'code': '#Q-0118',
      'content':
          'Một vật chuyển động có vận tốc v(t) = 3t² − 6t. Xét các mệnh đề sau.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _examTitle(),
                    _progressCard(),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(27, 0, 20, 12),
                      child: Text(
                        'Kéo biểu tượng ⋮⋮ để đổi thứ tự câu trong phần.',
                        style: TextStyle(
                          color: _grey,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    ..._questions.map(
                      (question) => _questionCard(question),
                    ),
              
                  ],
                ),
              ),
            ),
            _bottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      color: _background,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back, color: _navy),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 35,
              minHeight: 35,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Phần II – Đúng sai',
              style: TextStyle(
                color: _navy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _examTitle() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(27, 17, 20, 18),
      child: Text(
        'Đề thi thử THPT 2026 – Toán (Đề 01)',
        style: TextStyle(
          color: _blue,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _progressCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        border: Border.all(color: _blue),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Đã chọn 3/4 câu',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _navy,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                '3,0 / 4,0 điểm',
                style: TextStyle(
                  color: _green,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: const LinearProgressIndicator(
              value: 0.75,
              minHeight: 6,
              backgroundColor: Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation(Color(0xFFF59E0B)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _questionCard(Map<String, String> question) {
    final level = question['level']!;
    final isApplication = level == 'Vận dụng';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 10,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.drag_indicator,
                color: _grey,
                size: 20,
              ),
              const SizedBox(width: 5),
              Text(
                'Câu ${question['number']}',
                style: const TextStyle(
                  color: _navy,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isApplication
                        ? const Color(0xFFFDE8CF)
                        : const Color(0xFFD6E4F7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    level,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isApplication
                          ? const Color(0xFFB45309)
                          : _blue,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  question['code']!,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: _grey,
                    fontSize: 11,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              const Icon(
                Icons.more_horiz,
                size: 16,
                color: _grey,
              ),
            ],
          ),
          const SizedBox(height: 9),
          Padding(
            padding: const EdgeInsets.only(left: 2, right: 2),
            child: Text(
              question['content']!,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  

  Widget _bottomButtons() {
    return Container(
      width: double.infinity,
      color: _background,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const De12ChonNgauNhienTheoMaTran()));
              },
              icon: const Icon(Icons.shuffle, size: 17),
              label: const Text(
                'Ngẫu nhiên',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF0B7124),
                backgroundColor: Colors.white,
                side: const BorderSide(
                  color: Color(0xFF159D31),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        De09ChonCauHoiChonChuyenDe(draft: widget.draft, partNumber: 2),
                  ),
                );
              },
              icon: const Icon(Icons.library_add, size: 17),
              label: const Text(
                'Từ ngân hàng',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color(0xFF0B7024),
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

