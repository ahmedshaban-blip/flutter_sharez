import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_control_themes.dart';
import 'package:flutter_sharez/core/theme/quvlox_fonts.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/core/theme/quvlox_surface_themes.dart';
import 'package:flutter_sharez/core/theme/quvlox_text_theme.dart';

/// ThemeData in the Quvlox Studio identity.
///
/// Hairline surfaces, no elevation, coral reserved for the primary action.
class Themes {
  static ThemeData theme(ColorScheme scheme) =>
      _build(scheme, QuvloxPalette.light);

  static ThemeData darkTheme(ColorScheme scheme) =>
      _build(scheme, QuvloxPalette.dark);

  static ThemeData _build(ColorScheme scheme, QuvloxPalette p) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.canvas,
      canvasColor: p.canvas,
      cardColor: p.card,
      dividerColor: p.hairline,
      fontFamily: QuvloxFonts.body,
      fontFamilyFallback: QuvloxFonts.fallback,
      visualDensity: VisualDensity.standard,
    );

    return base.copyWith(
      textTheme: quvloxTextTheme(base.textTheme, p),
      appBarTheme: quvloxAppBarTheme(p),
      dividerTheme: quvloxDividerTheme(p),
      cardTheme: quvloxCardTheme(p),
      dialogTheme: quvloxDialogTheme(p),
      inputDecorationTheme: quvloxInputDecorationTheme(p),
      filledButtonTheme: quvloxFilledButtonTheme(p),
      outlinedButtonTheme: quvloxOutlinedButtonTheme(p),
      textButtonTheme: quvloxTextButtonTheme(p),
      switchTheme: quvloxSwitchTheme(p),
      progressIndicatorTheme: quvloxProgressIndicatorTheme(p),
      snackBarTheme: quvloxSnackBarTheme(p),
      extensions: [p],
    );
  }
}
