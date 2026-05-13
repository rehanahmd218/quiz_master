import 'package:flutter/material.dart';

class QuizBottomActions extends StatelessWidget {
  const QuizBottomActions({
    super.key,
    required this.canGoBack,
    required this.canGoNext,
    required this.isLastQuestion,
    required this.onBack,
    required this.onSkip,
    required this.onNext,
  });

  final bool canGoBack;
  final bool canGoNext;
  final bool isLastQuestion;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: canGoBack ? onBack : null,
          icon: const Icon(Icons.arrow_back_rounded),
          label: const Text('Back'),
        ),
        OutlinedButton(onPressed: onSkip, child: const Text('Skip')),
        FilledButton.icon(
          onPressed: canGoNext ? onNext : null,
          icon: const Icon(Icons.arrow_forward_rounded),
          label: Text(isLastQuestion ? 'Finish Quiz' : 'Next'),
        ),
      ],
    );
  }
}
