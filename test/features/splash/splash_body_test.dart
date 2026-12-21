import 'package:flutter/material.dart';
import 'package:flutter_sharez/features/splash/state/init_step.dart';
import 'package:flutter_sharez/features/splash/view/splash_body.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  final t = AppLocale.en.buildSync();
  final ar = await AppLocale.ar.build();

  Widget body({
    required Translations translations,
    InitStep step = InitStep.preparingStorage,
    bool failed = false,
  }) {
    return MaterialApp(
      home: SplashBody(
        controller: AnimationController(vsync: const TestVSync()),
        onLoaded: (_) {},
        t: translations,
        step: step,
        failed: failed,
        onRetry: () {},
      ),
    );
  }

  testWidgets('names the step in the chosen language', (tester) async {
    await tester.pumpWidget(body(translations: t));
    expect(find.text(t.splashTagline), findsOneWidget);
    expect(find.text(t.splashPreparingStorage.toUpperCase()), findsOneWidget);
  });

  testWidgets('the same screen in Arabic is Arabic', (tester) async {
    await tester.pumpWidget(body(translations: ar));
    expect(find.text(ar.splashTagline), findsOneWidget);
    expect(find.text(ar.splashPreparingStorage.toUpperCase()), findsOneWidget);
    expect(find.text(t.splashTagline), findsNothing);
  });

  testWidgets('a failure offers the retry the person needs', (tester) async {
    await tester.pumpWidget(body(translations: t, failed: true));
    expect(find.text(t.retry), findsOneWidget);
  });
}
