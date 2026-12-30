import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../theme/app_colors.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({
    super.key,
    required this.attempts,
  });

  final List<QuizAttempt> attempts;

  @override
  Widget build(BuildContext context) {
    final totalQuizzes = attempts.length;
    final bestScore = totalQuizzes == 0
        ? 0
        : attempts.map((a) => a.percent).reduce((a, b) => a > b ? a : b);
    final completedTopics = attempts
        .map((a) => a.title)
        .where((title) => QuizData.categories.any((c) => c.title == title))
        .toSet()
        .length;
    final totalCategories = QuizData.categories.length;

    final badges = [
      (
        title: 'First Step',
        description: 'Complete your very first quiz.',
        icon: Icons.flag_rounded,
        unlocked: totalQuizzes >= 1,
        useAccent: false,
      ),
      (
        title: 'High Scorer',
        description: 'Score 80% or higher on any quiz.',
        icon: Icons.star_rounded,
        unlocked: bestScore >= 80,
        useAccent: true,
      ),
      (
        title: 'Perfect 100%',
        description: 'Get every single answer right in a quiz.',
        icon: Icons.workspace_premium_rounded,
        unlocked: bestScore == 100,
        useAccent: true,
      ),
      (
        title: 'Topic Explorer',
        description: 'Complete at least 3 different quiz categories.',
        icon: Icons.explore_rounded,
        unlocked: completedTopics >= 3,
        useAccent: false,
      ),
      (
        title: 'First Aid Master',
        description: 'Complete all $totalCategories first aid categories.',
        icon: Icons.shield_rounded,
        unlocked: completedTopics >= totalCategories,
        useAccent: true,
      ),
      (
        title: 'Dedicated Learner',
        description: 'Complete 5 quizzes in total.',
        icon: Icons.emoji_events_rounded,
        unlocked: totalQuizzes >= 5,
        useAccent: false,
      ),
    ];

    final unlockedCount = badges.where((b) => b.unlocked).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.darkBlue, AppColors.primaryBlue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.military_tech_rounded,
                              color: AppColors.primaryRed,
                              size: 34,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$unlockedCount of ${badges.length} Badges Unlocked',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Complete quizzes to earn every first aid badge.',
                                  style: TextStyle(
                                    color: AppColors.white.withValues(
                                      alpha: 0.9,
                                    ),
                                    fontSize: 13.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    for (final badge in badges) ...[
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: badge.unlocked
                                ? (badge.useAccent
                                      ? AppColors.primaryRed
                                      : AppColors.primaryBlue)
                                : AppColors.border,
                            width: badge.unlocked ? 1.6 : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: badge.unlocked
                                    ? (badge.useAccent
                                          ? AppColors.softRed
                                          : AppColors.softBlue)
                                    : AppColors.background,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                badge.icon,
                                size: 28,
                                color: badge.unlocked
                                    ? (badge.useAccent
                                          ? AppColors.primaryRed
                                          : AppColors.primaryBlue)
                                    : AppColors.textSecondary.withValues(
                                        alpha: 0.5,
                                      ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    badge.title,
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w800,
                                      color: badge.unlocked
                                          ? AppColors.textPrimary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    badge.description,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: badge.unlocked
                                    ? AppColors.softBlue
                                    : AppColors.background,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                badge.unlocked ? 'Unlocked' : 'Locked',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: badge.unlocked
                                      ? AppColors.primaryBlue
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
