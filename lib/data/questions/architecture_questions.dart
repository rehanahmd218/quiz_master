import 'package:quiz_master/models/quiz_difficulty.dart';
import 'package:quiz_master/models/quiz_question.dart';

const architectureQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'a1',
    category: 'Architecture',
    difficulty: QuizDifficulty.intermediate,
    question: 'Why use state management in medium/large apps?',
    answers: [
      'To keep UI and business logic separated',
      'To avoid all widgets',
      'To remove async code',
      'To skip testing',
    ],
    correctAnswer: 'To keep UI and business logic separated',
    explanation:
        'State management improves maintainability and predictable updates.',
  ),
  QuizQuestion(
    id: 'a2',
    category: 'Architecture',
    difficulty: QuizDifficulty.intermediate,
    question: 'What is a Riverpod provider mainly used for?',
    answers: [
      'Exposing state and logic',
      'Rendering images',
      'Navigating routes',
      'Compiling code',
    ],
    correctAnswer: 'Exposing state and logic',
    explanation: 'Providers expose reactive data/logic to consumers.',
  ),
  QuizQuestion(
    id: 'a3',
    category: 'Architecture',
    difficulty: QuizDifficulty.advanced,
    question: 'A scalable architecture pattern is:',
    answers: [
      'Feature-based folders with shared abstractions',
      'One giant widget file',
      'No models',
      'Hardcoded everything',
    ],
    correctAnswer: 'Feature-based folders with shared abstractions',
    explanation:
        'Feature modularization helps teams scale with lower coupling.',
  ),
  QuizQuestion(
    id: 'a4',
    category: 'Architecture',
    difficulty: QuizDifficulty.beginner,
    question: 'What does DRY stand for?',
    answers: [
      'Don\'t Repeat Yourself',
      'Do Repeat Yourself',
      'Data Runtime Yield',
      'Deep Render Yield',
    ],
    correctAnswer: 'Don\'t Repeat Yourself',
    explanation: 'DRY promotes reusable abstractions to reduce duplication.',
  ),
  QuizQuestion(
    id: 'a5',
    category: 'Architecture',
    difficulty: QuizDifficulty.intermediate,
    question: 'Which layer typically contains API clients and local storage?',
    answers: [
      'Data layer',
      'Presentation layer',
      'Widget layer',
      'Theme layer',
    ],
    correctAnswer: 'Data layer',
    explanation:
        'Data layer handles repositories, remote APIs, and persistence.',
  ),
  QuizQuestion(
    id: 'a6',
    category: 'Architecture',
    difficulty: QuizDifficulty.advanced,
    question: 'Why is dependency injection useful?',
    answers: [
      'It improves testability and decoupling',
      'It removes all bugs',
      'It eliminates async code',
      'It replaces navigation',
    ],
    correctAnswer: 'It improves testability and decoupling',
    explanation: 'DI lets components depend on abstractions and easy mocks.',
  ),
  QuizQuestion(
    id: 'a7',
    category: 'Architecture',
    difficulty: QuizDifficulty.intermediate,
    question: 'What is a key benefit of immutable state?',
    answers: [
      'Predictable state transitions',
      'Smaller APK always',
      'No rebuilds',
      'No constructors',
    ],
    correctAnswer: 'Predictable state transitions',
    explanation: 'Immutable state simplifies debugging and change tracking.',
  ),
  QuizQuestion(
    id: 'a8',
    category: 'Architecture',
    difficulty: QuizDifficulty.beginner,
    question: 'A repository in app architecture usually:',
    answers: [
      'Abstracts data sources',
      'Builds widget trees',
      'Stores gradients',
      'Runs app startup',
    ],
    correctAnswer: 'Abstracts data sources',
    explanation: 'Repositories provide a clean API over local/remote data.',
  ),
];
