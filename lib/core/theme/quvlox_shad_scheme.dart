import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The shadcn colour scheme built from the Quvlox palette, so a ShadCard, a
/// ShadButton or a ShadInput sits on the studio surfaces instead of the
/// neutral slate defaults. [primary] is the accent the user picked.
ShadColorScheme quvloxShadScheme(Brightness brightness, Color primary) {
  final p =
      brightness == Brightness.dark ? QuvloxPalette.dark : QuvloxPalette.light;
  return ShadColorScheme(
    background: p.canvas,
    foreground: p.ink,
    card: p.card,
    cardForeground: p.ink,
    popover: p.card,
    popoverForeground: p.ink,
    primary: primary,
    primaryForeground: QuvloxPalette.onColour(primary),
    secondary: p.mist,
    secondaryForeground: p.petrol,
    muted: p.mist,
    mutedForeground: p.inkMuted,
    accent: p.jade,
    accentForeground: QuvloxPalette.onColour(p.jade),
    destructive: p.danger,
    destructiveForeground: QuvloxPalette.onColour(p.danger),
    border: p.hairline,
    input: p.controlBorder,
    ring: primary,
    selection: p.mist,
  );
}
