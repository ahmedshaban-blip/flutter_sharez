import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A guard, not a style rule: no screen may carry a sentence of its own.
///
/// It fails on a literal that a person would read, in the places a person
/// reads them, so a new hardcoded label cannot slip in unnoticed.
void main() {
  /// Names, not sentences: the product name is the same in every language.
  const allowed = {'Sharez', 'Quvlox Share'};

  /// `${...}` is data, not words, so it is stripped before the check.
  final interpolation = RegExp(r'\$\{[^}]*\}|\$[A-Za-z_][A-Za-z0-9_]*');

  /// Where a visible string lives: a Text, a tooltip, a hint, a label.
  final visible = RegExp(
    r"""(?:Text\(\s*|tooltip:\s*|hintText:\s*|helperText:\s*|labelText:\s*|semanticsLabel:\s*|label:\s*)(?:const\s+)?"([^"\\]*)"|"""
    r"""(?:Text\(\s*|tooltip:\s*|hintText:\s*|helperText:\s*|labelText:\s*|semanticsLabel:\s*|label:\s*)(?:const\s+)?'([^'\\]*)'""",
  );

  bool looksLikeWords(String value) {
    final stripped = value.replaceAll(interpolation, '').trim();
    return RegExp(r'[A-Za-z]{2,}').hasMatch(stripped);
  }

  test('no screen in lib carries a hardcoded sentence', () {
    final offenders = <String>[];
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where((f) => !f.path.contains('/i18n/'))
        .where((f) => !f.path.endsWith('.g.dart'))
        .where((f) => !f.path.endsWith('.gr.dart'));

    for (final file in files) {
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        for (final match in visible.allMatches(lines[i])) {
          final value = match.group(1) ?? match.group(2) ?? '';
          if (!looksLikeWords(value)) continue;
          if (allowed.contains(value.trim())) continue;
          offenders.add('${file.path}:${i + 1}  "$value"');
        }
      }
    }

    expect(
      offenders,
      isEmpty,
      reason: 'These strings belong in lib/i18n/*.i18n.json:\n'
          '${offenders.join('\n')}',
    );
  });
}
