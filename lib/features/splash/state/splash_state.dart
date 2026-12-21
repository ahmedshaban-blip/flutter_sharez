import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The two things the splash waits for before the app takes over: its own
/// animation finishing, and startup being ready.
@immutable
class SplashState {
  const SplashState({
    this.animationDone = false,
    this.appReady = false,
    this.failed = false,
    this.container,
  });

  final bool animationDone;
  final bool appReady;
  final bool failed;
  final ProviderContainer? container;

  /// The animation finished but startup is still working: hold, do not jump.
  bool get isHolding => animationDone && !appReady && !failed;

  bool get canEnter => animationDone && appReady && container != null;

  SplashState copyWith({
    bool? animationDone,
    bool? appReady,
    bool? failed,
    ProviderContainer? container,
  }) =>
      SplashState(
        animationDone: animationDone ?? this.animationDone,
        appReady: appReady ?? this.appReady,
        failed: failed ?? this.failed,
        container: container ?? this.container,
      );

  @override
  bool operator ==(Object other) =>
      other is SplashState &&
      other.animationDone == animationDone &&
      other.appReady == appReady &&
      other.failed == failed &&
      other.container == container;

  @override
  int get hashCode => Object.hash(animationDone, appReady, failed, container);
}
