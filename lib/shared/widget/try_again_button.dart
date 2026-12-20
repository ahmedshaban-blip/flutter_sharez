import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';

/// The retry control shown when a load failed and a retry exists.
class TryAgainButton extends ConsumerWidget {
  const TryAgainButton({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: onRetry,
      child: Text(ref.watch(translationsPod).tryAgain),
    );
  }
}

/// Shown when a load failed and there is nothing to retry yet.
class TryAgainLaterText extends ConsumerWidget {
  const TryAgainLaterText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(ref.watch(translationsPod).tryAgainLater),
    );
  }
}
