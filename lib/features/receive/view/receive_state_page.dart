import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/features/receive/view/widget/connect_btn.dart';
import 'package:flutter_sharez/features/receive/view/widgets/found_devices_list.dart';
import 'package:flutter_sharez/features/receive/view/widgets/no_devices_state.dart';
import 'package:flutter_sharez/features/receive/view/widgets/scanning_state.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

@RoutePage(
  deferredLoading: true,
)
class ReceiveStatePage extends ConsumerWidget {
  const ReceiveStatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: Consumer(
        builder: (context, ref, child) {
          context.read<ReceiveServersCubit>().ensureStarted();
          final okserversAsync = context.watch<ReceiveServersCubit>().state;

          return okserversAsync.easyWhen(
            data: (sendermodels) {
              if (sendermodels.isEmpty) {
                return const NoDevicesState();
              } else {
                return FoundDevicesList(devices: sendermodels);
              }
            },
            loadingWidget: () => const ScanningState(),
            skipLoadingOnRefresh: false,
            skipLoadingOnReload: false,
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: ShadButton.outline(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.plus, size: 16),
                      const SizedBox(width: 8),
                      Text(t.manuallyAdd),
                    ],
                  ),
                  onPressed: () {
                    context.navigateTo(const ManualConnectRoute());
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ShadButton(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.qrCode, size: 16),
                      const SizedBox(width: 8),
                      Text(t.qrScan),
                    ],
                  ),
                  onPressed: () {
                    context.navigateTo(const QrScanRoute());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
