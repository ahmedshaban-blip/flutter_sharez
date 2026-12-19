import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/features/receive/view/widget/connect_btn.dart';
import 'package:flutter_sharez/features/receive/view/widgets/no_devices_state.dart';
import 'package:flutter_sharez/features/receive/view/widgets/scanning_state.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';
import 'package:flutter_sharez/shared/widget/os_logo.dart';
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
          final t = ref.watch(translationsPod);
          context.read<ReceiveServersCubit>().ensureStarted();
          final okserversAsync = context.watch<ReceiveServersCubit>().state;

          return okserversAsync.easyWhen(
            data: (sendermodels) {
              if (sendermodels.isEmpty) {
                return const NoDevicesState();
              } else {
                return _buildDeviceList(context, ref, sendermodels, t);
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

  Widget _buildDeviceList(
      BuildContext context, WidgetRef ref, List sendermodels, dynamic t) {
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            t.foundDevices(n: sendermodels.length),
            style: theme.textTheme.h4.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: RefreshIndicator(
              color: theme.colorScheme.primary,
              onRefresh: () => context.read<ReceiveServersCubit>().rescan(),
              child: ListView.separated(
                itemCount: sendermodels.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final sendermodel = sendermodels[index];
                  return ShadCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: OSLogo(os: sendermodel.os),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sendermodel.deviceName ??
                                    sendermodel.host ??
                                    "${sendermodel.version}",
                                style: theme.textTheme.large.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                t.receiveShareFiles(
                                    n: sendermodel.filesCount ?? 0),
                                style: theme.textTheme.muted,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                "${sendermodel.ip}:${sendermodel.port}",
                                style: theme.textTheme.muted
                                    .copyWith(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        ConnectBtn(senderModel: sendermodel),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
