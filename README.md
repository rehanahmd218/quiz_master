
# 🏆 QuizMaster Pro

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)

A feature-rich, highly customizable quiz application built with Flutter. QuizMaster Pro offers a beautiful, responsive user interface with dynamic theming and an engaging interactive learning experience.

## 🎥 Video Demo



https://github.com/user-attachments/assets/c60cb727-cafa-4402-840c-2d2a811fcec2



## ✨ Key Features

- **Dynamic Theming:** Switch seamlessly between Dark and Light modes. Choose from custom curated theme presets including *Neon*, *Sunset*, and *Ocean*.
- **Comprehensive Quiz Experience:** Take quizzes across different categories with adjustable difficulty levels (Beginner, Intermediate, Advanced).
- **Daily Challenges:** Jump straight into a curated mix of questions to keep your skills sharp.
- **Progress & Streaks:** Track your current streak, best streak, and overall score as you progress through quizzes.
- **Question Review & Retry:** Review your answers after completing a quiz and retry incorrect questions to reinforce learning.
- **Bookmarking:** Save specific questions to practice them later.
- **Engaging UI/UX:** Smooth animations, custom gradient scaffolds, and celebratory confetti effects upon quiz completion.

## 🛠️ Technologies & Architecture

- **Framework:** Flutter (Dart)
- **State Management:** Riverpod (`flutter_riverpod`) for robust, scalable, and reactive state management.
- **Typography:** Google Fonts (Poppins) for clean and modern text rendering.
- **Animations:** `confetti` package for engaging visual feedback.
- **Architecture:** The app follows a clear separation of concerns:
  - Models for structured data representation.
  - State notifiers for managing business logic.
  - Dumb UI components (Widgets) driven by state.

## 📁 Project Structure

```text
lib/
├── data/       # Static question banks and data sources
├── models/     # Data classes (QuizQuestion, QuizSettings, ThemePreset)
├── screens/    # Main application screens (Home, Quiz, Results, Review)
├── state/      # Riverpod notifiers (QuizController, Theme Notifiers)
└── widgets/    # Reusable UI components (GradientScaffold, custom cards)
```

## 🔒 Privacy & Security

- **Local Storage:** All user progress, streaks, and bookmarks are currently managed within the app's state. 
- **Data Collection:** QuizMaster Pro does not collect or transmit personal identifiable information (PII) to external servers. It is fully functional offline.

## 🚀 Getting Started

1. Clone the repository.
2. Run `flutter pub get` to fetch dependencies.
3. Run `flutter run` to launch the app on your connected device or emulator.
