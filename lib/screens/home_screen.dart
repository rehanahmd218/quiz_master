import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/models/theme_preset.dart';
import 'package:quiz_master/state/quiz_controller.dart';
import 'package:quiz_master/state/theme_mode_notifier.dart';
import 'package:quiz_master/state/theme_preset_notifier.dart';
import 'package:quiz_master/widgets/app_widgets.dart';
import 'package:quiz_master/widgets/gradient_scaffold.dart';

enum _StartMode { standard, daily }

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  _StartMode _startMode = _StartMode.standard;

  Future<void> _openAdvancedSettingsSheet(BuildContext context) async {
    final quizNotifier = ref.read(quizControllerProvider.notifier);
    final quizState = ref.read(quizControllerProvider);
    final categories = quizNotifier.categories;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick settings',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Category',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: categories
                        .map(
                          (item) => ChoiceChip(
                            label: Text(item),
                            selected: quizState.settings.category == item,
                            onSelected: (_) => quizNotifier.updateCategory(item),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Difficulty',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: quizNotifier.difficulties
                        .map(
                          (difficulty) => ChoiceChip(
                            label: Text(difficulty.label),
                            selected:
                                quizState.settings.difficulty == difficulty,
                            onSelected: (_) =>
                                quizNotifier.updateDifficulty(difficulty),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Shuffle question order'),
                    subtitle: const Text('Enable for more varied practice.'),
                    value: quizState.settings.shuffleQuestions,
                    onChanged: quizNotifier.toggleQuestionShuffle,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final quizState = ref.watch(quizControllerProvider);
    final quizNotifier = ref.read(quizControllerProvider.notifier);
    final selectedPreset = ref.watch(themePresetProvider);

    final categories = quizNotifier.categories;
    final category = quizState.settings.category;
    final availableQuestions = quizNotifier.availableQuestionCountFor(category);
    final effectiveLimit = quizState.settings.questionLimit > availableQuestions
        ? availableQuestions
        : quizState.settings.questionLimit;
    final bestScoreProgress = (quizState.bestScore / 100).clamp(0.0, 1.0);

    return Scaffold(
      body: GradientScaffold(
        child: AppPageContainer(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              ScreenTitle(
                title: 'QuizMaster Pro',
                subtitle:
                    'Sharpen your fundamentals with curated quiz sessions.',
                trailing: IconButton.filledTonal(
                  tooltip: 'Toggle theme',
                  onPressed: () =>
                      ref.read(themeModeProvider.notifier).toggleTheme(),
                  icon: const Icon(Icons.brightness_6_rounded),
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  StatPill(
                    label: 'Best Score',
                    value: '${quizState.bestScore}',
                    icon: Icons.workspace_premium_outlined,
                  ),
                  StatPill(
                    label: 'Best Streak',
                    value: '${quizState.bestStreak}',
                    icon: Icons.local_fire_department_outlined,
                  ),
                  StatPill(
                    label: 'Question Pool',
                    value: '$availableQuestions',
                    icon: Icons.pool_outlined,
                  ),
                  StatPill(
                    label: 'Bookmarked',
                    value: '${quizState.bookmarkedCount}',
                    icon: Icons.bookmark_outline_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              AppSectionCard(
                title: 'Progress Overview',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'You are building consistency. Keep your streak alive today.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: LinearProgressIndicator(
                        minHeight: 10,
                        value: bestScoreProgress,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Best score progress: ${quizState.bestScore}%',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppSectionCard(
                title: 'Session Setup',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose Category',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: categories
                          .map(
                            (item) => ChoiceChip(
                              label: Text(item),
                              selected: category == item,
                              onSelected: (_) =>
                                  quizNotifier.updateCategory(item),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Difficulty',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: quizNotifier.difficulties
                          .map(
                            (difficulty) => ChoiceChip(
                              label: Text(difficulty.label),
                              selected:
                                  quizState.settings.difficulty == difficulty,
                              onSelected: (_) =>
                                  quizNotifier.updateDifficulty(difficulty),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppSectionCard(
                title: 'Session Mode',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SegmentedButton<_StartMode>(
                      segments: const [
                        ButtonSegment<_StartMode>(
                          value: _StartMode.standard,
                          icon: Icon(Icons.play_circle_outline_rounded),
                          label: Text('Standard'),
                        ),
                        ButtonSegment<_StartMode>(
                          value: _StartMode.daily,
                          icon: Icon(Icons.auto_awesome_rounded),
                          label: Text('Daily'),
                        ),
                      ],
                      selected: {_startMode},
                      onSelectionChanged: (selection) {
                        if (selection.isEmpty) return;
                        setState(() {
                          _startMode = selection.first;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ActionChip(
                          avatar: const Icon(Icons.tune_rounded, size: 18),
                          label: const Text('Quick settings'),
                          onPressed: () => _openAdvancedSettingsSheet(context),
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.shuffle_rounded, size: 18),
                          label: const Text('Shuffle now'),
                          onPressed: () => quizNotifier.toggleQuestionShuffle(
                            !quizState.settings.shuffleQuestions,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppSectionCard(
                title: 'Look & Feel',
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: ThemePreset.values
                      .map(
                        (preset) => ChoiceChip(
                          label: Text(preset.label),
                          selected: selectedPreset == preset,
                          onSelected: (_) => ref
                              .read(themePresetProvider.notifier)
                              .setPreset(preset),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 14),
              AppSectionCard(
                title: 'Quiz Settings',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Shuffle question order'),
                      subtitle: const Text(
                        'Get a fresh sequence every time you play.',
                      ),
                      value: quizState.settings.shuffleQuestions,
                      onChanged: quizNotifier.toggleQuestionShuffle,
                    ),
                    Text(
                      'Question count: $effectiveLimit of $availableQuestions',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Slider(
                      value: effectiveLimit.toDouble(),
                      min: 1,
                      max: availableQuestions.toDouble(),
                      divisions: availableQuestions > 1
                          ? availableQuestions - 1
                          : null,
                      label: effectiveLimit.toString(),
                      onChanged: (value) =>
                          quizNotifier.updateQuestionLimit(value.round()),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _startMode == _StartMode.standard
                    ? quizNotifier.startQuiz
                    : quizNotifier.startDailyChallenge,
                icon: Icon(
                  _startMode == _StartMode.standard
                      ? Icons.play_circle_fill_rounded
                      : Icons.auto_awesome_rounded,
                ),
                label: Text(
                  _startMode == _StartMode.standard
                      ? 'Start Standard Session'
                      : 'Start Daily Challenge',
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: quizNotifier.startDailyChallenge,
                icon: const Icon(Icons.auto_awesome_rounded),
                label: const Text('Daily Challenge (5 Questions)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
