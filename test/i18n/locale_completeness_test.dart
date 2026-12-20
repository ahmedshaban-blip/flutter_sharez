import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every locale file must carry every key, otherwise a screen silently falls
/// back to English in the middle of an Arabic page.
void main() {
  final files = {
    'en': 'lib/i18n/en.i18n.json',
    'ar': 'lib/i18n/ar.i18n.json',
    'es': 'lib/i18n/es.i18n.json',
    'or': 'lib/i18n/or.i18n.json',
  };

  Map<String, dynamic> read(String path) =>
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

  /// `foundDevices(cardinal)` and `foundDevices` are the same message, so the
  /// plural marker is stripped before comparing.
  Set<String> names(Map<String, dynamic> json) => json.keys
      .map((k) => k.replaceAll(RegExp(r'\((cardinal|ordinal|plural)\)'), ''))
      .toSet();

  test('every locale has the same keys as English', () {
    final base = names(read(files['en']!));
    for (final entry in files.entries) {
      if (entry.key == 'en') continue;
      final keys = names(read(entry.value));
      expect(
        keys.difference(base),
        isEmpty,
        reason: '${entry.key} has keys English does not have',
      );
      expect(
        base.difference(keys),
        isEmpty,
        reason: '${entry.key} is missing ${base.difference(keys)}',
      );
    }
  });

  test('no Arabic value is left empty', () {
    final ar = read(files['ar']!);
    for (final entry in ar.entries) {
      final value = entry.value;
      if (value is String) {
        expect(value.trim(), isNotEmpty, reason: 'ar.${entry.key} is empty');
      }
    }
  });
}
