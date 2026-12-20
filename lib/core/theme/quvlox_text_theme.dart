import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_fonts.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// The type scale, applied over whatever text theme the base carries.
TextTheme quvloxTextTheme(TextTheme base, QuvloxPalette p) => base.copyWith(
        displayLarge: quvloxTextStyle(p, size: 44, weight: FontWeight.w600, family: QuvloxFonts.display, spacing: -0.03, height: 1.05),
        displayMedium: quvloxTextStyle(p, size: 34, weight: FontWeight.w600, family: QuvloxFonts.display, spacing: -0.03, height: 1.06),
        displaySmall: quvloxTextStyle(p, size: 28, weight: FontWeight.w600, family: QuvloxFonts.display, spacing: -0.03, height: 1.08),
        headlineMedium: quvloxTextStyle(p, size: 22, weight: FontWeight.w600, family: QuvloxFonts.display, spacing: -0.02, height: 1.15),
        titleLarge: quvloxTextStyle(p, size: 17, weight: FontWeight.w600, family: QuvloxFonts.display, spacing: -0.01),
        titleMedium: quvloxTextStyle(p, size: 14.5, weight: FontWeight.w600),
        bodyLarge: quvloxTextStyle(p, size: 14),
        bodyMedium: quvloxTextStyle(p, size: 13.5),
        bodySmall: quvloxTextStyle(p, size: 12, color: p.inkMuted),
        labelLarge: quvloxTextStyle(p, size: 13, weight: FontWeight.w600),
        labelSmall: quvloxTextStyle(p, size: 9.5, weight: FontWeight.w500, family: QuvloxFonts.mono, spacing: 0.16),
      );
