import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';

import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

@RoutePage(
  deferredLoading: true,
)
class DeviceSharePage extends ConsumerWidget {
  final SenderModel senderModel;
  const DeviceSharePage({super.key, required this.senderModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DeviceShareView(
      senderModel: senderModel,
    );
  }
}

class DeviceShareView extends ConsumerWidget {
  final SenderModel senderModel;
  const DeviceShareView({super.key, required this.senderModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return AutoTabsRouter.tabBar(
      routes: [
        DeviceInfoTabRoute(senderModel: senderModel),
        SenderFilesTabRoute(senderModel: senderModel),
        const FileSelectorRoute(),
      ],
      builder: (context, child, tabsRouter) {
        final theme = ShadTheme.of(context);
        return Scaffold(
          backgroundColor: theme.colorScheme.background,
          appBar: AppBar(
            backgroundColor: theme.colorScheme.background,
            title: Text(
              senderModel.host,
              style: theme.textTheme.h4,
            ),
            elevation: 0,
            bottom: TabBar(
              controller: tabsRouter,
              indicatorColor: theme.colorScheme.primary,
              labelColor: theme.colorScheme.primary,
              unselectedLabelColor: theme.colorScheme.mutedForeground,
              tabs: [
                Tab(text: t.tabInfo, icon: const Icon(LucideIcons.info)),
                Tab(
                  text: t.tabRemoteFiles,
                  icon: const Icon(LucideIcons.download),
                ),
                Tab(text: t.tabMyFiles, icon: const Icon(LucideIcons.upload)),
              ],
            ),
          ),
          body: child,
        );
      },
    );
  }
}
