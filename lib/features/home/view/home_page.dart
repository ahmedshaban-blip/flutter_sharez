import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';

import 'package:flutter_sharez/data/service/sender/sender_service_pod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit_pod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/home/view/widgets/drag_follower.dart';
import 'package:flutter_sharez/features/home/view/widgets/home_bottom_bar.dart';
import 'package:flutter_sharez/features/home/view/widgets/home_sidebar.dart';

import 'package:flutter_sharez/features/send/controller/send_cubit.dart';

@RoutePage(
  deferredLoading: true,
)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        SendRoute(),
        ReceiveRoute(),
      ],
      builder: (context, child) {
        return _HomeContent(child: child);
      },
    );
  }
}

class _HomeContent extends ConsumerStatefulWidget {
  final Widget child;
  const _HomeContent({required this.child});

  @override
  ConsumerState<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends ConsumerState<_HomeContent> {
  bool _dragging = false;
  Offset? _dragPosition;

  @override
  Widget build(BuildContext context) {
    context.watch<SendCubit>();

    // Auto-start logic
    ref.listen(selectedFilesStreamProvider, (previous, next) {
      final isAutoStart = context.read<SettingsCubit>().state.autoStartServer;
      if ((next.value ?? const []).isNotEmpty && isAutoStart) {
        final tabsRouter = AutoTabsRouter.of(context);
        if (tabsRouter.activeIndex != 0) {
          tabsRouter.setActiveIndex(0);
        }
      }
    });

    ref.listen(
      updateStreamProvider,
      (previous, next) {
        final available = next.value?.value;
        if (available != null) {
          ref
              .read(autorouterProvider)
              .navigate(ChangelogRoute(updateModel: available));
        }
      },
    );

    final tabsRouter = AutoTabsRouter.of(context);
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(MOBILE);

    final content = isDesktop
        ? Scaffold(
            backgroundColor: ShadTheme.of(context).colorScheme.background,
            body: Row(
              children: [
                HomeSidebar(tabsRouter: tabsRouter),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: ShadTheme.of(context).colorScheme.border,
                ),
                Expanded(child: widget.child),
              ],
            ),
          )
        : Scaffold(
            backgroundColor: ShadTheme.of(context).colorScheme.background,
            body: widget.child,
            bottomNavigationBar:
                HomeBottomBar(tabsRouter: tabsRouter),
          );

    return DropTarget(
      onDragEntered: (details) {
        setState(() {
          _dragging = true;
          _dragPosition = details.localPosition;
        });
      },
      onDragExited: (details) {
        setState(() {
          _dragging = false;
          _dragPosition = null;
        });
      },
      onDragUpdated: (details) {
        setState(() {
          _dragPosition = details.localPosition;
        });
      },
      onDragDone: (details) async {
        setState(() => _dragging = false);
        final List<PlatformFile> platformFiles = [];
        for (final xFile in details.files) {
          final size = await xFile.length();
          platformFiles.add(
            PlatformFile(
              path: xFile.path,
              name: xFile.name,
              size: size,
            ),
          );
        }
        if (platformFiles.isNotEmpty) {
          ref.read(selectedFilesCubitProvider).addFiles(platformFiles);
        }
      },
      child: Stack(
        children: [
          content,
          if (_dragging && _dragPosition != null)
            DragFollower(position: _dragPosition!),
        ],
      ),
    );
  }
}
