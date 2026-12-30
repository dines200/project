import 'package:aidquiz/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AidQuiz splash screen transitions to home and opens quiz', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AidQuizApp());

    // Splash screen renders logo title and subtitle
    expect(find.text('AidQuiz'), findsOneWidget);
    expect(find.text('FIRST AID PRACTICE QUIZ'), findsOneWidget);

    // Wait for splash screen timer + fade transition to HomeScreen
    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Start Quick Quiz'), findsOneWidget);
    expect(find.text('Quiz Categories'), findsOneWidget);
    expect(find.text('CPR & AED'), findsOneWidget);

    await tester.tap(find.text('Start Quick Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 8'), findsOneWidget);
  });
}
