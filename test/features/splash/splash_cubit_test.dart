import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/splash/controller/splash_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

/// The splash must not hand over until its animation has finished AND startup
/// is ready, in whichever order those two happen.
void main() {
  group('SplashCubit', () {
    test('waits when neither gate is open', () {
      final cubit = SplashCubit();
      addTearDown(cubit.close);
      expect(cubit.state.canEnter, isFalse);
      expect(cubit.state.animationDone, isFalse);
    });

    test('does not enter on the animation alone', () {
      final cubit = SplashCubit();
      addTearDown(cubit.close);
      cubit.animationFinished();
      expect(cubit.state.animationDone, isTrue);
      expect(cubit.state.canEnter, isFalse);
    });

    test('does not enter on startup alone', () {
      final cubit = SplashCubit();
      addTearDown(cubit.close);
      cubit.appReady(ProviderContainer());
      expect(cubit.state.appReady, isTrue);
      expect(cubit.state.canEnter, isFalse);
    });

    test('holds, rather than jumping, when the animation ends first', () {
      final cubit = SplashCubit();
      addTearDown(cubit.close);
      cubit.animationFinished();
      expect(cubit.state.isHolding, isTrue);
      cubit.appReady(ProviderContainer());
      expect(cubit.state.isHolding, isFalse);
      expect(cubit.state.canEnter, isTrue);
    });

    test('enters when startup finishes before the animation', () {
      final cubit = SplashCubit();
      addTearDown(cubit.close);
      cubit.appReady(ProviderContainer());
      expect(cubit.state.canEnter, isFalse);
      cubit.animationFinished();
      expect(cubit.state.canEnter, isTrue);
    });

    test('a failure stops the hold and can be retried', () {
      final cubit = SplashCubit();
      addTearDown(cubit.close);
      cubit.animationFinished();
      cubit.failed();
      expect(cubit.state.canEnter, isFalse);
      expect(cubit.state.isHolding, isFalse);
      cubit.retry();
      expect(cubit.state.failed, isFalse);
      expect(cubit.state.isHolding, isTrue);
    });
  });
}
