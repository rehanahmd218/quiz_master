import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/state/quiz_controller.dart';
import 'package:quiz_master/widgets/app_widgets.dart';
import 'package:quiz_master/widgets/gradient_scaffold.dart';

class ResultsScreen extends ConsumerStatefulWidget {
  const ResultsScreen({super.key});

  @override
  ConsumerState<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends ConsumerState<ResultsScreen> {
  late final ConfettiController _confettiController;
  bool _playedOnce = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(milliseconds: 1400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_playedOnce) return;
    final state = ref.read(quizControllerProvider);
    final total = state.questions.length;
    final correct = state.correctAnswers;
    final percentage = total == 0 ? 0 : ((correct / total) * 100).round();
    if (percentage >= 80) {
      _confettiController.play();
    }
    _playedOnce = true;
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(quizControllerProvider);
    final notifier = ref.read(quizControllerProvider.notifier);
    final total = state.questions.length;
    final correct = state.correctAnswers;
    final percentage = total == 0 ? 0 : ((correct / total) * 100).round();

    String label;
    if (percentage >= 80) {
      label = 'Excellent';
    } else if (percentage >= 60) {
      label = 'Good Progress';
    } else {
      label = 'Keep Practicing';
    }

    return Scaffold(
      body: GradientScaffold(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              children: [
                AppPageContainer(
                  child: Column(
                    children: [
                      ScreenTitle(
                        title: 'Your Result',
                        subtitle:
                            'Review this attempt and lock in your weak areas.',
                      ),
                      const SizedBox(height: 16),
                      AppSectionCard(
                        title: 'Score',
                        child: Column(
                          children: [
                            Text(
                              '$percentage%',
                              style: Theme.of(context).textTheme.displaySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                            ),
                            Text(
                              '$correct out of $total correct',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 10),
                            Chip(
                              label: Text(label),
                              avatar: const Icon(
                                Icons.emoji_events_outlined,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      AppSectionCard(
                        title: 'Performance Insights',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Category: ${state.settings.category}'),
                            const SizedBox(height: 4),
                            Text(
                              'Difficulty: ${state.settings.difficulty.label}',
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Accuracy: ${state.accuracy.toStringAsFixed(1)}%',
                            ),
                            const SizedBox(height: 4),
                            Text('Questions attempted: ${state.answeredCount}'),
                            const SizedBox(height: 4),
                            Text('Skipped: ${state.skippedCount}'),
                            const SizedBox(height: 4),
                            Text('Bookmarked: ${state.bookmarkedCount}'),
                            const SizedBox(height: 4),
                            Text('Best streak: ${state.bestStreak}'),
                            const SizedBox(height: 4),
                            Text('Best session score: ${state.bestScore}'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: notifier.openReview,
                        icon: const Icon(Icons.fact_check_outlined),
                        label: const Text('Review Answers'),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: notifier.incorrectCount == 0
                                  ? null
                                  : notifier.retryIncorrectQuestions,
                              child: const Text('Retry Incorrect'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton(
                              onPressed: notifier.goHome,
                              child: const Text('Back Home'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: notifier.restartQuiz,
                        child: const Text('Play Again (Same Settings)'),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: state.bookmarkedCount == 0
                            ? null
                            : notifier.practiceBookmarkedQuestions,
                        icon: const Icon(Icons.bookmark_rounded),
                        label: const Text('Practice Bookmarked Questions'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.topCenter,
              child: IgnorePointer(
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                  numberOfParticles: 22,
                  emissionFrequency: 0.05,
                  gravity: 0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
