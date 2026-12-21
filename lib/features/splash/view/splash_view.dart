import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/splash/controller/initializer_notifier.dart';
import 'package:flutter_sharez/features/splash/controller/splash_cubit.dart';
import 'package:flutter_sharez/features/splash/controller/splash_cubit_pod.dart';
import 'package:flutter_sharez/features/splash/state/splash_state.dart';
import 'package:flutter_sharez/features/splash/view/splash_body.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:lottie/lottie.dart';

/// The startup screen. It runs its animation to the end at its own pace and
/// only then hands over to the app, holding if startup is still working.
class SplashView extends ConsumerStatefulWidget {
  const SplashView({super.key, required this.onInitialized});

  final void Function(ProviderContainer container) onInitialized;

  @override
  ConsumerState<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends ConsumerState<SplashView>
    with SingleTickerProviderStateMixin {
  late final SplashCubit _gate;
  late final AnimationController _animation;
  Timer? _assetGuard;
  bool _entered = false;

  @override
  void initState() {
    super.initState();
    _gate = ref.read(splashCubitProvider);
    _animation = AnimationController(vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _gate.animationFinished();
      });
    // A broken or missing animation must never trap the app on this screen.
    _assetGuard = Timer(const Duration(seconds: 8), _gate.animationFinished);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(initializerPod.notifier).start();
    });
  }

  @override
  void dispose() {
    _assetGuard?.cancel();
    _animation.dispose();
    super.dispose();
  }

  void _onLoaded(LottieComposition composition) {
    _assetGuard?.cancel();
    _animation
      ..duration = composition.duration
      ..forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(translationsPod);
    ref.listen<InitializerState>(initializerPod, (previous, next) {
      if (next.status == InitializationStatus.success && next.container != null) {
        _gate.appReady(next.container!);
      } else if (next.status == InitializationStatus.failure) {
        _gate.failed();
      }
    });
    final init = ref.watch(initializerPod);

    return BlocBuilder<SplashCubit, SplashState>(
      bloc: _gate,
      builder: (context, state) {
        if (state.canEnter && !_entered) {
          _entered = true;
          final container = state.container!;
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => widget.onInitialized(container),
          );
        }
        return SplashBody(
          controller: _animation,
          onLoaded: _onLoaded,
          t: t,
          step: init.step,
          failed: state.failed,
          onRetry: () {
            _gate.retry();
            ref.read(initializerPod.notifier).start();
          },
        );
      },
    );
  }
}
