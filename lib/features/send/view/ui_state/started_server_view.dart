import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:file_sizes/file_sizes.dart';
import 'package:flutter_sharez/data/service/sender/transfer_progress_pod.dart';
import 'package:flutter_sharez/features/send/view/widgets/files_bottomsheet.dart';
import 'package:flutter_sharez/features/send/view/widgets/privacy_note_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/recently_shared_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/send_hero_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/server_info_box.dart';
import 'package:flutter_sharez/features/send/view/widgets/session_summary_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/shortcuts_hint_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/transfer_log_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/send_actions.dart';
import 'package:flutter_sharez/features/send/view/widgets/share_on_web.dart';
import 'package:flutter_sharez/features/send/controller/send_notifier_pod.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';
import 'package:flutter_sharez/shared/helper/global_helper.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';
import 'package:flutter_sharez/shared/widget/os_logo.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class StartedServerView extends ConsumerStatefulWidget {
  final ServerInfo serverInfo;
  const StartedServerView({super.key, required this.serverInfo});

  @override
  ConsumerState<StartedServerView> createState() => _StartedServerViewState();
}

class _StartedServerViewState extends ConsumerState<StartedServerView>
    with GlobalHelper {
  final Completer<bool> completerbool = Completer();

  Future<void> selectFiles() async {
    context.read<SelectedFilesCubit>().selectFiles(
      onError: (error) {
        showErrorSnack(
          child: Text(
            error,
            style: const TextStyle(fontWeight: FontWeight.normal),
          ),
        );
      },
    );
  }

  Future<void> selectFolder() async {
    context.read<SelectedFilesCubit>().selectFolder(
      onError: (error) {
        showErrorSnack(
          child: Text(
            error,
            style: const TextStyle(fontWeight: FontWeight.normal),
          ),
        );
      },
    );
  }

  Future<void> addClipboard() async {
    context.read<SelectedFilesCubit>().addClipboardContent(
      onError: (error) {
        showErrorSnack(
          child: Text(
            error,
            style: const TextStyle(fontWeight: FontWeight.normal),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width > 850;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await ref.read(autorouterProvider).navigate(
          StopServerActionDialogRoute(
            onYesClicked: () {},
          ),
        );
      },
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildActiveTransfers(theme),
                  _buildHeaderCard(theme, t, isWide),
                  const SizedBox(height: 12),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _buildQrCard(theme, t)),
                        const SizedBox(width: 12),
                        Expanded(flex: 3, child: _buildSecondaryActions()),
                      ],
                    )
                  else ...[
                    _buildQrCard(theme, t),
                    const SizedBox(height: 12),
                    _buildNearbyReceivers(theme),
                    const SizedBox(height: 12),
                    _buildSecondaryActions(),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(ShadThemeData theme, dynamic t, bool isWide) {
    return SendHeroCard(
      deviceName: widget.serverInfo.deviceName,
      isWide: isWide,
      onAddFiles: selectFiles,
      onAddFolder: selectFolder,
      onClipboard: addClipboard,
      onShowFiles: () {
        showShadSheet(
          context: context,
          side: ShadSheetSide.bottom,
          barrierColor: Colors.black.withValues(alpha: 0.4),
          builder: (context) => const FilesBottomsheetView(),
        );
      },
    );
  }

  Widget _buildQrCard(ShadThemeData theme, dynamic t) {
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            t.shareInfoMessage,
            style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
            overflow: TextOverflow.visible,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: QrImageView(
              data: 'fshare:${widget.serverInfo.ip}:${widget.serverInfo.port}',
              version: QrVersions.auto,
              size: 140,
              gapless: true,
              embeddedImage: const AssetImage(
                  'assets/images/logo/ic_launcher_adaptive_fore.png'),
              embeddedImageStyle: const QrEmbeddedImageStyle(size: Size(30, 30)),
              dataModuleStyle: const QrDataModuleStyle(color: Colors.black),
              eyeStyle: const QrEyeStyle(color: Colors.black),
            ),
          ),
          const SizedBox(height: 12),
          ShadButton.outline(
            width: double.infinity,
            size: ShadButtonSize.sm,
            onPressed: () async {
              showShadSheet(
                context: context,
                side: ShadSheetSide.bottom,
                barrierColor: Colors.black.withValues(alpha: 0.4),
                builder: (context) => ShareOnWebSheet(
                  serverInfo: widget.serverInfo,
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.globe, size: 14),
                const SizedBox(width: 6),
                Text(
                  t.shareOnWeb,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveTransfers(ShadThemeData theme) {
    return Consumer(
      builder: (context, ref, child) {
        final uploads = ref.watch(uploadProgressPod);
        if (uploads.isEmpty) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ShadCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(LucideIcons.upload,
                        size: 16, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      "Active Uploads",
                      style: theme.textTheme.small
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...uploads.values.map((info) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  info.fileName,
                                  style: theme.textTheme.small,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                "${FileSize.getSize(info.speed.toInt())}/s",
                                style: theme.textTheme.muted
                                    .copyWith(fontSize: 10),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ShadProgress(value: info.progress),
                        ],
                      ),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSecondaryActions() {
    return Column(
      children: [
        ServerInfoBox(serverInfo: widget.serverInfo),
        const SizedBox(height: 12),
        SendActions(serverInfo: widget.serverInfo),
        const SizedBox(height: 12),
        const SessionSummaryCard(),
        const SizedBox(height: 12),
        const TransferLogCard(),
        const SizedBox(height: 12),
        const RecentlySharedCard(),
        const SizedBox(height: 12),
        const PrivacyNoteCard(),
        const SizedBox(height: 12),
        const ShortcutsHintCard(),
      ],
    );
  }

  Widget _buildNearbyReceivers(ShadThemeData theme) {
    return Consumer(
      builder: (context, ref, child) {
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
                        "Nearby Recipients",
                        style: theme.textTheme.small
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...receivers.map((receiver) => Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          children: [
                            OSLogo(os: receiver.os),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(receiver.host,
                                      style: theme.textTheme.small),
                                  Text("${receiver.ip}:${receiver.port}",
                                      style: theme.textTheme.muted
                                          .copyWith(fontSize: 10)),
                                ],
                              ),
                            ),
                            ShadButton.outline(
                              size: ShadButtonSize.sm,
                              child: const Text("Push"),
                              onPressed: () {
                                ref
                                    .read(sendStateNotifierPod.notifier)
                                    .pushTo(receiver);
                              },
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            );
          },
          loadingWidget: () => const SizedBox.shrink(),
          errorWidget: (error, stackTrace) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ShadCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(LucideIcons.wifiOff,
                        size: 32, color: theme.colorScheme.destructive),
                    const SizedBox(height: 12),
                    Text(
                      "Discovery Error",
                      style: theme.textTheme.small
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Failed to start discovery. Please ensure Local Network permission is granted in System Settings.",
                      style: theme.textTheme.muted.copyWith(fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ShadButton.outline(
                      size: ShadButtonSize.sm,
                      child: const Text("Restart Discovery"),
                      onPressed: () {
                        context.read<ReceiverDiscoveryCubit>().restart();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
