import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:lottie/lottie.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shown while the device scan is still running.
class ScanningState extends ConsumerWidget {
  const ScanningState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/anim/scanning.json', height: 200),
          const SizedBox(height: 24),
          Text(
            t.scanningNetwork,
            style: theme.textTheme.large.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text('Looking for nearby devices...', style: theme.textTheme.muted),
        ],
      ),
    );
  }
}
