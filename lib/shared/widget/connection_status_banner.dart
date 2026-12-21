import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit.dart';
import 'package:flutter_sharez/features/connection_status/state/lan_status.dart';
import 'package:flutter_sharez/translation_pod.dart';

/// Says the one network thing this app has to be honest about: whether another
/// device on the same Wi-Fi or LAN can reach this machine.
///
/// It is laid out above the app's own header, never over it, so it cannot hide
/// a page title or its back control. It stays quiet while the answer is
/// unknown and while the device is reachable.
class ConnectionStatusBanner extends ConsumerWidget {
  const ConnectionStatusBanner({super.key});

  static const String messageKey = 'connection_status_message';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return BlocBuilder<LanStatusCubit, LanStatus>(
      builder: (context, status) {
        if (!status.checked || status.isReachable) {
          return const SizedBox.shrink();
        }
        final scheme = Theme.of(context).colorScheme;
        return Material(
          color: scheme.errorContainer,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 16,
                end: 8,
                top: 10,
                bottom: 10,
              ),
              child: Row(
                children: [
                  Icon(Icons.wifi_off, size: 18, color: scheme.onErrorContainer),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      t.noLocalNetworkMessage,
                      key: const ValueKey(messageKey),
                      style: TextStyle(
                        color: scheme.onErrorContainer,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                  TextButton(
                    key: const ValueKey('connection_status_recheck'),
                    onPressed: () =>
                        context.read<LanStatusCubit>().refresh(),
                    child: Text(t.checkAgain),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
