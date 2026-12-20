import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// The four faces the identity uses: Space Grotesk for display, Plus Jakarta
/// for body, JetBrains Mono for machine data, IBM Plex Sans Arabic so an Arabic
/// string never breaks a line.
class QuvloxFonts {
  static const String display = 'SpaceGrotesk';
  static const String body = 'PlusJakartaSans';
  static const String mono = 'JetBrainsMono';
  static const String arabic = 'IBMPlexArabic';

  static const List<String> fallback = [arabic, body];
}

/// One text style in the identity's faces.
TextStyle quvloxTextStyle(
  QuvloxPalette p, {
  required double size,
  FontWeight weight = FontWeight.w400,
  String family = QuvloxFonts.body,
  double height = 1.45,
  double spacing = 0,
  Color? color,
}) =>
    TextStyle(
      fontFamily: family,
      fontFamilyFallback: QuvloxFonts.fallback,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      color: color ?? p.ink,
    );
