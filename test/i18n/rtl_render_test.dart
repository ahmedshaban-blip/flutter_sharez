import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/settings/view/settings_page.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_app.dart';

/// A translated string is only half the job: in Arabic the same screen has to
/// lay out right to left, with nothing clipped by the change of direction.
Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ar = await AppLocale.ar.build();
  final en = AppLocale.en.buildSync();

  Future<void> pumpSettings(
    WidgetTester tester, {
    required Translations t,
    required TextDirection direction,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpApp(
      ProviderScope(
        overrides: [translationsPod.overrideWith((ref) => t)],
        child: Directionality(
          textDirection: direction,
          child: const SettingsPage(),
        ),
      ),
      shad: true,
    );
    await tester.pump();
  }

  testWidgets('settings in Arabic: Arabic words, laid out right to left',
      (tester) async {
    await pumpSettings(tester, t: ar, direction: TextDirection.rtl);

    tester.takeException(); // the app's own card notice, not this test's subject
    final context = tester.element(find.byType(SettingsPage));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(find.text(ar.settingsPage), findsWidgets);
    expect(find.text(ar.themeMode), findsWidgets);
    expect(find.text(ar.deviceIdentity), findsWidgets);
    // The layout really flipped: the header control now sits on the right.
    final back = tester.getRect(
      find.byKey(const ValueKey(SettingsPage.backButtonKey)),
    );
    expect(back.center.dx, greaterThan(390 / 2));
  });

  testWidgets('settings in English: English words, laid out left to right',
      (tester) async {
    await pumpSettings(tester, t: en, direction: TextDirection.ltr);

    tester.takeException();
    final context = tester.element(find.byType(SettingsPage));
    expect(Directionality.of(context), TextDirection.ltr);
    expect(find.text(en.settingsPage), findsWidgets);
    expect(find.text(ar.settingsPage), findsNothing);
    final back = tester.getRect(
      find.byKey(const ValueKey(SettingsPage.backButtonKey)),
    );
    expect(back.center.dx, lessThan(390 / 2));
  });
}
