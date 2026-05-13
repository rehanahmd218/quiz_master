import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/models/quiz_question.dart';

const dartQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'd1',
    category: 'Dart',
    difficulty: QuizDifficulty.beginner,
    question: 'Which keyword creates an immutable compile-time constant?',
    answers: ['const', 'final', 'var', 'late'],
    correctAnswer: 'const',
    explanation: 'const values are compile-time constants and canonicalized.',
  ),
  QuizQuestion(
    id: 'd2',
    category: 'Dart',
    difficulty: QuizDifficulty.intermediate,
    question: 'What is the output type of an async function?',
    answers: ['Future<T>', 'Stream<T>', 'T', 'void only'],
    correctAnswer: 'Future<T>',
    explanation: 'async functions return Future and complete later.',
  ),
  QuizQuestion(
    id: 'd3',
    category: 'Dart',
    difficulty: QuizDifficulty.beginner,
    question: 'Which collection guarantees unique values?',
    answers: ['Set', 'List', 'Map', 'Queue'],
    correctAnswer: 'Set',
    explanation: 'Set does not allow duplicate elements.',
  ),
  QuizQuestion(
    id: 'd4',
    category: 'Dart',
    difficulty: QuizDifficulty.beginner,
    question: 'Which keyword infers variable type?',
    answers: ['var', 'dynamic only', 'const', 'typealias'],
    correctAnswer: 'var',
    explanation: 'var infers a static type from the assigned value.',
  ),
  QuizQuestion(
    id: 'd5',
    category: 'Dart',
    difficulty: QuizDifficulty.intermediate,
    question: 'What does late allow you to do?',
    answers: [
      'Delay non-null initialization',
      'Create constants',
      'Disable null safety',
      'Avoid constructors',
    ],
    correctAnswer: 'Delay non-null initialization',
    explanation: 'late postpones initialization while keeping non-nullability.',
  ),
  QuizQuestion(
    id: 'd6',
    category: 'Dart',
    difficulty: QuizDifficulty.advanced,
    question: 'What is an extension in Dart used for?',
    answers: [
      'Adding APIs to existing types',
      'Replacing classes at runtime',
      'Creating private packages',
      'Making HTTP calls',
    ],
    correctAnswer: 'Adding APIs to existing types',
    explanation: 'Extensions add utility methods/getters without subclassing.',
  ),
  QuizQuestion(
    id: 'd7',
    category: 'Dart',
    difficulty: QuizDifficulty.intermediate,
    question: 'Which statement handles exceptions?',
    answers: ['try-catch', 'if-else', 'switch', 'assert'],
    correctAnswer: 'try-catch',
    explanation:
        'try-catch catches thrown exceptions and handles errors gracefully.',
  ),
  QuizQuestion(
    id: 'd8',
    category: 'Dart',
    difficulty: QuizDifficulty.advanced,
    question: 'What is the main use of generics?',
    answers: [
      'Type-safe reusable code',
      'Faster app startup',
      'Memory mapping',
      'Widget rendering',
    ],
    correctAnswer: 'Type-safe reusable code',
    explanation:
        'Generics keep APIs flexible while preserving static type safety.',
  ),
];
