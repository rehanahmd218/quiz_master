import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_master/models/theme_preset.dart';
import 'package:quiz_master/screens/quiz_router_screen.dart';
import 'package:quiz_master/state/theme_mode_notifier.dart';
import 'package:quiz_master/state/theme_preset_notifier.dart';

void main() {
  runApp(const ProviderScope(child: QuizPortfolioApp()));
}

class QuizPortfolioApp extends ConsumerWidget {
  const QuizPortfolioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final preset = ref.watch(themePresetProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuizMaster Pro',
      themeMode: themeMode,
      theme: _buildTheme(Brightness.light, preset),
      darkTheme: _buildTheme(Brightness.dark, preset),
      home: const QuizRouterScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness, ThemePreset preset) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = _schemeFor(isDark, preset);
    final baseTheme = ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      useMaterial3: true,
    );
    final textTheme = GoogleFonts.poppinsTextTheme(baseTheme.textTheme)
        .copyWith(
          displaySmall: baseTheme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          headlineMedium: baseTheme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          titleLarge: baseTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          titleMedium: baseTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: baseTheme.textTheme.bodyLarge?.copyWith(height: 1.45),
          bodyMedium: baseTheme.textTheme.bodyMedium?.copyWith(height: 1.4),
          labelLarge: baseTheme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        )
        .apply(
          bodyColor: isDark ? const Color(0xFFEFF1FF) : const Color(0xFF1E2340),
          displayColor: isDark
              ? const Color(0xFFEFF1FF)
              : const Color(0xFF1E2340),
        );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF11142C)
          : const Color(0xFFF3F7FF),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark
            ? const Color(0xFFEFF1FF)
            : const Color(0xFF1E2340),
      ),
      cardTheme: CardThemeData(
        color: isDark
            ? const Color(0xFF1B2145).withValues(alpha: 0.68)
            : Colors.white.withValues(alpha: 0.82),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.8),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        selectedColor: colorScheme.primaryContainer.withValues(alpha: 0.85),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
        thumbIcon: const WidgetStatePropertyAll(null),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colorScheme.primary,
        thumbColor: colorScheme.tertiary,
        overlayColor: colorScheme.tertiary.withValues(alpha: 0.15),
        trackHeight: 5,
        inactiveTrackColor: colorScheme.outlineVariant.withValues(alpha: 0.5),
        valueIndicatorTextStyle: textTheme.labelMedium,
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  ColorScheme _schemeFor(bool isDark, ThemePreset preset) {
    switch (preset) {
      case ThemePreset.neon:
        return isDark
            ? const ColorScheme.dark(
                primary: Color(0xFF7C74E8),
                secondary: Color(0xFF5BB3DA),
                tertiary: Color(0xFFE070AD),
                surface: Color(0xFF1A1F3E),
              )
            : const ColorScheme.light(
                primary: Color(0xFF5B56D8),
                secondary: Color(0xFF1E8FB9),
                tertiary: Color(0xFFC75995),
                surface: Colors.white,
              );
      case ThemePreset.sunset:
        return isDark
            ? const ColorScheme.dark(
                primary: Color(0xFFE38A5A),
                secondary: Color(0xFFD16C6C),
                tertiary: Color(0xFFD6B169),
                surface: Color(0xFF35263A),
              )
            : const ColorScheme.light(
                primary: Color(0xFFD56A4E),
                secondary: Color(0xFFC89554),
                tertiary: Color(0xFFC36679),
                surface: Colors.white,
              );
      case ThemePreset.ocean:
        return isDark
            ? const ColorScheme.dark(
                primary: Color(0xFF51A8D4),
                secondary: Color(0xFF3DB5CB),
                tertiary: Color(0xFF6BC7B5),
                surface: Color(0xFF152C3A),
              )
            : const ColorScheme.light(
                primary: Color(0xFF2C7FA8),
                secondary: Color(0xFF2C95A8),
                tertiary: Color(0xFF3D958D),
                surface: Colors.white,
              );
    }
  }
}
