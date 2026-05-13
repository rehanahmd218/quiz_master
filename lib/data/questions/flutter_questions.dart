import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/models/quiz_question.dart';

const flutterQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'f1',
    category: 'Flutter',
    difficulty: QuizDifficulty.beginner,
    question: 'Which widget is best for immutable UI layouts?',
    answers: [
      'StatelessWidget',
      'StatefulWidget',
      'InheritedWidget',
      'Builder',
    ],
    correctAnswer: 'StatelessWidget',
    explanation:
        'Use StatelessWidget when UI does not depend on mutable local state.',
  ),
  QuizQuestion(
    id: 'f2',
    category: 'Flutter',
    difficulty: QuizDifficulty.beginner,
    question: 'What does Hot Reload preserve?',
    answers: [
      'State and widget tree',
      'Only source files',
      'App cache only',
      'Build artifacts',
    ],
    correctAnswer: 'State and widget tree',
    explanation:
        'Hot reload updates code while attempting to keep current app state.',
  ),
  QuizQuestion(
    id: 'f3',
    category: 'Flutter',
    difficulty: QuizDifficulty.intermediate,
    question: 'What is the recommended way to build long scrolling lists?',
    answers: ['ListView.builder', 'Column', 'Stack', 'Wrap'],
    correctAnswer: 'ListView.builder',
    explanation:
        'ListView.builder lazily builds visible items for better performance.',
  ),
  QuizQuestion(
    id: 'f4',
    category: 'Flutter',
    difficulty: QuizDifficulty.beginner,
    question: 'Which method is called when a StatefulWidget is first inserted?',
    answers: ['initState', 'didChangeDependencies', 'build', 'dispose'],
    correctAnswer: 'initState',
    explanation: 'initState is invoked once for initial state setup.',
  ),
  QuizQuestion(
    id: 'f5',
    category: 'Flutter',
    difficulty: QuizDifficulty.intermediate,
    question:
        'What widget should wrap content to make it scrollable vertically?',
    answers: ['SingleChildScrollView', 'Expanded', 'Stack', 'Align'],
    correctAnswer: 'SingleChildScrollView',
    explanation:
        'SingleChildScrollView allows one child to scroll in one direction.',
  ),
  QuizQuestion(
    id: 'f6',
    category: 'Flutter',
    difficulty: QuizDifficulty.advanced,
    question: 'What is the primary role of an InheritedWidget?',
    answers: [
      'Efficiently propagate data down the tree',
      'Render animations',
      'Handle HTTP requests',
      'Store files locally',
    ],
    correctAnswer: 'Efficiently propagate data down the tree',
    explanation:
        'InheritedWidget shares data with descendants and enables selective rebuilds.',
  ),
  QuizQuestion(
    id: 'f7',
    category: 'Flutter',
    difficulty: QuizDifficulty.intermediate,
    question:
        'Which widget is best when children are built on demand in 2D grids?',
    answers: ['GridView.builder', 'Column', 'ListBody', 'Table'],
    correctAnswer: 'GridView.builder',
    explanation:
        'GridView.builder lazily creates children and is scalable for large grids.',
  ),
  QuizQuestion(
    id: 'f8',
    category: 'Flutter',
    difficulty: QuizDifficulty.advanced,
    question: 'What does the widget key system primarily help with?',
    answers: [
      'Preserving identity during rebuilds',
      'Improving network speed',
      'Managing routes',
      'Compiling shaders',
    ],
    correctAnswer: 'Preserving identity during rebuilds',
    explanation:
        'Keys help Flutter match old/new widgets to preserve correct state.',
  ),
];
