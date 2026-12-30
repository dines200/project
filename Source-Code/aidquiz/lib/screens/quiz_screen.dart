import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../theme/app_colors.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.title,
    required this.questions,
  });

  final String title;
  final List<QuizQuestion> questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const int _secondsPerQuestion = 15;

  int _currentIndex = 0;
  late final List<int?> _selectedAnswers =
      List<int?>.filled(widget.questions.length, null);
  late int _remainingSeconds = widget.questions.length * _secondsPerQuestion;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() => _remainingSeconds = 0);
        _finishQuiz();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  QuizQuestion get _question => widget.questions[_currentIndex];
  int? get _selectedOption => _selectedAnswers[_currentIndex];
  bool get _answered => _selectedOption != null;

  int get _score {
    var total = 0;
    for (var i = 0; i < widget.questions.length; i++) {
      if (_selectedAnswers[i] == widget.questions[i].correctIndex) {
        total++;
      }
    }
    return total;
  }

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswers[_currentIndex] = index;
    });
  }

  void _previousQuestion() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  Future<void> _finishQuiz() async {
    _timer?.cancel();
    if (!mounted) return;
    final result = await Navigator.of(context).push<QuizAttempt>(
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          title: widget.title,
          score: _score,
          total: widget.questions.length,
          questions: widget.questions,
          selectedAnswers: _selectedAnswers,
        ),
      ),
    );
    if (mounted) {
      Navigator.of(context).pop(result);
    }
  }

  void _nextQuestion() {
    if (_currentIndex < widget.questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      _finishQuiz();
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_currentIndex + 1) / widget.questions.length;
    final isLast = _currentIndex == widget.questions.length - 1;
    final optionLabels = const ['A', 'B', 'C', 'D'];

    final isLowTime = _remainingSeconds <= 10;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isLowTime ? AppColors.primaryRed : AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.timer_rounded,
                    size: 16,
                    color: isLowTime ? AppColors.white : AppColors.primaryBlue,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formattedTime,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color:
                          isLowTime ? AppColors.white : AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_currentIndex + 1} of ${widget.questions.length}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.softRed,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Score: $_score',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryRed,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.softBlue,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primaryRed,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.softBlue,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    _question.category.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primaryBlue,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  _question.question,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    height: 1.35,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          for (var i = 0; i < _question.options.length; i++) ...[
                            _OptionTile(
                              label: optionLabels[i],
                              text: _question.options[i],
                              isSelected: _selectedOption == i,
                              isCorrect: i == _question.correctIndex,
                              showResult: _answered,
                              onTap: () => _selectOption(i),
                            ),
                            const SizedBox(height: 12),
                          ],
                          if (_answered) ...[
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: _selectedOption == _question.correctIndex
                                    ? AppColors.softBlue
                                    : AppColors.softRed,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color:
                                      _selectedOption == _question.correctIndex
                                      ? AppColors.primaryBlue.withValues(
                                          alpha: 0.35,
                                        )
                                      : AppColors.primaryRed.withValues(
                                          alpha: 0.35,
                                        ),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    _selectedOption == _question.correctIndex
                                        ? Icons.check_circle_rounded
                                        : Icons.error_rounded,
                                    color:
                                        _selectedOption ==
                                            _question.correctIndex
                                        ? AppColors.primaryBlue
                                        : AppColors.primaryRed,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      _question.explanation,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        height: 1.4,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _currentIndex > 0
                              ? _previousQuestion
                              : null,
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Prev'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _answered ? _nextQuestion : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryRed,
                            disabledBackgroundColor: AppColors.border,
                            disabledForegroundColor: AppColors.textSecondary,
                          ),
                          icon: Icon(
                            isLast
                                ? Icons.check_circle_outline_rounded
                                : Icons.arrow_forward_rounded,
                          ),
                          label: Text(
                            isLast ? 'See Results' : 'Next Question',
                          ),
                        ),
                      ),
                    ],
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

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.showResult,
    required this.onTap,
  });

  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool showResult;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color background = AppColors.white;
    Color borderColor = AppColors.border;
    Color badgeBg = AppColors.softBlue;
    Color badgeText = AppColors.primaryBlue;
    IconData? trailingIcon;
    Color? trailingColor;

    if (showResult) {
      if (isCorrect) {
        background = AppColors.softBlue;
        borderColor = AppColors.primaryBlue;
        badgeBg = AppColors.primaryBlue;
        badgeText = AppColors.white;
        trailingIcon = Icons.check_circle_rounded;
        trailingColor = AppColors.primaryBlue;
      } else if (isSelected) {
        background = AppColors.softRed;
        borderColor = AppColors.primaryRed;
        badgeBg = AppColors.primaryRed;
        badgeText = AppColors.white;
        trailingIcon = Icons.cancel_rounded;
        trailingColor = AppColors.primaryRed;
      }
    }

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: showResult ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: borderColor,
              width: showResult && (isCorrect || isSelected) ? 1.8 : 1.0,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: badgeText,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (trailingIcon != null)
                Icon(trailingIcon, color: trailingColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
