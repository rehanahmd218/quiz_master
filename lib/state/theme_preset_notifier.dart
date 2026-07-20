import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_master/models/theme_preset.dart';

class ThemePresetNotifier extends Notifier<ThemePreset> {
  @override
  ThemePreset build() => ThemePreset.ocean;

  void setPreset(ThemePreset preset) {
    state = preset;
  }
}

final themePresetProvider = NotifierProvider<ThemePresetNotifier, ThemePreset>(
  ThemePresetNotifier.new,
);
