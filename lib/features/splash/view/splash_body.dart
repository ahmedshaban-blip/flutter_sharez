import 'package:flutter/material.dart';
import 'package:flutter_sharez/features/splash/state/init_step.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:lottie/lottie.dart';

/// What the startup screen looks like: the animation, the name, and the line
/// that says what startup is doing right now.
class SplashBody extends StatelessWidget {
  const SplashBody({
    super.key,
    required this.controller,
    required this.onLoaded,
    required this.t,
    required this.step,
    required this.failed,
    required this.onRetry,
  });

  final AnimationController controller;
  final ValueChanged<LottieComposition> onLoaded;
  final Translations t;
  final InitStep step;
  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 250,
                  width: 250,
                  child: Lottie.asset(
                    'assets/anim/starting_rocket.json',
                    controller: controller,
                    animate: false,
                    repeat: false,
                    onLoaded: onLoaded,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Sharez',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.5,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                Text(
                  t.splashTagline,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 60,
            child: Column(
              children: [
                SizedBox(
                  width: 40,
                  height: 40,
                  child: failed
                      ? const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 40,
                        )
                      : const CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.blue,
                          ),
                        ),
                ),
                const SizedBox(height: 20),
                Text(
                  step.label(t).toUpperCase(),
                  key: const ValueKey('splash_step'),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    color: failed ? Colors.red : Colors.black38,
                  ),
                ),
                if (failed)
                  TextButton(
                    onPressed: onRetry,
                    child: Text(t.retry),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
