import 'package:flutter/material.dart';

/// The Quvlox Studio palette, light and dark.
///
/// Straight from the studio system sheet as it ships in the Quvlox web
/// surfaces (tokens.css) and in the Notes and Todo apps: porcelain canvas,
/// tinted cards on a hairline, one petrol to jade hero, one coral key.
///
/// Rules that come with it: surfaces are a 1px hairline, never a shadow;
/// coral is the single primary action on a screen; jade means live; numbers
/// are mono; and no colour lives outside these values.
@immutable
class QuvloxPalette extends ThemeExtension<QuvloxPalette> {
  const QuvloxPalette({
    required this.brightness,
    required this.canvas,
    required this.card,
    required this.mist,
    required this.hairline,
    required this.controlBorder,
    required this.ink,
    required this.inkMuted,
    required this.inkFaint,
    required this.petrol,
    required this.jade,
    required this.coral,
    required this.track,
    required this.success,
    required this.warning,
    required this.danger,
    required this.heroFrom,
    required this.heroTo,
    required this.onHero,
  });

  final Brightness brightness;
  final Color canvas;
  final Color card;
  final Color mist;
  final Color hairline;
  final Color controlBorder;
  final Color ink;
  final Color inkMuted;
  final Color inkFaint;
  final Color petrol;
  final Color jade;
  final Color coral;
  final Color track;
  final Color success;
  final Color warning;
  final Color danger;
  final Color heroFrom;
  final Color heroTo;
  final Color onHero;

  /// 135deg petrol to jade in light, jade to petrol in dark.
  LinearGradient get heroGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [heroFrom, heroTo],
      );

  static const light = QuvloxPalette(
    brightness: Brightness.light,
    canvas: Color(0xFFF8FAFC),
    card: Color(0xFFFFFFFF),
    mist: Color(0xFFE6F4F1),
    hairline: Color(0xFFD1E5E0),
    controlBorder: Color(0xFFB9D2CC),
    ink: Color(0xFF0F172A),
    inkMuted: Color(0xFF475569),
    inkFaint: Color(0xFF5A6B7B),
    petrol: Color(0xFF0F4C5C),
    jade: Color(0xFF16A37F),
    coral: Color(0xFFE85D3F),
    track: Color(0xFFCBD5E1),
    success: Color(0xFF0C6B45),
    warning: Color(0xFFB45309),
    danger: Color(0xFFBF332F),
    heroFrom: Color(0xFF0F4C5C),
    heroTo: Color(0xFF16A37F),
    onHero: Color(0xFFFFFFFF),
  );

  static const dark = QuvloxPalette(
    brightness: Brightness.dark,
    canvas: Color(0xFF081217),
    card: Color(0xFF0F1E26),
    mist: Color(0xFF132630),
    hairline: Color(0x14FFFFFF),
    controlBorder: Color(0x24FFFFFF),
    ink: Color(0xFFF8FAFC),
    inkMuted: Color(0xFF94A3B8),
    inkFaint: Color(0xFF7F90A2),
    petrol: Color(0xFF16A37F),
    jade: Color(0xFF16A37F),
    coral: Color(0xFFF07156),
    track: Color(0xFF1E293B),
    success: Color(0xFF3DD68C),
    warning: Color(0xFFE0A458),
    danger: Color(0xFFF08A8A),
    heroFrom: Color(0xFF16A37F),
    heroTo: Color(0xFF0F4C5C),
    onHero: Color(0xFFF1F5F9),
  );

  static QuvloxPalette of(BuildContext context) =>
      Theme.of(context).extension<QuvloxPalette>() ??
      (Theme.of(context).brightness == Brightness.dark ? dark : light);

  /// What can be written on [background]: obsidian on jade, white on petrol
  /// and coral.
  static Color onColour(Color background) =>
      ThemeData.estimateBrightnessForColor(background) == Brightness.dark
          ? const Color(0xFFFFFFFF)
          : const Color(0xFF0F172A);

  @override
  QuvloxPalette copyWith({Brightness? brightness}) => this;

  @override
  QuvloxPalette lerp(ThemeExtension<QuvloxPalette>? other, double t) {
    if (other is! QuvloxPalette) return this;
    return t < 0.5 ? this : other;
  }
}

/// The 13 accents the app offers, all inside the Quvlox families.
///
/// The identifiers are unchanged from the previous build so a saved choice
/// still resolves; the labels are the studio names.
enum QuvloxAccent {
  midnight('Petrol', Color(0xFF0F4C5C)),
  cyberpunk('Coral', Color(0xFFE85D3F)),
  forest('Jade', Color(0xFF16A37F)),
  rose('Terracotta', Color(0xFFC2492B)),
  ocean('Lagoon', Color(0xFF1E7F8C)),
  gold('Reef', Color(0xFF17606F)),
  purple('Deep Petrol', Color(0xFF0B3945)),
  wasabi('Sea Glass', Color(0xFF3FB99A)),
  orange('Clay', Color(0xFFA8503A)),
  vesuvius('Deep Jade', Color(0xFF0C6B45)),
  bluish('Slate', Color(0xFF475569)),
  mallard('Ink', Color(0xFF0F172A)),
  custom('Custom', Color(0xFF0F4C5C));

  const QuvloxAccent(this.label, this.color);

  final String label;
  final Color color;
}
