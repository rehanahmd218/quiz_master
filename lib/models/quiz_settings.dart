import 'package:quiz_master/models/quiz_difficulty.dart';

class QuizSettings {
  const QuizSettings({
    this.category = 'All',
    this.difficulty = QuizDifficulty.all,
    this.shuffleQuestions = true,
    this.questionLimit = 6,
  });

  final String category;
  final QuizDifficulty difficulty;
  final bool shuffleQuestions;
  final int questionLimit;

  QuizSettings copyWith({
    String? category,
    QuizDifficulty? difficulty,
    bool? shuffleQuestions,
    int? questionLimit,
  }) {
    return QuizSettings(
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      shuffleQuestions: shuffleQuestions ?? this.shuffleQuestions,
      questionLimit: questionLimit ?? this.questionLimit,
    );
  }
}
