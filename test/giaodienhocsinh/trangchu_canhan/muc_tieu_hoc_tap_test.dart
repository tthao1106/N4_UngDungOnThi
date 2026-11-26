import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ungdungonthi/giaodienhocsinh/trangchu_canhan/MucTieuHocTap.dart';

void main() {
  testWidgets('saving a study goal closes the dialog and adds the goal', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: MucTieuHocTap()));

    await tester.tap(find.text('Thêm mục tiêu'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Ôn thi Toán');
    await tester.enterText(
      find.byType(TextFormField).last,
      'Luyện đề mỗi ngày',
    );
    await tester.tap(find.text('Lưu mục tiêu'));
    await tester.pumpAndSettle();

    expect(find.text('Ôn thi Toán'), findsOneWidget);
    expect(find.text('Luyện đề mỗi ngày'), findsOneWidget);
    expect(find.text('Lưu mục tiêu'), findsNothing);
  });
}
