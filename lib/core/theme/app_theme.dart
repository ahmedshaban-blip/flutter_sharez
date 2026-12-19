import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// ThemeData in the Quvlox Studio identity.
///
/// Hairline surfaces, no elevation, coral reserved for the primary action,
/// Space Grotesk for display, Plus Jakarta for body and JetBrains Mono for
/// machine data. IBM Plex Sans Arabic is the fallback so an Arabic string
/// never breaks a line.
class Themes {
  static const String _display = 'SpaceGrotesk';
  static const String _body = 'PlusJakartaSans';
  static const String _mono = 'JetBrainsMono';
  static const String _arabic = 'IBMPlexArabic';

  static const List<String> _fallback = [_arabic, _body];

  static ThemeData theme(ColorScheme scheme) =>
      _build(scheme, QuvloxPalette.light);

  static ThemeData darkTheme(ColorScheme scheme) =>
      _build(scheme, QuvloxPalette.dark);

  static TextStyle _t(
    QuvloxPalette p, {
    required double size,
    FontWeight weight = FontWeight.w400,
    String family = _body,
    double height = 1.45,
    double spacing = 0,
    Color? color,
  }) =>
      TextStyle(
        fontFamily: family,
        fontFamilyFallback: _fallback,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: spacing,
        color: color ?? p.ink,
      );

  static ThemeData _build(ColorScheme scheme, QuvloxPalette p) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.canvas,
      canvasColor: p.canvas,
      cardColor: p.card,
      dividerColor: p.hairline,
      fontFamily: _body,
      fontFamilyFallback: _fallback,
      visualDensity: VisualDensity.standard,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: _t(p, size: 44, weight: FontWeight.w600, family: _display, spacing: -0.03, height: 1.05),
        displayMedium: _t(p, size: 34, weight: FontWeight.w600, family: _display, spacing: -0.03, height: 1.06),
        displaySmall: _t(p, size: 28, weight: FontWeight.w600, family: _display, spacing: -0.03, height: 1.08),
        headlineMedium: _t(p, size: 22, weight: FontWeight.w600, family: _display, spacing: -0.02, height: 1.15),
        titleLarge: _t(p, size: 17, weight: FontWeight.w600, family: _display, spacing: -0.01),
        titleMedium: _t(p, size: 14.5, weight: FontWeight.w600),
        bodyLarge: _t(p, size: 14),
        bodyMedium: _t(p, size: 13.5),
        bodySmall: _t(p, size: 12, color: p.inkMuted),
        labelLarge: _t(p, size: 13, weight: FontWeight.w600),
        labelSmall: _t(p, size: 9.5, weight: FontWeight.w500, family: _mono, spacing: 0.16),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: p.canvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: _t(p, size: 17, weight: FontWeight.w600, family: _display),
        iconTheme: IconThemeData(color: p.ink, size: 20),
      ),
      dividerTheme: DividerThemeData(color: p.hairline, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        color: p.card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: p.hairline),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: p.hairline),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.mist,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: p.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: p.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: p.jade, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.coral,
          foregroundColor: QuvloxPalette.onColour(p.coral),
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: _t(p, size: 13, weight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.ink,
          side: BorderSide(color: p.controlBorder),
          minimumSize: const Size(0, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: _t(p, size: 13, weight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.petrol,
          textStyle: _t(p, size: 13, weight: FontWeight.w600),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? p.canvas : p.card,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? p.jade : p.track,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.petrol,
        linearTrackColor: p.track,
        circularTrackColor: p.track,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.ink,
        contentTextStyle: _t(p, size: 13, color: p.canvas),
        behavior: SnackBarBehavior.floating,
      ),
      extensions: [p],
    );
  }
}
