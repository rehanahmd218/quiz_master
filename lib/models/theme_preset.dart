enum ThemePreset { neon, sunset, ocean }

extension ThemePresetLabel on ThemePreset {
  String get label {
    switch (this) {
      case ThemePreset.neon:
        return 'Neon';
      case ThemePreset.sunset:
        return 'Sunset';
      case ThemePreset.ocean:
        return 'Ocean';
    }
  }
}
