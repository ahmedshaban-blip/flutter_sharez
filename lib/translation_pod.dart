import 'package:riverpod/legacy.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';

/// The strings the app is showing. English until the app picks the stored
/// language, so a widget that reads it before startup still has words.
final translationsPod = StateProvider<Translations>(
  (ref) => AppLocale.en.buildSync(),
  name: 'translationsProvider',
);
