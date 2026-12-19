import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/core/theme/quvlox_shad_scheme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  group('quvloxShadScheme', () {
    test('light surfaces come from the palette', () {
      final scheme = quvloxShadScheme(Brightness.light, QuvloxPalette.light.jade);
      expect(scheme.background, QuvloxPalette.light.canvas);
      expect(scheme.card, QuvloxPalette.light.card);
      expect(scheme.foreground, QuvloxPalette.light.ink);
      expect(scheme.mutedForeground, QuvloxPalette.light.inkMuted);
      expect(scheme.border, QuvloxPalette.light.hairline);
    });

    test('dark surfaces come from the palette', () {
      final scheme = quvloxShadScheme(Brightness.dark, QuvloxPalette.dark.jade);
      expect(scheme.background, QuvloxPalette.dark.canvas);
      expect(scheme.card, QuvloxPalette.dark.card);
      expect(scheme.foreground, QuvloxPalette.dark.ink);
    });

    test('the accent is the primary and the ring', () {
      final accent = AppThemeAccent.forest.color;
      final scheme = quvloxShadScheme(Brightness.light, accent);
      expect(scheme.primary, accent);
      expect(scheme.ring, accent);
    });

    test('the theme data carries the palette, not the slate defaults', () {
      final state = ThemeAccentState(accent: AppThemeAccent.midnight);
      final shad = state.getShadTheme(Brightness.light);
      expect(shad.colorScheme.card, QuvloxPalette.light.card);
      expect(shad.colorScheme.background, QuvloxPalette.light.canvas);
    });
  });

  testWidgets('a ShadCard paints the palette card colour', (tester) async {
    await tester.pumpWidget(
      ShadApp(
        theme: ThemeAccentState(accent: AppThemeAccent.midnight)
            .getShadTheme(Brightness.light),
        home: const Scaffold(body: ShadCard(child: Text('Quvlox Share'))),
      ),
    );
    final context = tester.element(find.byType(ShadCard));
    expect(ShadTheme.of(context).colorScheme.card, QuvloxPalette.light.card);
    expect(find.text('Quvlox Share'), findsOneWidget);
  });
}
