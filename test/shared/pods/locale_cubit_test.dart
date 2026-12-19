import 'dart:ui';

import 'package:flutter_sharez/shared/exception/base_exception.dart';
import 'package:flutter_sharez/shared/pods/locale_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/memory_storage.dart';

void main() {
  group('LocaleCubit', () {
    test('defaults to English', () {
      final cubit = LocaleCubit(MemoryStorage());
      expect(cubit.state, const Locale.fromSubtags(languageCode: 'en'));
    });

    test('changing the language updates the state and the storage', () async {
      final storage = MemoryStorage();
      final cubit = LocaleCubit(storage);
      await cubit.changeLocale(
        locale: const Locale.fromSubtags(languageCode: 'es'),
      );
      expect(cubit.state, const Locale.fromSubtags(languageCode: 'es'));
      expect(storage.get(key: LocaleCubit.key), 'es');
    });

    test('Arabic is supported: accepted and stored', () async {
      final storage = MemoryStorage();
      final cubit = LocaleCubit(storage);
      await cubit.changeLocale(
        locale: const Locale.fromSubtags(languageCode: 'ar'),
      );
      expect(cubit.state, const Locale.fromSubtags(languageCode: 'ar'));
      expect(storage.get(key: LocaleCubit.key), 'ar');
    });

    test('a saved language is read back', () {
      final storage = MemoryStorage();
      storage.put(key: LocaleCubit.key, value: 'ar');
      expect(
        LocaleCubit(storage).state,
        const Locale.fromSubtags(languageCode: 'ar'),
      );
    });

    test('an unsupported language still throws', () {
      final cubit = LocaleCubit(MemoryStorage());
      expect(
        () => cubit.changeLocale(
          locale: const Locale.fromSubtags(languageCode: 'zz'),
        ),
        throwsA(isA<BaseException>()),
      );
    });
  });
}
