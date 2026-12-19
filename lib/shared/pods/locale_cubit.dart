import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/core/local_storage/app_storage.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/shared/exception/base_exception.dart';

/// The chosen language, persisted under the same key as before.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._storage) : super(_read(_storage));

  static const String key = 'locale';

  final AppStorage _storage;

  static Locale _read(AppStorage storage) {
    final saved = storage.get(key: key);
    if (saved == null) return AppLocaleUtils.supportedLocales.first;
    return AppLocaleUtils.supportedLocales
        .where((e) => e.languageCode == saved)
        .map((e) => Locale(e.languageCode))
        .first;
  }

  Future<void> changeLocale({required Locale locale}) async {
    if (!AppLocaleUtils.supportedLocales.contains(locale)) {
      throw BaseException(message: 'Language not supported');
    }
    emit(locale);
    await _storage.put(key: key, value: locale.languageCode);
  }
}
