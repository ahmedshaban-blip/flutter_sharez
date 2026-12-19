import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:lottie/lottie.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shown when the scan finished and found nobody.
class NoDevicesState extends ConsumerWidget {
  const NoDevicesState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    return Center(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        children: [
          Lottie.asset('assets/anim/scanning.json', height: 200, reverse: true),
          const SizedBox(height: 24),
          Text(
            t.noDevicesinNetwork,
            style: theme.textTheme.h3.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Ensure sender is on the same Wi-Fi network.',
            style: theme.textTheme.muted,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Center(
            child: ShadButton(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(LucideIcons.refreshCw, size: 16),
                  const SizedBox(width: 8),
                  Text(t.rescan),
                ],
              ),
              onPressed: () => context.read<ReceiveServersCubit>().rescan(),
            ),
          ),
          const SizedBox(height: 24),
          ShadCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.wifi,
                        size: 16, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    const Text(
                      'No common Wi-Fi?',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Ask the sender to start a Hotspot and scan their QR code '
                  'to join and share at maximum speed.',
                  style: theme.textTheme.muted,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
