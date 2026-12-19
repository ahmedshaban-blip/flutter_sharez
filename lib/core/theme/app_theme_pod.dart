import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/core/theme/quvlox_shad_scheme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The 13 accents, all inside the Quvlox families.
///
/// Identifiers are the ones the previous build stored, so an existing choice
/// still resolves; the labels and colours are the studio ones.
enum AppThemeAccent {
  midnight(QuvloxAccent.midnight),
  cyberpunk(QuvloxAccent.cyberpunk),
  forest(QuvloxAccent.forest),
  rose(QuvloxAccent.rose),
  ocean(QuvloxAccent.ocean),
  gold(QuvloxAccent.gold),
  purple(QuvloxAccent.purple),
  wasabi(QuvloxAccent.wasabi),
  orange(QuvloxAccent.orange),
  vesuvius(QuvloxAccent.vesuvius),
  bluish(QuvloxAccent.bluish),
  mallard(QuvloxAccent.mallard),
  custom(QuvloxAccent.custom);

  const AppThemeAccent(this.accent);

  final QuvloxAccent accent;

  String get name => accent.label;

  /// The stable identifier written to storage; the label is display only.
  String get id => toString().split('.').last;

  Color get color => accent.color;
}

class ThemeAccentState {
  final AppThemeAccent accent;
  final Color? customColor;

  ThemeAccentState({required this.accent, this.customColor});

  Color get activeColor =>
      (accent == AppThemeAccent.custom ? customColor : accent.color) ??
      accent.color;

  /// A Material scheme built from the Quvlox surfaces with [activeColor] as
  /// the primary. Every value comes from the palette, never from a tonal
  /// generator, so a preset cannot drift off the studio colours.
  ColorScheme getScheme(Brightness brightness) {
    final p = brightness == Brightness.dark ? QuvloxPalette.dark : QuvloxPalette.light;
    final primary = activeColor;
    final onPrimary = QuvloxPalette.onColour(primary);
    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: p.mist,
      onPrimaryContainer: p.ink,
      secondary: p.petrol,
      onSecondary: QuvloxPalette.onColour(p.petrol),
      secondaryContainer: p.mist,
      onSecondaryContainer: p.ink,
      tertiary: p.jade,
      onTertiary: QuvloxPalette.onColour(p.jade),
      tertiaryContainer: p.mist,
      onTertiaryContainer: p.ink,
      error: p.danger,
      onError: Colors.white,
      errorContainer: p.mist,
      onErrorContainer: p.ink,
      surface: p.card,
      onSurface: p.ink,
      surfaceContainerHighest: p.mist,
      onSurfaceVariant: p.inkMuted,
      outline: p.hairline,
      outlineVariant: p.controlBorder,
      shadow: const Color(0x140F172A),
      scrim: const Color(0x730F172A),
      inverseSurface: p.ink,
      onInverseSurface: p.canvas,
      inversePrimary: p.jade,
    );
  }

  /// shadcn components sit on the Quvlox surfaces too, with the active accent
  /// as their primary, so no screen falls back to the neutral slate defaults.
  ShadThemeData getShadTheme(Brightness brightness) {
    return ShadThemeData(
      brightness: brightness,
      colorScheme: quvloxShadScheme(brightness, activeColor),
    );
  }

  ThemeAccentState copyWith({AppThemeAccent? accent, Color? customColor}) {
    return ThemeAccentState(
      accent: accent ?? this.accent,
      customColor: customColor ?? this.customColor,
    );
  }
}
