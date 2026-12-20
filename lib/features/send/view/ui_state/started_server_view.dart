import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_sharez/features/send/view/widgets/files_bottomsheet.dart';
import 'package:flutter_sharez/features/send/view/widgets/send_hero_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/active_uploads_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/nearby_receivers_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/send_secondary_actions.dart';
import 'package:flutter_sharez/features/send/view/widgets/server_qr_card.dart';
import 'package:flutter_sharez/shared/helper/global_helper.dart';
import 'package:flutter_sharez/translation_pod.dart';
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
                  const ActiveUploadsCard(),
                  _buildHeaderCard(theme, t, isWide),
                  const SizedBox(height: 12),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: ServerQrCard(serverInfo: widget.serverInfo)),
                        const SizedBox(width: 12),
                        Expanded(flex: 3, child: SendSecondaryActions(serverInfo: widget.serverInfo)),
                      ],
                    )
                  else ...[
                    ServerQrCard(serverInfo: widget.serverInfo),
                    const SizedBox(height: 12),
                    const NearbyReceiversCard(),
                    const SizedBox(height: 12),
                    SendSecondaryActions(serverInfo: widget.serverInfo),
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
}
