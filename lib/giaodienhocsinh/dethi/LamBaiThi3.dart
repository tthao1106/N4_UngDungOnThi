import 'package:flutter/material.dart';
import 'LamBaiThi.dart';

class LamBaiThi3 extends StatelessWidget {
  final String examId;
  final String attemptId;
  final Map<String, dynamic> examDetail;

  const LamBaiThi3({
    super.key,
    required this.examId,
    required this.attemptId,
    required this.examDetail,
  });

  @override
  Widget build(BuildContext context) {
    return LamBaiThi(
      examId: examId,
      attemptId: attemptId,
      examDetail: examDetail,
    );
  }
}