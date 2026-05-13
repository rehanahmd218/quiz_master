import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/state/quiz_controller.dart';
import 'package:quiz_master/widgets/app_widgets.dart';
import 'package:quiz_master/widgets/gradient_scaffold.dart';

enum _ReviewFilter { all, correct, incorrect, unanswered }

class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key});

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  _ReviewFilter _filter = _ReviewFilter.all;

  String _filterLabel(_ReviewFilter filter) {
    switch (filter) {
      case _ReviewFilter.all:
        return 'All';
      case _ReviewFilter.correct:
        return 'Correct';
      case _ReviewFilter.incorrect:
        return 'Incorrect';
      case _ReviewFilter.unanswered:
        return 'Unanswered';
    }
  }

  bool _shouldIncludeQuestion({
    required String? selectedAnswer,
    required String correctAnswer,
  }) {
    switch (_filter) {
      case _ReviewFilter.all:
        return true;
      case _ReviewFilter.correct:
        return selectedAnswer != null && selectedAnswer == correctAnswer;
      case _ReviewFilter.incorrect:
        return selectedAnswer != null && selectedAnswer != correctAnswer;
      case _ReviewFilter.unanswered:
        return selectedAnswer == null;
    }
  }

  Future<void> _openFilterSheet(BuildContext context) async {
    final selectedFilter = await showModalBottomSheet<_ReviewFilter>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Filter review', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _ReviewFilter.values
                    .map(
                      (filter) => ChoiceChip(
                        label: Text(_filterLabel(filter)),
                        selected: _filter == filter,
                        onSelected: (_) => Navigator.of(context).pop(filter),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        );
      },
    );

    if (selectedFilter != null && selectedFilter != _filter) {
      setState(() {
        _filter = selectedFilter;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(quizControllerProvider);
    final notifier = ref.read(quizControllerProvider.notifier);
    final filteredEntries = state.questions.asMap().entries.where((entry) {
      final question = entry.value;
      final selected = state.answersByQuestionId[question.id];
      return _shouldIncludeQuestion(
        selectedAnswer: selected,
        correctAnswer: question.correctAnswer,
      );
    }).toList();

    return Scaffold(
      body: GradientScaffold(
        child: AppPageContainer(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: notifier.backToResults,
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const Expanded(
                      child: ScreenTitle(
                        title: 'Answer Review',
                        subtitle: 'Understand mistakes and strengthen recall.',
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => _openFilterSheet(context),
                      tooltip: 'Filter questions',
                      icon: const Icon(Icons.tune_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Chip(label: Text('Showing: ${_filterLabel(_filter)}')),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: filteredEntries.isEmpty
                      ? Center(
                          child: Text(
                            'No questions found for this filter.',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        )
                      : ListView.separated(
                    itemCount: filteredEntries.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final entry = filteredEntries[index];
                      final question = entry.value;
                      final originalIndex = entry.key;
                      final selected = state.answersByQuestionId[question.id];
                      final isCorrect = selected == question.correctAnswer;

                      return AppSectionCard(
                        title: 'Q${originalIndex + 1}',
                        trailing: Icon(
                          isCorrect
                              ? Icons.check_circle_rounded
                              : Icons.cancel_rounded,
                          color: isCorrect
                              ? Colors.green.shade400
                              : Colors.red.shade400,
                          size: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              question.question,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Your answer: ${selected ?? 'Not answered'}',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: isCorrect
                                        ? Colors.green.shade400
                                        : Colors.red.shade400,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Correct answer: ${question.correctAnswer}',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              question.explanation,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
