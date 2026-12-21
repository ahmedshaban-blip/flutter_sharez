import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/splash/controller/initializer_notifier.dart';
import 'package:flutter_sharez/features/splash/view/splash_view.dart';
import 'package:flutter_test/flutter_test.dart';

/// Startup that succeeds the moment it is asked to.
class _InstantInitializer extends InitializerNotifier {
  @override
  InitializerState build() => InitializerState();

  @override
  Future<void> start() async {
    state = InitializerState(
      status: InitializationStatus.success,
      container: ProviderContainer(),
    );
  }
}

/// Startup that never finishes, to prove the splash holds instead of jumping.
class _SlowInitializer extends InitializerNotifier {
  @override
  InitializerState build() => InitializerState();

  @override
  Future<void> start() async {
    state = InitializerState(status: InitializationStatus.initializing);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('enters only once the animation has run to the end',
      (tester) async {
    var entered = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [initializerPod.overrideWith(_InstantInitializer.new)],
        child: MaterialApp(
          home: SplashView(onInitialized: (_) => entered++),
        ),
      ),
    );
    await tester.pump();
    expect(entered, 0, reason: 'startup alone must not cut the animation');
    await tester.pump(const Duration(seconds: 9));
    await tester.pump();
    expect(entered, 1);
  });

  testWidgets('holds on the splash while startup is still working',
      (tester) async {
    var entered = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [initializerPod.overrideWith(_SlowInitializer.new)],
        child: MaterialApp(
          home: SplashView(onInitialized: (_) => entered++),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 9));
    await tester.pump();
    expect(entered, 0);
    expect(find.byType(SplashView), findsOneWidget);
  });
}
