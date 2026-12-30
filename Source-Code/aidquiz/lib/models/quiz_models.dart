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
      id: 'basic_first_aid',
      title: 'Basic First Aid',
      subtitle: 'Essential emergency steps',
      icon: Icons.medical_services_rounded,
      useRedAccent: false,
      questions: [
        QuizQuestion(
          category: 'Basic First Aid',
          question:
              'What is the very first thing you should check before helping an injured person?',
          options: [
            'Check if the scene is safe',
            'Move the person immediately',
            'Give the person water',
            'Ask for their phone number',
          ],
          correctIndex: 0,
          explanation:
              'Always ensure the scene is safe for you and the victim before approaching to give first aid.',
        ),
        QuizQuestion(
          category: 'Basic First Aid',
          question:
              'If a person is unconscious but breathing normally, what position should you place them in?',
          options: [
            'Sitting upright',
            'Recovery position (on their side)',
            'Flat on their stomach',
            'Standing with support',
          ],
          correctIndex: 1,
          explanation:
              'The recovery position helps keep the airway clear and prevents choking.',
        ),
      ],
    ),
    QuizCategory(
      id: 'cpr',
      title: 'CPR',
      subtitle: 'Heart & breathing care',
      icon: Icons.favorite_rounded,
      useRedAccent: true,
      questions: [
        QuizQuestion(
          category: 'CPR',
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
          category: 'CPR',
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
      id: 'burns',
      title: 'Burns',
      subtitle: 'Minor & heat injuries',
      icon: Icons.local_fire_department_rounded,
      useRedAccent: false,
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
      id: 'bleeding',
      title: 'Bleeding',
      subtitle: 'Cuts & wound control',
      icon: Icons.healing_rounded,
      useRedAccent: true,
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
      id: 'fractures',
      title: 'Fractures',
      subtitle: 'Broken bones & splinting',
      icon: Icons.accessibility_new_rounded,
      useRedAccent: false,
      questions: [
        QuizQuestion(
          category: 'Fractures',
          question:
              'What should you do if you suspect a person has a broken bone?',
          options: [
            'Try to straighten the limb',
            'Keep the injured area still and supported',
            'Ask them to walk it off',
            'Massage the swollen area',
          ],
          correctIndex: 1,
          explanation:
              'Immobilize and support the injured limb as you found it to prevent further damage.',
        ),
        QuizQuestion(
          category: 'Fractures',
          question:
              'What can help reduce swelling on a suspected fracture before medical help arrives?',
          options: [
            'A warm heating pad',
            'A cold pack wrapped in a cloth',
            'Hot water soak',
            'Tightly twisting the limb',
          ],
          correctIndex: 1,
          explanation:
              'Apply a cloth-wrapped cold pack gently for short intervals to help ease pain and swelling.',
        ),
      ],
    ),
  ];

  static List<QuizQuestion> get allQuestions => [
    for (final category in categories) ...category.questions,
  ];
}

class QuizAttempt {
  const QuizAttempt({
    required this.title,
    required this.score,
    required this.total,
    required this.percent,
  });

  final String title;
  final int score;
  final int total;
  final int percent;
}
