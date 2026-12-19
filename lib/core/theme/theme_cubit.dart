import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/core/local_storage/app_storage.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/theme_state.dart';

/// Accent, custom colour and light or dark mode, on the same storage keys the
/// Riverpod notifiers used, so an existing choice survives the conversion.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this._storage) : super(_read(_storage));

  final AppStorage _storage;

  static const String accentKey = 'theme_accent';
  static const String customColorKey = 'custom_theme_color';
  static const String modeKey = 'theme_mode';

  static ThemeState _read(AppStorage storage) {
    final savedAccent = storage.get(key: accentKey);
    final savedColor = storage.get(key: customColorKey);
    final savedMode = storage.get(key: modeKey);

    final accent = savedAccent == null
        ? AppThemeAccent.midnight
        : AppThemeAccent.values.firstWhere(
            (e) => e.id == savedAccent || e.name == savedAccent,
            orElse: () => AppThemeAccent.midnight,
          );

    Color? customColor;
    if (savedColor != null) {
      final value = int.tryParse(savedColor, radix: 16);
      if (value != null) customColor = Color(value);
    }

    final mode = savedMode == null
        ? ThemeMode.system
        : ThemeMode.values.firstWhere(
            (m) => m.name == savedMode,
            orElse: () => ThemeMode.system,
          );

    return ThemeState(accent: accent, customColor: customColor, mode: mode);
  }

  void selectAccent(AppThemeAccent accent) {
    _storage.put(key: accentKey, value: accent.id);
    emit(state.copyWith(accent: accent));
  }

  void selectCustomColor(Color color) {
    _storage.put(key: accentKey, value: AppThemeAccent.custom.id);
    _storage.put(key: customColorKey, value: color.toARGB32().toRadixString(16));
    emit(state.copyWith(accent: AppThemeAccent.custom, customColor: color));
  }

  void selectMode(ThemeMode mode) {
    _storage.put(key: modeKey, value: mode.name);
    emit(state.copyWith(mode: mode));
  }
}
