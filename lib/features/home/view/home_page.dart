import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit_pod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';

import 'package:flutter_sharez/data/service/sender/sender_service_pod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/shared/widget/quvlox_mark.dart';
import 'package:flutter_sharez/features/home/view/widgets/bottom_nav_item.dart';
import 'package:flutter_sharez/features/home/view/widgets/drag_follower.dart';
import 'package:flutter_sharez/features/home/view/widgets/sidebar_item.dart';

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
    final t = ref.watch(translationsPod);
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
                _buildSidebar(context, tabsRouter, t, ref),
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
                _buildBottomNavigationBar(context, tabsRouter, t),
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

  Widget _buildSidebar(
      BuildContext context, TabsRouter tabsRouter, dynamic t, WidgetRef ref) {
    return Container(
      width: 260,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      color: ShadTheme.of(context).colorScheme.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const QuvloxMark(size: 26),
                const SizedBox(width: 10),
                Text(
                  'QUVLOX',
                  style: TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                    letterSpacing: 2.4,
                    color: QuvloxPalette.of(context).ink,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 1,
                  height: 14,
                  color: QuvloxPalette.of(context).hairline,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Quvlox Share',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontWeight: FontWeight.w500,
                      fontSize: 12.5,
                      color: QuvloxPalette.of(context).inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          SidebarItem(
            icon: LucideIcons.arrowUp,
            label: t.sendLbl,
            isSelected: tabsRouter.activeIndex == 0,
            onTap: () => tabsRouter.setActiveIndex(0),
          ),
          const SizedBox(height: 8),
          SidebarItem(
            icon: LucideIcons.arrowDown,
            label: t.receiveLbl,
            isSelected: tabsRouter.activeIndex == 1,
            onTap: () => tabsRouter.setActiveIndex(1),
          ),
          const Spacer(),
          SidebarItem(
            icon: LucideIcons.settings,
            label: t.settingsPage,
            isSelected: false,
            onTap: () => ref.read(autorouterProvider).push(const SettingsRoute()),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(
      BuildContext context, TabsRouter tabsRouter, dynamic t) {
    final theme = ShadTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.background,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, -2),
            blurRadius: 10,
          )
        ],
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.border,
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.paddingOf(context).bottom + 12,
        top: 12,
        left: 16,
        right: 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          BottomNavItem(
            icon: LucideIcons.arrowUp,
            label: t.sendLbl,
            isSelected: tabsRouter.activeIndex == 0,
            onTap: () => tabsRouter.setActiveIndex(0),
          ),
          BottomNavItem(
            icon: LucideIcons.arrowDown,
            label: t.receiveLbl,
            isSelected: tabsRouter.activeIndex == 1,
            onTap: () => tabsRouter.setActiveIndex(1),
          ),
        ],
      ),
    );
  }
}
