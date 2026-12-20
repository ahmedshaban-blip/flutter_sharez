import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';
import 'package:flutter_sharez/shared/widget/os_logo.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Devices on this network that run the receiver, each with a push button.
/// Stays out of the way while the browser is starting and explains itself
/// when discovery could not start.
class NearbyReceiversCard extends ConsumerWidget {
  const NearbyReceiversCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final t = ref.watch(translationsPod);
    context.read<ReceiverDiscoveryCubit>().ensureStarted();
    final receiversAsync = context.watch<ReceiverDiscoveryCubit>().state;

    return receiversAsync.easyWhen(
      data: (receivers) {
        if (receivers.isEmpty) return const SizedBox.shrink();
        return ShadCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.radar,
                      size: 16, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    t.nearbyRecipients,
                    style: theme.textTheme.small
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...receivers.map(
                (receiver) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      OSLogo(os: receiver.os),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(receiver.host, style: theme.textTheme.small),
                            Text(
                              '${receiver.ip}:${receiver.port}',
                              style: theme.textTheme.muted
                                  .copyWith(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                      ShadButton.outline(
                        size: ShadButtonSize.sm,
                        child: Text(t.pushAction),
                        onPressed: () =>
                            context.read<SendCubit>().pushTo(receiver),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
      loadingWidget: () => const SizedBox.shrink(),
      errorWidget: (error, stackTrace) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: ShadCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(LucideIcons.wifiOff,
                  size: 32, color: theme.colorScheme.destructive),
              const SizedBox(height: 12),
              Text(
                t.discoveryError,
                style:
                    theme.textTheme.small.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Failed to start discovery. Please ensure Local Network '
                'permission is granted in System Settings.',
                style: theme.textTheme.muted.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ShadButton.outline(
                size: ShadButtonSize.sm,
                child: Text(t.restartDiscovery),
                onPressed: () => context.read<ReceiverDiscoveryCubit>().restart(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
