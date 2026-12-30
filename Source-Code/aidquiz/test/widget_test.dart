import 'package:aidquiz/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AidQuiz home screen renders and opens quiz', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AidQuizApp());

    expect(find.text('AidQuiz'), findsOneWidget);
    expect(find.text('Start Quick Quiz'), findsOneWidget);
    expect(find.text('Quiz Categories'), findsOneWidget);
    expect(find.text('CPR & AED'), findsOneWidget);

    await tester.tap(find.text('Start Quick Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 8'), findsOneWidget);
  });
}
