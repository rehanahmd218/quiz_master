import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/screens/home_screen.dart';
import 'package:quiz_master/screens/quiz_screen.dart';
import 'package:quiz_master/screens/results_screen.dart';
import 'package:quiz_master/screens/review_screen.dart';
import 'package:quiz_master/state/quiz_controller.dart';

class QuizRouterScreen extends ConsumerWidget {
  const QuizRouterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stage = ref.watch(quizControllerProvider).stage;
    final child = switch (stage) {
      QuizStage.home => const HomeScreen(),

      QuizStage.inProgress => const QuizScreen(),
      QuizStage.results => const ResultsScreen(),
      QuizStage.review => const ReviewScreen(),
    };

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (widget, animation) {
        final slide = Tween<Offset>(
          begin: const Offset(0.08, 0),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: widget),
        );
      },
      child: KeyedSubtree(key: ValueKey(stage), child: child),
    );
  }
}
