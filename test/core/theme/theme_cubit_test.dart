import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/core/theme/theme_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/memory_storage.dart';

void main() {
  late MemoryStorage storage;
  late ThemeCubit cubit;

  setUp(() {
    storage = MemoryStorage();
    cubit = ThemeCubit(storage);
    addTearDown(cubit.close);
  });

  test('13 presets, each with an id and a label', () {
    expect(AppThemeAccent.values, hasLength(13));
    for (final accent in AppThemeAccent.values) {
      expect(accent.name, isNotEmpty);
      expect(accent.id, isNotEmpty);
    }
  });

  test('defaults to midnight, no custom colour, system mode', () {
    expect(cubit.state.accent, AppThemeAccent.midnight);
    expect(cubit.state.customColor, isNull);
    expect(cubit.state.mode, ThemeMode.system);
  });

  test('selecting an accent stores its id and emits', () async {
    final emitted = expectLater(
      cubit.stream,
      emits(predicate<ThemeState>((s) => s.accent == AppThemeAccent.ocean)),
    );
    cubit.selectAccent(AppThemeAccent.ocean);
    await emitted;
    expect(storage.values[ThemeCubit.accentKey], 'ocean');
  });

  test('a stored id is read back', () {
    storage.values[ThemeCubit.accentKey] = 'forest';
    final fresh = ThemeCubit(storage);
    addTearDown(fresh.close);
    expect(fresh.state.accent, AppThemeAccent.forest);
  });

  test('a custom colour becomes the accent and is stored as hex', () {
    cubit.selectCustomColor(const Color(0xFF0F4C5C));
    expect(cubit.state.accent, AppThemeAccent.custom);
    expect(cubit.state.accentState.activeColor, const Color(0xFF0F4C5C));
    expect(storage.values[ThemeCubit.accentKey], 'custom');
    expect(storage.values[ThemeCubit.customColorKey], isNotEmpty);
  });

  test('mode round-trips through storage', () {
    cubit.selectMode(ThemeMode.dark);
    expect(storage.values[ThemeCubit.modeKey], 'dark');
    final fresh = ThemeCubit(storage);
    addTearDown(fresh.close);
    expect(fresh.state.mode, ThemeMode.dark);
  });

  test('every preset builds a light and dark scheme on Quvlox surfaces', () {
    for (final accent in AppThemeAccent.values) {
      final state = ThemeState(accent: accent);
      expect(state.scheme(Brightness.light).surface, QuvloxPalette.light.card);
      expect(state.scheme(Brightness.dark).surface, QuvloxPalette.dark.card);
    }
  });
}
