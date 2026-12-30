import 'package:material_ui/material_ui.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizCategory {
  const QuizCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.useRedAccent,
    required this.questions,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool useRedAccent;
  final List<QuizQuestion> questions;
}

class QuizData {
  const QuizData._();

  static const List<QuizCategory> categories = [
    QuizCategory(
      id: 'cpr',
      title: 'CPR & AED',
      subtitle: 'Heart & breathing care',
      icon: Icons.favorite_rounded,
      useRedAccent: true,
      questions: [
        QuizQuestion(
          category: 'CPR & AED',
          question:
              'What is the recommended chest compression rate for adult CPR?',
          options: [
            '60 to 80 per minute',
            '100 to 120 per minute',
            '140 to 160 per minute',
            '40 to 60 per minute',
          ],
          correctIndex: 1,
          explanation:
              'Push hard and fast at 100 to 120 compressions per minute in the center of the chest.',
        ),
        QuizQuestion(
          category: 'CPR & AED',
          question:
              'When using an AED on an adult, what should you do right before pressing the shock button?',
          options: [
            'Start chest compressions',
            'Ensure no one is touching the person',
            'Remove the AED pads',
            'Give two rescue breaths',
          ],
          correctIndex: 1,
          explanation:
              'Make sure everyone stands clear so no one else receives the electric shock.',
        ),
      ],
    ),
    QuizCategory(
      id: 'bleeding',
      title: 'Bleeding',
      subtitle: 'Cuts & wound control',
      icon: Icons.healing_rounded,
      useRedAccent: false,
      questions: [
        QuizQuestion(
          category: 'Bleeding',
          question:
              'What is the first step to control severe external bleeding?',
          options: [
            'Apply ice directly to the wound',
            'Apply firm, direct pressure',
            'Remove all bandages repeatedly',
            'Rinse with hot water',
          ],
          correctIndex: 1,
          explanation:
              'Direct, steady pressure with a clean cloth or sterile dressing helps stop bleeding quickly.',
        ),
        QuizQuestion(
          category: 'Bleeding',
          question:
              'If blood soaks through the first bandage on a wound, what should you do?',
          options: [
            'Take it off and start over',
            'Leave the wound uncovered',
            'Add more bandages on top and keep pressing',
            'Wrap it loosely with tape',
          ],
          correctIndex: 2,
          explanation:
              'Removing the first dressing can disturb clotting. Add fresh layers on top and maintain pressure.',
        ),
      ],
    ),
    QuizCategory(
      id: 'burns',
      title: 'Burns',
      subtitle: 'Minor & heat injuries',
      icon: Icons.local_fire_department_rounded,
      useRedAccent: true,
      questions: [
        QuizQuestion(
          category: 'Burns',
          question: 'How should you immediately treat a minor thermal burn?',
          options: [
            'Apply butter or oil',
            'Cool under cool running water',
            'Pop any blisters immediately',
            'Rub with ice cubes',
          ],
          correctIndex: 1,
          explanation:
              'Run cool (not cold) water over the burn for about 10 to 20 minutes to reduce heat and pain.',
        ),
        QuizQuestion(
          category: 'Burns',
          question:
              'Which material is best to loosely cover a cooled minor burn?',
          options: [
            'Fluffy cotton wool',
            'Clean, non-stick sterile gauze',
            'Adhesive tape directly on skin',
            'Dry wool cloth',
          ],
          correctIndex: 1,
          explanation:
              'A clean, non-stick sterile dressing protects the skin without leaving fibers in the wound.',
        ),
      ],
    ),
    QuizCategory(
      id: 'choking',
      title: 'Choking',
      subtitle: 'Airway emergencies',
      icon: Icons.air_rounded,
      useRedAccent: false,
      questions: [
        QuizQuestion(
          category: 'Choking',
          question:
              'What should you encourage first if a choking adult can still cough forcefully?',
          options: [
            'Perform abdominal thrusts immediately',
            'Encourage them to keep coughing',
            'Give them a glass of water',
            'Have them lie flat on their back',
          ],
          correctIndex: 1,
          explanation:
              'A strong cough is the most effective way to clear a partial airway blockage.',
        ),
        QuizQuestion(
          category: 'Choking',
          question:
              'Where do you place your hands for abdominal thrusts on a conscious adult?',
          options: [
            'On the lower chest bone',
            'Just above the belly button',
            'On the upper shoulders',
            'Below the hips',
          ],
          correctIndex: 1,
          explanation:
              'Place a fist just above the navel and give quick inward and upward thrusts.',
        ),
      ],
    ),
  ];

  static List<QuizQuestion> get allQuestions => [
    for (final category in categories) ...category.questions,
  ];
}
