import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/state/quiz_controller.dart';
import 'package:quiz_master/widgets/app_widgets.dart';
import 'package:quiz_master/widgets/gradient_scaffold.dart';
import 'package:quiz_master/widgets/quiz/answer_option_tile.dart';
import 'package:quiz_master/widgets/quiz/quiz_bottom_actions.dart';

class QuizScreen extends ConsumerWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizState = ref.watch(quizControllerProvider);
    final notifier = ref.read(quizControllerProvider.notifier);
    final question = quizState.currentQuestion;

    if (question == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final selectedAnswer = quizState.answersByQuestionId[question.id];
    final answers = question.answers;
    final isBookmarked = notifier.isCurrentQuestionBookmarked();

    return Scaffold(
      body: GradientScaffold(
        child: AppPageContainer(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScreenTitle(
                  title:
                      'Question ${quizState.currentIndex + 1}/${quizState.questions.length}',
                  subtitle:
                      '${question.category} • ${question.difficulty.label}',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton.filledTonal(
                        tooltip: isBookmarked
                            ? 'Remove bookmark'
                            : 'Bookmark question',
                        onPressed: notifier.toggleCurrentQuestionBookmark,
                        icon: Icon(
                          isBookmarked
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                        ),
                      ),
                      const SizedBox(width: 8),
                      StatPill(
                        label: 'Streak',
                        value: '${quizState.currentStreak}',
                        icon: Icons.local_fire_department_outlined,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: LinearProgressIndicator(
                    value: quizState.progress,
                    minHeight: 10,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${(quizState.progress * 100).round()}% complete',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  transitionBuilder: (child, animation) {
                    final offset = Tween<Offset>(
                      begin: const Offset(0.06, 0),
                      end: Offset.zero,
                    ).animate(animation);
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(position: offset, child: child),
                    );
                  },
                  child: AppSectionCard(
                    key: ValueKey(question.id),
                    title: 'Question',
                    child: Text(
                      question.question,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(height: 1.35),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    child: ListView.separated(
                      key: ValueKey('answers_${question.id}'),
                      itemCount: answers.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final answer = answers[index];
                        return AnswerOptionTile(
                          answer: answer,
                          isSelected: selectedAnswer == answer,
                          onTap: () => notifier.answerCurrentQuestion(answer),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                QuizBottomActions(
                  canGoBack: quizState.currentIndex != 0,
                  canGoNext: selectedAnswer != null,
                  isLastQuestion:
                      quizState.currentIndex == quizState.questions.length - 1,
                  onBack: notifier.previousQuestion,
                  onSkip: notifier.skipQuestion,
                  onNext: notifier.nextQuestion,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
