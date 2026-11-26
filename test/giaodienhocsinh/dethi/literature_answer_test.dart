import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/LamBaiThi.dart';
import 'package:ungdungonthi/giaodienhocsinh/dethi/KetQuaBaiLam.dart';

void main() {
  testWidgets('literature essay answer field grows as text is entered', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(900, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: LamBaiThi(
          examId: 'exam-1',
          attemptId: 'attempt-1',
          examDetail: {
            'duration': 90,
            'questions': [
              {
                'questionId': 'question-1',
                'questionType': 'LITERATURE_WRITING',
                'questionContent': 'Viết bài văn theo đề bài.',
                'answers': [],
              },
            ],
          },
        ),
      ),
    );

    final field = find.byKey(const ValueKey('essay-answer-0'));
    await tester.ensureVisible(field);
    await tester.pumpAndSettle();
    final initialHeight = tester.getSize(field).height;

    await tester.enterText(
      field,
      List.generate(14, (index) => 'Dòng ${index + 1}').join('\n'),
    );
    await tester.pump();

    final textField = tester.widget<TextField>(field);
    expect(textField.maxLines, isNull);
    expect(textField.controller!.text.split('\n'), hasLength(14));
    expect(tester.getSize(field).height, greaterThan(initialHeight));
  });

  testWidgets('literature result marks submitted writing as pending review', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(900, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: KetQuaBaiLam(
          tenDeThi: 'Đề Văn',
          ketQuaApi: {
            'score': null,
            'totalItems': 0,
            'correctItems': 0,
            'manualGradingQuestionCount': 1,
            'pendingManualGradingCount': 1,
            'details': [
              {
                'questionId': 'question-1',
                'questionContent': 'Hãy viết bài văn.',
                'questionType': 'LITERATURE_WRITING',
                'questionOrder': 1,
                'studentAnswer': 'Bài văn đã nộp',
                'isAnswered': true,
                'requiresManualGrading': true,
              },
            ],
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Đề Văn\nPhần tự luận chưa được chấm tự động.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Xem đáp án và giải thích'));
    await tester.pumpAndSettle();

    expect(find.text('Chờ chấm'), findsOneWidget);
    expect(find.text('Bài làm: Bài văn đã nộp'), findsOneWidget);
  });
}
