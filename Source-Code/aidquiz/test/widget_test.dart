import 'package:aidquiz/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'AidQuiz flows from splash to welcome to home and navigation works',
    (WidgetTester tester) async {
      await tester.pumpWidget(const AidQuizApp());

      // Splash screen renders logo title and subtitle
      expect(find.text('AidQuiz'), findsOneWidget);
      expect(find.text('FIRST AID PRACTICE QUIZ'), findsOneWidget);

      // Transition to WelcomeScreen
      await tester.pump(const Duration(milliseconds: 2200));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to\nFirst Aid Learning'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      // Navigate to HomeScreen
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to AidQuiz!'), findsOneWidget);
      expect(find.text('Start Quick Quiz'), findsOneWidget);
      expect(find.text('Basic First Aid'), findsOneWidget);
      expect(find.text('CPR'), findsOneWidget);
      expect(find.text('Burns'), findsOneWidget);
      expect(find.text('Bleeding'), findsOneWidget);
      expect(find.text('Fractures'), findsOneWidget);

      // Switch to Tips tab via bottom navigation
      await tester.tap(find.text('Tips'));
      await tester.pumpAndSettle();
      expect(find.text('Quick First Aid Tips'), findsOneWidget);

      // Switch back to Home and open quiz instructions, then start quiz
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start Quick Quiz'));
      await tester.pumpAndSettle();

      expect(find.text('Quiz Instructions'), findsOneWidget);
      await tester.tap(find.text('Start Quiz'));
      await tester.pumpAndSettle();

      expect(find.text('Question 1 of 10'), findsOneWidget);
    },
  );
}
