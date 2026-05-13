import 'package:quiz_master/models/quiz_difficulty.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.category,
    required this.difficulty,
    required this.question,
    required this.answers,
    required this.correctAnswer,
    required this.explanation,
  });

  final String id;
  final String category;
  final QuizDifficulty difficulty;
  final String question;
  final List<String> answers;
  final String correctAnswer;
  final String explanation;

  List<String> shuffledAnswers() {
    final shuffled = List<String>.from(answers);
    shuffled.shuffle();
    return shuffled;
  }
}
