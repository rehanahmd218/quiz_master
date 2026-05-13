import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/data/question_bank.dart';
import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/models/quiz_question.dart';
import 'package:quiz_master/models/quiz_settings.dart';

enum QuizStage { home, inProgress, results, review }

class QuizState {
  const QuizState({
    required this.stage,
    required this.settings,
    required this.questions,
    required this.currentIndex,
    required this.answersByQuestionId,
    required this.bestScore,
    required this.bestStreak,
    required this.currentStreak,
    required this.bookmarkedQuestionIds,
    required this.lastCompletedQuestions,
    required this.lastCompletedAnswers,
  });

  final QuizStage stage;
  final QuizSettings settings;
  final List<QuizQuestion> questions;
  final int currentIndex;
  final Map<String, String> answersByQuestionId;
  final int bestScore;
  final int bestStreak;
  final int currentStreak;
  final Set<String> bookmarkedQuestionIds;
  final List<QuizQuestion> lastCompletedQuestions;
  final Map<String, String> lastCompletedAnswers;

  QuizQuestion? get currentQuestion =>
      questions.isEmpty ? null : questions[currentIndex];

  int get correctAnswers => questions
      .where((q) => answersByQuestionId[q.id] == q.correctAnswer)
      .length;

  int get answeredCount => answersByQuestionId.length;
  int get skippedCount => questions.length - answeredCount;
  int get bookmarkedCount => bookmarkedQuestionIds.length;
  double get accuracy =>
      questions.isEmpty ? 0 : (correctAnswers / questions.length) * 100;

  double get progress =>
      questions.isEmpty ? 0 : (currentIndex + 1) / questions.length;

  QuizState copyWith({
    QuizStage? stage,
    QuizSettings? settings,
    List<QuizQuestion>? questions,
    int? currentIndex,
    Map<String, String>? answersByQuestionId,
    int? bestScore,
    int? bestStreak,
    int? currentStreak,
    Set<String>? bookmarkedQuestionIds,
    List<QuizQuestion>? lastCompletedQuestions,
    Map<String, String>? lastCompletedAnswers,
  }) {
    return QuizState(
      stage: stage ?? this.stage,
      settings: settings ?? this.settings,
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      answersByQuestionId: answersByQuestionId ?? this.answersByQuestionId,
      bestScore: bestScore ?? this.bestScore,
      bestStreak: bestStreak ?? this.bestStreak,
      currentStreak: currentStreak ?? this.currentStreak,
      bookmarkedQuestionIds:
          bookmarkedQuestionIds ?? this.bookmarkedQuestionIds,
      lastCompletedQuestions:
          lastCompletedQuestions ?? this.lastCompletedQuestions,
      lastCompletedAnswers: lastCompletedAnswers ?? this.lastCompletedAnswers,
    );
  }
}

class QuizController extends Notifier<QuizState> {
  @override
  QuizState build() {
    return const QuizState(
      stage: QuizStage.home,
      settings: QuizSettings(),
      questions: [],
      currentIndex: 0,
      answersByQuestionId: {},
      bestScore: 0,
      bestStreak: 0,
      currentStreak: 0,
      bookmarkedQuestionIds: {},
      lastCompletedQuestions: [],
      lastCompletedAnswers: {},
    );
  }

  List<String> get categories {
    final all = questionBank.map((q) => q.category).toSet().toList()..sort();
    return ['All', ...all];
  }

  int availableQuestionCountFor(String category) {
    Iterable<QuizQuestion> pool = category == 'All'
        ? questionBank
        : questionBank.where((q) => q.category == category);
    if (state.settings.difficulty != QuizDifficulty.all) {
      pool = pool.where((q) => q.difficulty == state.settings.difficulty);
    }
    return pool.isEmpty ? questionBank.length : pool.length;
  }

  List<QuizDifficulty> get difficulties => QuizDifficulty.values;

  void updateCategory(String category) {
    state = state.copyWith(
      settings: state.settings.copyWith(category: category),
    );
  }

  void toggleQuestionShuffle(bool enabled) {
    state = state.copyWith(
      settings: state.settings.copyWith(shuffleQuestions: enabled),
    );
  }

  void updateDifficulty(QuizDifficulty difficulty) {
    state = state.copyWith(
      settings: state.settings.copyWith(difficulty: difficulty),
    );
  }

  void updateQuestionLimit(int limit) {
    state = state.copyWith(
      settings: state.settings.copyWith(questionLimit: limit),
    );
  }

