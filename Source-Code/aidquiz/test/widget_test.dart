import 'package:aidquiz/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'AidQuiz full flow: splash, welcome, all tabs, quiz, prev/next, results, and profile update',
    (WidgetTester tester) async {
      await tester.pumpWidget(const AidQuizApp());

      // 1. Splash screen
      expect(find.text('AidQuiz'), findsOneWidget);
      expect(find.text('FIRST AID PRACTICE QUIZ'), findsOneWidget);

      // 2. Welcome screen
      await tester.pump(const Duration(milliseconds: 2200));
      await tester.pumpAndSettle();
      expect(find.text('Welcome to\nFirst Aid Learning'), findsOneWidget);
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      // 3. Home screen
      expect(find.text('Welcome to AidQuiz!'), findsOneWidget);
      expect(find.text('Basic First Aid'), findsOneWidget);
      expect(find.text('CPR'), findsOneWidget);
      expect(find.text('Burns'), findsOneWidget);
      expect(find.text('Bleeding'), findsOneWidget);
      expect(find.text('Fractures'), findsOneWidget);

      // 4. Bottom navigation tabs: Quizzes, Tips, Ranks, Profile
      await tester.tap(find.text('Quizzes'));
      await tester.pumpAndSettle();
      expect(find.text('Choose a Quiz'), findsOneWidget);

      await tester.tap(find.text('Tips'));
      await tester.pumpAndSettle();
      expect(find.text('Quick First Aid Tips'), findsOneWidget);
      expect(find.text('Emergency Numbers'), findsOneWidget);

      await tester.tap(find.text('Ranks'));
      await tester.pumpAndSettle();
      expect(find.text('Top First Aid Learners'), findsOneWidget);
      expect(find.text('GOLD'), findsOneWidget);
      expect(find.text('SILVER'), findsOneWidget);
      expect(find.text('BRONZE'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('First Aid Learner'), findsOneWidget);
      expect(find.text('Learning Progress'), findsOneWidget);

      // 5. Launch CPR category quiz from Quizzes tab -> Quiz Instructions
      await tester.tap(find.text('Quizzes').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('CPR'));
      await tester.pumpAndSettle();
      expect(find.text('Quiz Instructions'), findsOneWidget);
      await tester.tap(find.text('Start Quiz'));
      await tester.pumpAndSettle();

      // 6. Answer Question 1 (correct: B)
      expect(find.text('Question 1 of 2'), findsOneWidget);
      await tester.tap(find.text('100 to 120 per minute'));
      await tester.pumpAndSettle();
      expect(find.text('Score: 1'), findsOneWidget);

      // 7. Next Question -> Prev -> Next Question
      await tester.tap(find.text('Next Question'));
      await tester.pumpAndSettle();
      expect(find.text('Question 2 of 2'), findsOneWidget);

      await tester.tap(find.text('Prev'));
      await tester.pumpAndSettle();
      expect(find.text('Question 1 of 2'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pumpAndSettle();
      expect(find.text('Question 2 of 2'), findsOneWidget);

      // 8. Answer Question 2 (correct: B) and see Results
      await tester.tap(find.text('Ensure no one is touching the person'));
      await tester.pumpAndSettle();
      expect(find.text('Score: 2'), findsOneWidget);

      await tester.tap(find.text('See Results'));
      await tester.pumpAndSettle();
      expect(find.text('Quiz Results'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);
      expect(find.text('Final Answers'), findsOneWidget);
      expect(find.text('Try Again'), findsOneWidget);

      // 9. Return Home and verify Profile/Progress updated
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      await tester.drag(find.text('Learning Progress'), const Offset(0, -500));
      await tester.pumpAndSettle();
      expect(find.text('Recent Quiz Details'), findsOneWidget);
      expect(find.text('Score: 2 / 2'), findsOneWidget);
    },
  );
}
