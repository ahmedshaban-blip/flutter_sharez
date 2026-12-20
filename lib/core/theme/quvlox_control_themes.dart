import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_fonts.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// The identity's filledButton styling.
FilledButtonThemeData quvloxFilledButtonTheme(QuvloxPalette p) => FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.coral,
          foregroundColor: QuvloxPalette.onColour(p.coral),
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: quvloxTextStyle(p, size: 13, weight: FontWeight.w600),
        ),
      );

/// The identity's outlinedButton styling.
OutlinedButtonThemeData quvloxOutlinedButtonTheme(QuvloxPalette p) => OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.ink,
          side: BorderSide(color: p.controlBorder),
          minimumSize: const Size(0, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: quvloxTextStyle(p, size: 13, weight: FontWeight.w600),
        ),
      );

/// The identity's textButton styling.
TextButtonThemeData quvloxTextButtonTheme(QuvloxPalette p) => TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.petrol,
          textStyle: quvloxTextStyle(p, size: 13, weight: FontWeight.w600),
        ),
      );

/// The identity's switch styling.
SwitchThemeData quvloxSwitchTheme(QuvloxPalette p) => SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? p.canvas : p.card,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? p.jade : p.track,
        ),
      );

/// The identity's progressIndicator styling.
ProgressIndicatorThemeData quvloxProgressIndicatorTheme(QuvloxPalette p) => ProgressIndicatorThemeData(
        color: p.petrol,
        linearTrackColor: p.track,
        circularTrackColor: p.track,
      );

/// The identity's snackBar styling.
SnackBarThemeData quvloxSnackBarTheme(QuvloxPalette p) => SnackBarThemeData(
        backgroundColor: p.ink,
        contentTextStyle: quvloxTextStyle(p, size: 13, color: p.canvas),
        behavior: SnackBarBehavior.floating,
      );
