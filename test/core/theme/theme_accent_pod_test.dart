import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/core/theme/app_theme.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/memory_storage.dart';

/// The 13 presets and the Quvlox theme, replacing the commented-out file
/// that used to sit here.
void main() {
  late MemoryStorage storage;
  late ProviderContainer container;

  setUp(() {
    storage = MemoryStorage();
    container = ProviderContainer(
      overrides: [appStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);
  });

  test('there are 13 presets and every one is inside the Quvlox palette', () {
    expect(AppThemeAccent.values, hasLength(13));
    final palette = <Color>{
      QuvloxPalette.light.petrol,
      QuvloxPalette.light.jade,
      QuvloxPalette.light.coral,
      QuvloxPalette.light.ink,
      QuvloxPalette.light.inkMuted,
      const Color(0xFFC2492B),
      const Color(0xFF1E7F8C),
      const Color(0xFF17606F),
      const Color(0xFF0B3945),
      const Color(0xFF3FB99A),
      const Color(0xFFA8503A),
      const Color(0xFF0C6B45),
    };
    for (final accent in AppThemeAccent.values) {
      expect(palette, contains(accent.color), reason: accent.name);
      expect(accent.name, isNotEmpty);
    }
  });

  test('every preset builds a light and a dark scheme on Quvlox surfaces', () {
    for (final accent in AppThemeAccent.values) {
      final state = ThemeAccentState(accent: accent);
      final light = state.getScheme(Brightness.light);
      expect(light.surface, QuvloxPalette.light.card);
      expect(light.onSurface, QuvloxPalette.light.ink);
      expect(light.outline, QuvloxPalette.light.hairline);

      final dark = state.getScheme(Brightness.dark);
      expect(dark.surface, QuvloxPalette.dark.card);
      expect(dark.onSurface, QuvloxPalette.dark.ink);
    }
  });

  test('the theme carries the palette extension and the display face', () {
    final scheme = ThemeAccentState(accent: AppThemeAccent.midnight)
        .getScheme(Brightness.light);
    final theme = Themes.theme(scheme);
    expect(theme.extension<QuvloxPalette>(), isNotNull);
    expect(theme.scaffoldBackgroundColor, QuvloxPalette.light.canvas);
    expect(theme.textTheme.displayMedium?.fontFamily, 'SpaceGrotesk');
    expect(theme.textTheme.labelSmall?.fontFamily, 'JetBrainsMono');
  });

  test('a stored preset resolves by its stable id', () {
    storage.values['theme_accent'] = 'forest';
    final fresh = ProviderContainer(
      overrides: [appStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(fresh.dispose);
    expect(fresh.read(themeAccentPod).accent, AppThemeAccent.forest);
  });

  test('choosing a preset stores its id, not its label', () {
    container.read(themeAccentPod.notifier).updateTheme(AppThemeAccent.ocean);
    expect(container.read(themeAccentPod).accent, AppThemeAccent.ocean);
    expect(storage.values['theme_accent'], 'ocean');
  });

  test('a custom colour wins and is stored as hex', () {
    container
        .read(themeAccentPod.notifier)
        .updateCustomColor(const Color(0xFF0F4C5C));
    final state = container.read(themeAccentPod);
    expect(state.accent, AppThemeAccent.custom);
    expect(state.activeColor, const Color(0xFF0F4C5C));
    expect(storage.values['theme_accent'], 'custom');
    expect(storage.values['custom_theme_color'], isNotEmpty);
  });

  test('theme mode round-trips through storage', () {
    container.read(themeModePod.notifier).updateMode(ThemeMode.dark);
    expect(storage.values['theme_mode'], 'dark');
    final fresh = ProviderContainer(
      overrides: [appStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(fresh.dispose);
    expect(fresh.read(themeModePod), ThemeMode.dark);
  });
}
