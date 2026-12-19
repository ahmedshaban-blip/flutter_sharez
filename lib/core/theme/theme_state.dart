import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';

/// Which accent the app is using, its custom colour when the accent is
/// Custom, and the light or dark mode.
@immutable
class ThemeState {
  const ThemeState({
    this.accent = AppThemeAccent.midnight,
    this.customColor,
    this.mode = ThemeMode.system,
  });

  final AppThemeAccent accent;
  final Color? customColor;
  final ThemeMode mode;

  ThemeAccentState get accentState =>
      ThemeAccentState(accent: accent, customColor: customColor);

  ColorScheme scheme(Brightness brightness) =>
      accentState.getScheme(brightness);

  ThemeState copyWith({
    AppThemeAccent? accent,
    Color? customColor,
    ThemeMode? mode,
  }) =>
      ThemeState(
        accent: accent ?? this.accent,
        customColor: customColor ?? this.customColor,
        mode: mode ?? this.mode,
      );

  @override
  bool operator ==(Object other) =>
      other is ThemeState &&
      other.accent == accent &&
      other.customColor == customColor &&
      other.mode == mode;

  @override
  int get hashCode => Object.hash(accent, customColor, mode);
}
