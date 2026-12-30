import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'achievements_screen.dart';
import 'quiz_instructions_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _userName = 'First Aid Learner';
  final List<QuizAttempt> _attempts = [];

  int get _bestScorePercent {
    if (_attempts.isEmpty) return 0;
    return _attempts.map((a) => a.percent).reduce((a, b) => a > b ? a : b);
  }

  Future<void> _openQuiz({
    required String title,
    required List<QuizQuestion> questions,
  }) async {
    final result = await Navigator.of(context).push<QuizAttempt>(
      MaterialPageRoute(
        builder: (_) =>
            QuizInstructionsScreen(title: title, questions: questions),
      ),
    );
    if (result != null) {
      setState(() => _attempts.insert(0, result));
    }
  }

  Future<void> _editUserName() async {
    final controller = TextEditingController(text: _userName);
    final updated = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Edit Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Your Name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = controller.text.trim();
              Navigator.of(context).pop(value.isEmpty ? null : value);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (updated != null) {
      setState(() => _userName = updated);
    }
  }

  void _showAboutDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.medical_services_rounded, color: AppColors.primaryRed),
            SizedBox(width: 8),
            Text('About AidQuiz'),
          ],
        ),
        content: const Text(
          'AidQuiz helps you practice essential first aid knowledge through short, practical quizzes.\n\nNote: This app is for educational practice only. In a real emergency, call your local emergency number immediately.',
          style: TextStyle(height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pageTitles = const [
      'AidQuiz',
      'Quizzes',
      'First Aid Tips',
      'Leaderboard',
      'Profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.medical_services_rounded, size: 22),
            const SizedBox(width: 8),
            Text(pageTitles[_selectedIndex]),
          ],
        ),
        actions: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: AppTheme.themeModeNotifier,
            builder: (context, mode, _) {
              final isDark = mode == ThemeMode.dark;
              return IconButton(
                tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                onPressed: () {
                  AppTheme.themeModeNotifier.value =
                      isDark ? ThemeMode.light : ThemeMode.dark;
                },
                icon: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: AppColors.white,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.primaryRed,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'FIRST AID',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.7,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            _HomeTab(
              bestScorePercent: _bestScorePercent,
              onStartQuickQuiz: () => _openQuiz(
                title: 'Quick First Aid Quiz',
                questions: QuizData.allQuestions,
              ),
              onOpenCategory: (category) => _openQuiz(
                title: category.title,
                questions: category.questions,
              ),
              onGoToTab: (index) => setState(() => _selectedIndex = index),
              onShowAbout: _showAboutDialog,
            ),
            _QuizzesTab(
              onStartQuickQuiz: () => _openQuiz(
                title: 'Quick First Aid Quiz',
                questions: QuizData.allQuestions,
              ),
              onOpenCategory: (category) => _openQuiz(
                title: category.title,
                questions: category.questions,
              ),
            ),
            const _TipsTab(),
            _LeaderboardTab(
              userName: _userName,
              bestScorePercent: _bestScorePercent,
              quizzesCompleted: _attempts.length,
            ),
            _ProfileTab(
              userName: _userName,
              bestScorePercent: _bestScorePercent,
              attempts: _attempts,
              onEditName: _editUserName,
              onStartQuiz: () => _openQuiz(
                title: 'Quick First Aid Quiz',
                questions: QuizData.allQuestions,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.softBlue,
        elevation: 4,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(
              Icons.home_rounded,
              color: AppColors.primaryBlue,
            ),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(
              Icons.quiz_rounded,
              color: AppColors.primaryRed,
            ),
            label: 'Quizzes',
          ),
          NavigationDestination(
            icon: Icon(Icons.health_and_safety_outlined),
            selectedIcon: Icon(
              Icons.health_and_safety_rounded,
              color: AppColors.primaryBlue,
            ),
            label: 'Tips',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard_outlined),
            selectedIcon: Icon(
              Icons.leaderboard_rounded,
              color: AppColors.primaryRed,
            ),
            label: 'Ranks',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(
              Icons.person_rounded,
              color: AppColors.primaryBlue,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({
    required this.bestScorePercent,
    required this.onStartQuickQuiz,
    required this.onOpenCategory,
    required this.onGoToTab,
    required this.onShowAbout,
  });

  final int bestScorePercent;
  final VoidCallback onStartQuickQuiz;
  final ValueChanged<QuizCategory> onOpenCategory;
  final ValueChanged<int> onGoToTab;
  final VoidCallback onShowAbout;

  @override
  Widget build(BuildContext context) {
    final categories = QuizData.categories;
    final totalQuestions = QuizData.allQuestions.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome Message
              const Text(
                'Welcome to AidQuiz!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Ready to refresh your first aid skills today?',
                style: TextStyle(
                  fontSize: 14.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 18),
              _HeroBanner(
                totalQuestions: totalQuestions,
                onStartQuickQuiz: onStartQuickQuiz,
              ),
              const SizedBox(height: 20),
              _StatsRow(
                categoriesCount: categories.length,
                questionsCount: totalQuestions,
                bestScorePercent: bestScorePercent,
              ),
              const SizedBox(height: 24),
              const Text(
                'Explore',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _NavActionCard(
                      icon: Icons.quiz_rounded,
                      label: 'All Quizzes',
                      useRedAccent: true,
                      onTap: () => onGoToTab(1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _NavActionCard(
                      icon: Icons.lightbulb_rounded,
                      label: 'First Aid Tips',
                      useRedAccent: false,
                      onTap: () => onGoToTab(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _NavActionCard(
                      icon: Icons.info_rounded,
                      label: 'About App',
                      useRedAccent: true,
                      onTap: onShowAbout,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Quiz Categories',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextButton(
                    onPressed: () => onGoToTab(1),
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final crossAxisCount = width >= 600 ? 3 : 2;
                  final childAspectRatio = width < 360 ? 0.92 : 1.05;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: childAspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return _CategoryCard(
                        category: category,
                        onTap: () => onOpenCategory(category),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.softBlue,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primaryBlue.withValues(alpha: 0.2),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.primaryBlue,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Educational practice only. In a real emergency, call your local emergency number immediately.',
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w500,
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
    );
  }
}

class _QuizzesTab extends StatefulWidget {
  const _QuizzesTab({
    required this.onStartQuickQuiz,
    required this.onOpenCategory,
  });

  final VoidCallback onStartQuickQuiz;
  final ValueChanged<QuizCategory> onOpenCategory;

  @override
  State<_QuizzesTab> createState() => _QuizzesTabState();
}

class _QuizzesTabState extends State<_QuizzesTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = QuizData.categories;
    final totalQuestions = QuizData.allQuestions.length;
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = normalizedQuery.isEmpty
        ? categories
        : categories.where((category) {
            final matchesMeta =
                category.title.toLowerCase().contains(normalizedQuery) ||
                category.subtitle.toLowerCase().contains(normalizedQuery);
            final matchesQuestion = category.questions.any(
              (q) => q.question.toLowerCase().contains(normalizedQuery),
            );
            return matchesMeta || matchesQuestion;
          }).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Choose a Quiz',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Test your knowledge across all $totalQuestions questions or pick a single topic.',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search topics or quiz categories...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.primaryBlue,
                    ),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        color: AppColors.primaryBlue,
                        width: 1.6,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: widget.onStartQuickQuiz,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text('Start All Topics ($totalQuestions Questions)'),
                ),
                const SizedBox(height: 18),
                if (filtered.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 38,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'No matching topics found',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Try searching for CPR, burns, bleeding, or fractures.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  for (final category in filtered) ...[
                    _QuizListTile(
                      category: category,
                      onTap: () => widget.onOpenCategory(category),
                    ),
                    const SizedBox(height: 12),
                  ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TipsTab extends StatelessWidget {
  const _TipsTab();

  static const _tips = [
    (
      title: 'Basic First Aid',
      tip:
          'Always check that the scene is safe first. If a person is unconscious but breathing normally, place them in the recovery position.',
      icon: Icons.medical_services_rounded,
      useRed: false,
    ),
    (
      title: 'CPR',
      tip:
          'Push hard and fast in the center of the chest at 100–120 compressions per minute. Ensure everyone stands clear before delivering an AED shock.',
      icon: Icons.favorite_rounded,
      useRed: true,
    ),
    (
      title: 'Burns',
      tip:
          'Cool the burn under cool (not icy) running water for 10–20 minutes, then loosely cover it with clean, non-stick sterile gauze.',
      icon: Icons.local_fire_department_rounded,
      useRed: false,
    ),
    (
      title: 'Bleeding',
      tip:
          'Apply firm, direct pressure with a clean cloth. If blood soaks through, add more layers on top instead of removing the first dressing.',
      icon: Icons.healing_rounded,
      useRed: true,
    ),
    (
      title: 'Fractures',
      tip:
          'Do not try to straighten a broken bone. Keep the limb still and supported, and gently apply a cloth-wrapped cold pack to reduce swelling.',
      icon: Icons.accessibility_new_rounded,
      useRed: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Quick First Aid Tips',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Keep these core reminders handy before taking a quiz.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                for (final item in _tips) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: item.useRed
                                ? AppColors.softRed
                                : AppColors.softBlue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            item.icon,
                            color: item.useRed
                                ? AppColors.primaryRed
                                : AppColors.primaryBlue,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.tip,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  height: 1.45,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 12),
                // Emergency Safety Banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.softRed,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primaryRed.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.emergency_rounded,
                        color: AppColors.primaryRed,
                        size: 26,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Emergency Numbers',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.darkRed,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '• Ambulance / Emergency: 112 (Global) • 108 / 102 (India) • 911 (US/Canada)\n• Call immediately for severe bleeding, unconsciousness, chest pain, or trouble breathing.',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.45,
                                color: AppColors.darkRed,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Do's and Don'ts Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Safety Do\'s & Don\'ts',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '✓ DO check scene safety before approaching.\n✓ DO wear disposable gloves if available.\n✓ DO keep the person calm and warm.\n✗ DON\'T apply ice, butter, or oil to burns.\n✗ DON\'T move someone with a suspected neck/back injury.\n✗ DON\'T give food or water to an unconscious person.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.55,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // First Aid Kit Checklist Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.softBlue,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primaryBlue.withValues(alpha: 0.25),
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.medical_information_rounded,
                            color: AppColors.primaryBlue,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Basic First Aid Kit Checklist',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.darkBlue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        '• Sterile gauze pads & adhesive bandages\n• Antiseptic wipes & medical tape\n• Disposable gloves & scissors\n• Instant cold pack & elastic bandage\n• Emergency blanket & thermometer',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LeaderboardTab extends StatelessWidget {
  const _LeaderboardTab({
    required this.userName,
    required this.bestScorePercent,
    required this.quizzesCompleted,
  });

  final String userName;
  final int bestScorePercent;
  final int quizzesCompleted;

  @override
  Widget build(BuildContext context) {
    final entries = <({String name, int score, int quizzes, bool isUser})>[
      (name: 'Aarav Sharma', score: 95, quizzes: 12, isUser: false),
      (name: 'Maya Patel', score: 90, quizzes: 9, isUser: false),
      (name: 'Rohan Verma', score: 85, quizzes: 7, isUser: false),
      (name: 'Priya Nair', score: 80, quizzes: 6, isUser: false),
      (name: 'Karthik Reddy', score: 75, quizzes: 5, isUser: false),
      (
        name: userName,
        score: bestScorePercent,
        quizzes: quizzesCompleted,
        isUser: true,
      ),
    ]..sort((a, b) => b.score.compareTo(a.score));

    final userRank = entries.indexWhere((e) => e.isUser) + 1;

    return ListView(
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
                          Icons.emoji_events_rounded,
                          color: AppColors.primaryRed,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Top First Aid Learners',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Your rank: #$userRank • Best score: $bestScorePercent%',
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: 0.9),
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                for (var i = 0; i < entries.length; i++) ...[
                  Builder(
                    builder: (context) {
                      final entry = entries[i];
                      final rank = i + 1;
                      final isTopThree = rank <= 3;
                      final Color badgeColor;
                      final Color badgeBg;
                      final String? medalLabel;

                      if (rank == 1) {
                        badgeColor = const Color(0xFFD4AF37); // Gold
                        badgeBg = const Color(0xFFFFF8E1);
                        medalLabel = 'GOLD';
                      } else if (rank == 2) {
                        badgeColor = const Color(0xFF90A4AE); // Silver
                        badgeBg = const Color(0xFFECEFF1);
                        medalLabel = 'SILVER';
                      } else if (rank == 3) {
                        badgeColor = const Color(0xFFCD7F32); // Bronze
                        badgeBg = const Color(0xFFFBE9E7);
                        medalLabel = 'BRONZE';
                      } else {
                        badgeColor = AppColors.textSecondary;
                        badgeBg = AppColors.background;
                        medalLabel = null;
                      }

                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: entry.isUser
                              ? AppColors.softBlue
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: entry.isUser
                                ? AppColors.primaryBlue
                                : isTopThree
                                ? badgeColor.withValues(alpha: 0.65)
                                : AppColors.border,
                            width: entry.isUser || isTopThree ? 1.8 : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(12),
                                border: isTopThree
                                    ? Border.all(
                                        color: badgeColor.withValues(
                                          alpha: 0.6,
                                        ),
                                      )
                                    : null,
                              ),
                              child: isTopThree
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.workspace_premium_rounded,
                                          size: 20,
                                          color: badgeColor,
                                        ),
                                        Text(
                                          '#$rank',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: badgeColor,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Text(
                                      '#$rank',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: badgeColor,
                                      ),
                                    ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          entry.name,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ),
                                      if (medalLabel != null) ...[
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: badgeBg,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            border: Border.all(
                                              color: badgeColor.withValues(
                                                alpha: 0.7,
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            medalLabel,
                                            style: TextStyle(
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w800,
                                              color: badgeColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                      if (entry.isUser) ...[
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 7,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryRed,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: const Text(
                                            'YOU',
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${entry.quizzes} quizzes completed',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${entry.score}%',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: entry.score >= 70
                                    ? AppColors.primaryBlue
                                    : AppColors.primaryRed,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab({
    required this.userName,
    required this.bestScorePercent,
    required this.attempts,
    required this.onEditName,
    required this.onStartQuiz,
  });

  final String userName;
  final int bestScorePercent;
  final List<QuizAttempt> attempts;
  final VoidCallback onEditName;
  final VoidCallback onStartQuiz;

  @override
  Widget build(BuildContext context) {
    final totalQuizzes = attempts.length;
    final avgScore = totalQuizzes == 0
        ? 0
        : (attempts.fold<int>(0, (sum, a) => sum + a.percent) / totalQuizzes)
              .round();
    final totalAnswered = attempts.fold<int>(0, (sum, a) => sum + a.total);
    final categories = QuizData.categories;
    final categoryBest = <String, int>{};
    for (final attempt in attempts) {
      final current = categoryBest[attempt.title] ?? 0;
      if (attempt.percent > current) {
        categoryBest[attempt.title] = attempt.percent;
      }
    }
    final completedTopics = categories
        .where((c) => categoryBest.containsKey(c.title))
        .length;
    final overallProgress =
        categories.isEmpty ? 0.0 : completedTopics / categories.length;
    final initials = userName.trim().isNotEmpty
        ? userName.trim()[0].toUpperCase()
        : 'A';

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Profile Header Card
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
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: AppColors.white,
                        child: Text(
                          initials,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryRed,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              userName,
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'AidQuiz Member • $totalQuizzes quizzes completed',
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: 0.9),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: onEditName,
                        tooltip: 'Edit Name',
                        icon: const Icon(
                          Icons.edit_rounded,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Quiz Stats
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        value: '$totalQuizzes',
                        label: 'Quizzes',
                        accent: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        value: '$bestScorePercent%',
                        label: 'Best Score',
                        accent: AppColors.primaryRed,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        value: '$avgScore%',
                        label: 'Avg Score',
                        accent: AppColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.softBlue,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Questions Practiced',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkBlue,
                        ),
                      ),
                      Text(
                        '$totalAnswered',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Material(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              AchievementsScreen(attempts: attempts),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.military_tech_rounded,
                            color: AppColors.primaryRed,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'View Achievements & Badges',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.primaryBlue,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Learning Progress Tracking
                const Text(
                  'Learning Progress',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Topics Completed',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            '$completedTopics / ${categories.length} (${(overallProgress * 100).round()}%)',
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: overallProgress,
                          minHeight: 10,
                          backgroundColor: AppColors.softBlue,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.primaryRed,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final category in categories) ...[
                        Builder(
                          builder: (context) {
                            final best = categoryBest[category.title] ?? 0;
                            final started =
                                categoryBest.containsKey(category.title);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        category.title,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        started ? '$best%' : 'Not started',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: started
                                              ? (best >= 70
                                                    ? AppColors.primaryBlue
                                                    : AppColors.primaryRed)
                                              : AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: LinearProgressIndicator(
                                      value: best / 100,
                                      minHeight: 6,
                                      backgroundColor: AppColors.softBlue,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        best >= 70
                                            ? AppColors.primaryBlue
                                            : AppColors.primaryRed,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Recent Quiz Details',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                if (attempts.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.quiz_outlined,
                          size: 40,
                          color: AppColors.primaryBlue,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'No quizzes completed yet',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Finish a quiz to see your score history here.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: onStartQuiz,
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Start a Quiz'),
                        ),
                      ],
                    ),
                  )
                else
                  for (final attempt in attempts) ...[
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: attempt.percent >= 70
                                  ? AppColors.softBlue
                                  : AppColors.softRed,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${attempt.percent}%',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: attempt.percent >= 70
                                    ? AppColors.primaryBlue
                                    : AppColors.primaryRed,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  attempt.title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Score: ${attempt.score} / ${attempt.total}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            attempt.percent >= 70
                                ? Icons.check_circle_rounded
                                : Icons.replay_rounded,
                            color: attempt.percent >= 70
                                ? AppColors.primaryBlue
                                : AppColors.primaryRed,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _NavActionCard extends StatelessWidget {
  const _NavActionCard({
    required this.icon,
    required this.label,
    required this.useRedAccent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool useRedAccent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent =
        useRedAccent ? AppColors.primaryRed : AppColors.primaryBlue;
    final bg = useRedAccent ? AppColors.softRed : AppColors.softBlue;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accent, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizListTile extends StatelessWidget {
  const _QuizListTile({
    required this.category,
    required this.onTap,
  });

  final QuizCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent =
        category.useRedAccent ? AppColors.primaryRed : AppColors.primaryBlue;
    final bg = category.useRedAccent ? AppColors.softRed : AppColors.softBlue;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(category.icon, color: accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${category.subtitle} • ${category.questions.length} Qs',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.primaryBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.totalQuestions,
    required this.onStartQuickQuiz,
  });

  final int totalQuestions;
  final VoidCallback onStartQuickQuiz;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.darkBlue, AppColors.primaryBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.24),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.add_box_rounded,
                  color: AppColors.primaryRed,
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$totalQuestions Quick Questions',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Be Ready to\nSave a Life',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 28,
              height: 1.15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Practice essential first aid skills with fast, bite-sized quizzes.',
            style: TextStyle(
              color: AppColors.white.withValues(alpha: 0.9),
              fontSize: 14.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onStartQuickQuiz,
              icon: const Icon(Icons.play_arrow_rounded, size: 22),
              label: const Text('Start Quick Quiz'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({
    required this.categoriesCount,
    required this.questionsCount,
    required this.bestScorePercent,
  });

  final int categoriesCount;
  final int questionsCount;
  final int bestScorePercent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            value: '$categoriesCount',
            label: 'Topics',
            accent: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            value: '$questionsCount',
            label: 'Questions',
            accent: AppColors.primaryRed,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            value: '$bestScorePercent%',
            label: 'Best Score',
            accent: AppColors.primaryBlue,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.accent,
  });

  final String value;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: accent,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.onTap,
  });

  final QuizCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent =
        category.useRedAccent ? AppColors.primaryRed : AppColors.primaryBlue;
    final softBg =
        category.useRedAccent ? AppColors.softRed : AppColors.softBlue;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: softBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(category.icon, color: accent, size: 24),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: softBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${category.questions.length} Qs',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    category.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