  void startDailyChallenge() {
    state = state.copyWith(
      settings: state.settings.copyWith(
        category: 'All',
        difficulty: QuizDifficulty.intermediate,
        questionLimit: 5,
        shuffleQuestions: true,
      ),
    );
    startQuiz();
  }

  void startQuiz() {
    var pool = state.settings.category == 'All'
        ? List<QuizQuestion>.from(questionBank)
        : questionBank
              .where((q) => q.category == state.settings.category)
              .toList();

    if (state.settings.difficulty != QuizDifficulty.all) {
      pool = pool
          .where((q) => q.difficulty == state.settings.difficulty)
          .toList();
    }

    if (pool.isEmpty) {
      pool = List<QuizQuestion>.from(questionBank);
    }

    if (state.settings.shuffleQuestions) {
      pool.shuffle();
    }

    final count = state.settings.questionLimit.clamp(1, pool.length);
    final selected = pool.take(count).toList();

    state = state.copyWith(
      stage: QuizStage.inProgress,
      questions: selected,
      currentIndex: 0,
      answersByQuestionId: {},
      currentStreak: 0,
    );
  }

  void answerCurrentQuestion(String answer) {
    final question = state.currentQuestion;
    if (question == null) return;

    final updatedAnswers = Map<String, String>.from(state.answersByQuestionId)
      ..[question.id] = answer;

    final isCorrect = answer == question.correctAnswer;
    final nextStreak = isCorrect ? state.currentStreak + 1 : 0;
    final bestStreak = nextStreak > state.bestStreak
        ? nextStreak
        : state.bestStreak;
    state = state.copyWith(
      answersByQuestionId: updatedAnswers,
      currentStreak: nextStreak,
      bestStreak: bestStreak,
    );
  }

  void nextQuestion() {
    if (state.currentIndex < state.questions.length - 1) {
      state = state.copyWith(currentIndex: state.currentIndex + 1);
      return;
    }
    _finishQuiz();
  }

  void previousQuestion() {
    if (state.currentIndex == 0) return;
    state = state.copyWith(currentIndex: state.currentIndex - 1);
  }

  void skipQuestion() => nextQuestion();

  bool isCurrentQuestionBookmarked() {
    final question = state.currentQuestion;
    if (question == null) return false;
    return state.bookmarkedQuestionIds.contains(question.id);
  }

  void toggleCurrentQuestionBookmark() {
    final question = state.currentQuestion;
    if (question == null) return;
    final updated = Set<String>.from(state.bookmarkedQuestionIds);
    if (!updated.add(question.id)) {
      updated.remove(question.id);
    }
    state = state.copyWith(bookmarkedQuestionIds: updated);
  }

  int get incorrectCount {
    if (state.lastCompletedQuestions.isEmpty) return 0;
    return state.lastCompletedQuestions.where((q) {
      final selected = state.lastCompletedAnswers[q.id];
      return selected != q.correctAnswer;
    }).length;
  }

  void retryIncorrectQuestions() {
    if (state.lastCompletedQuestions.isEmpty) return;

    final incorrect = state.lastCompletedQuestions.where((q) {
      final selected = state.lastCompletedAnswers[q.id];
      return selected != q.correctAnswer;
    }).toList();

    if (incorrect.isEmpty) return;

    state = state.copyWith(
      stage: QuizStage.inProgress,
      questions: incorrect,
      currentIndex: 0,
      answersByQuestionId: {},
      currentStreak: 0,
    );
  }

  void practiceBookmarkedQuestions() {
    final bookmarked = questionBank
        .where((q) => state.bookmarkedQuestionIds.contains(q.id))
        .toList();
    if (bookmarked.isEmpty) return;

    state = state.copyWith(
      stage: QuizStage.inProgress,
      questions: bookmarked,
      currentIndex: 0,
      answersByQuestionId: {},
      currentStreak: 0,
    );
  }

  void _finishQuiz() {
    final score = state.correctAnswers;
    state = state.copyWith(
      stage: QuizStage.results,
      bestScore: score > state.bestScore ? score : state.bestScore,
      lastCompletedQuestions: List<QuizQuestion>.from(state.questions),
      lastCompletedAnswers: Map<String, String>.from(state.answersByQuestionId),
    );
  }

  void openReview() {
    state = state.copyWith(stage: QuizStage.review);
  }

  void backToResults() {
    state = state.copyWith(stage: QuizStage.results);
  }

  void goHome() {
    state = state.copyWith(
      stage: QuizStage.home,
      currentIndex: 0,
      questions: [],
    );
  }

  void restartQuiz() => startQuiz();
}

final quizControllerProvider = NotifierProvider<QuizController, QuizState>(
  QuizController.new,
);
