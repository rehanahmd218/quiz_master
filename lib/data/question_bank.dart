import 'package:quiz_master/data/questions/architecture_questions.dart';
import 'package:quiz_master/data/questions/dart_questions.dart';
import 'package:quiz_master/data/questions/flutter_questions.dart';
import 'package:quiz_master/models/quiz_question.dart';

final questionBank = <QuizQuestion>[
  ...flutterQuestions,
  ...dartQuestions,
  ...architectureQuestions,
];
