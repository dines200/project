import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../theme/app_colors.dart';
import 'quiz_screen.dart';

class QuizInstructionsScreen extends StatelessWidget {
  const QuizInstructionsScreen({
    super.key,
    required this.title,
    required this.questions,
  });

  final String title;
  final List<QuizQuestion> questions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Instructions')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.darkBlue,
                                  AppColors.primaryBlue,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Icon(
                                    Icons.rule_rounded,
                                    color: AppColors.primaryRed,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  title,
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${questions.length} multiple-choice questions • Pass mark: 70%',
                                  style: TextStyle(
                                    color: AppColors.white.withValues(
                                      alpha: 0.9,
                                    ),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Text(
                            'Before You Start',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const _InstructionTile(
                            step: '1',
                            title: 'Read Carefully',
                            description:
                                'Each question has four options with only one correct first aid answer.',
                            useRedAccent: false,
                          ),
                          const SizedBox(height: 10),
                          const _InstructionTile(
                            step: '2',
                            title: 'Tap to Answer',
                            description:
                                'Select an option to see instant feedback and a short explanation.',
                            useRedAccent: true,
                          ),
                          const SizedBox(height: 10),
                          const _InstructionTile(
                            step: '3',
                            title: 'Beat the Timer',
                            description:
                                'You have 15 seconds per question. The quiz submits automatically when time runs out.',
                            useRedAccent: false,
                          ),
                          const SizedBox(height: 10),
                          const _InstructionTile(
                            step: '4',
                            title: 'Review Your Score',
                            description:
                                'At the end, view your percentage, correct answers, and try again anytime.',
                            useRedAccent: true,
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.softRed,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: AppColors.primaryRed.withValues(
                                  alpha: 0.25,
                                ),
                              ),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.warning_amber_rounded,
                                  color: AppColors.primaryRed,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'For learning only. In a real emergency, always call your local emergency number.',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      height: 1.4,
                                      color: AppColors.darkRed,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final result =
                          await Navigator.of(context).push<QuizAttempt>(
                        MaterialPageRoute(
                          builder: (_) => QuizScreen(
                            title: title,
                            questions: questions,
                          ),
                        ),
                      );
                      if (context.mounted) {
                        Navigator.of(context).pop(result);
                      }
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start Quiz'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InstructionTile extends StatelessWidget {
  const _InstructionTile({
    required this.step,
    required this.title,
    required this.description,
    required this.useRedAccent,
  });

  final String step;
  final String title;
  final String description;
  final bool useRedAccent;

  @override
  Widget build(BuildContext context) {
    final accent =
        useRedAccent ? AppColors.primaryRed : AppColors.primaryBlue;
    final bg = useRedAccent ? AppColors.softRed : AppColors.softBlue;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              step,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: accent,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
