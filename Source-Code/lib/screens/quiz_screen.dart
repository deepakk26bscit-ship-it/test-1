import 'package:flutter/material.dart';

import '../data/measurement_systems.dart';
import '../data/quiz_questions.dart';
import '../state/learning_progress_store.dart';
import '../widgets/responsive_layout.dart';
import 'measurement_detail_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const int _sessionLength = 5;

  late List<QuizQuestion> _questions;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _completed = false;
  final List<int> _chosenAnswers = [];

  @override
  void initState() {
    super.initState();
    _questions = kQuizQuestions.take(_sessionLength).toList();
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = _questions[_currentIndex];
    setState(() {
      _selectedOption = index;
      _chosenAnswers.add(index);
      if (index == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= _questions.length) {
      LearningProgressScope.of(context).recordQuizResult(
        score: _score,
        total: _questions.length,
      );
      setState(() => _completed = true);
    } else {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    }
  }

  void _retakeQuiz() {
    final rotated = List<QuizQuestion>.from(kQuizQuestions)..shuffle();
    setState(() {
      _questions = rotated.take(_sessionLength).toList();
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _completed = false;
      _chosenAnswers.clear();
    });
  }

  void _openRelatedUnit(QuizQuestion question) {
    for (final system in kMeasurementSystems) {
      for (final unit in system.units) {
        if (unit.name == question.unitName) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => MeasurementDetailScreen(
                system: system,
                unit: unit,
              ),
            ),
          );
          return;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discovery Quiz'),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: ResponsiveContentFrame(
          maxWidth: 720,
          child: _completed ? _buildSummary(context) : _buildQuestion(context),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final theme = Theme.of(context);
    final question = _questions[_currentIndex];
    final answered = _selectedOption != null;
    final isCorrect = answered && _selectedOption == question.correctIndex;
    final progress = (_currentIndex + (answered ? 1 : 0)) / _questions.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${question.region} • ${question.unitName}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              question.prompt,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.32,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...question.options.asMap().entries.map((entry) {
          final idx = entry.key;
          final label = entry.value;
          final isSelected = _selectedOption == idx;
          final isRightOption = idx == question.correctIndex;

          Color borderColor = theme.colorScheme.outlineVariant;
          Color fillColor = theme.cardTheme.color ?? theme.colorScheme.surface;
          IconData? trailingIcon;
          Color? trailingColor;

          if (answered) {
            if (isRightOption) {
              borderColor = theme.colorScheme.secondary;
              fillColor = theme.colorScheme.secondary.withValues(alpha: 0.12);
              trailingIcon = Icons.check_circle_rounded;
              trailingColor = theme.colorScheme.secondary;
            } else if (isSelected) {
              borderColor = theme.colorScheme.error;
              fillColor = theme.colorScheme.error.withValues(alpha: 0.10);
              trailingIcon = Icons.cancel_rounded;
              trailingColor = theme.colorScheme.error;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: fillColor,
              borderRadius: BorderRadius.circular(18),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _selectOption(idx),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: borderColor,
                      width: answered && (isRightOption || isSelected)
                          ? 1.8
                          : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          String.fromCharCode(65 + idx),
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          label,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: isSelected || (answered && isRightOption)
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (trailingIcon != null) ...[
                        const SizedBox(width: 8),
                        Icon(trailingIcon, color: trailingColor, size: 22),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: answered
              ? Column(
                  key: ValueKey('feedback-$_currentIndex'),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 6),
                    Card(
                      color: (isCorrect
                              ? theme.colorScheme.secondary
                              : theme.colorScheme.tertiary)
                          .withValues(alpha: 0.12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: (isCorrect
                                  ? theme.colorScheme.secondary
                                  : theme.colorScheme.tertiary)
                              .withValues(alpha: 0.4),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  isCorrect
                                      ? Icons.celebration_outlined
                                      : Icons.lightbulb_outline_rounded,
                                  size: 18,
                                  color: isCorrect
                                      ? theme.colorScheme.secondary
                                      : theme.colorScheme.tertiary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isCorrect
                                      ? 'Correct — well done!'
                                      : 'Not quite — good to know',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: isCorrect
                                        ? theme.colorScheme.secondary
                                        : theme.colorScheme.tertiary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            if (!isCorrect) ...[
                              const SizedBox(height: 6),
                              Text(
                                'Correct answer: ${question.options[question.correctIndex]}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                            const SizedBox(height: 6),
                            Text(
                              question.explanation,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.48,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextButton.icon(
                              onPressed: () => _openRelatedUnit(question),
                              icon: const Icon(
                                Icons.menu_book_outlined,
                                size: 16,
                              ),
                              label: Text('Read about ${question.unitName}'),
                              style: TextButton.styleFrom(
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _nextQuestion,
                      icon: Icon(
                        _currentIndex + 1 >= _questions.length
                            ? Icons.flag_outlined
                            : Icons.arrow_forward_rounded,
                      ),
                      label: Text(
                        _currentIndex + 1 >= _questions.length
                            ? 'See Results'
                            : 'Next Question',
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    final theme = Theme.of(context);
    final percent = (_score / _questions.length * 100).round();
    final headline = percent == 100
        ? 'Perfect score!'
        : percent >= 60
            ? 'Great exploring!'
            : 'Keep discovering!';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.workspace_premium_outlined,
                    size: 36,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 14),
                Text(headline, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 6),
                Text(
                  'You answered $_score out of ${_questions.length} correctly ($percent%).',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: _retakeQuiz,
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Retake Quiz'),
                    ),
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Done'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Review Answers',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        ..._questions.asMap().entries.map((entry) {
          final idx = entry.key;
          final question = entry.value;
          final gotRight = _chosenAnswers[idx] == question.correctIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      gotRight
                          ? Icons.check_circle_rounded
                          : Icons.info_outline_rounded,
                      color: gotRight
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.tertiary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            question.prompt,
                            style: theme.textTheme.titleSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            question.options[question.correctIndex],
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.secondary,
                              fontWeight: FontWeight.w700,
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
        }),
      ],
    );
  }
}
