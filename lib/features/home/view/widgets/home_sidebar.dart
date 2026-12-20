import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/features/home/view/widgets/sidebar_item.dart';
import 'package:flutter_sharez/shared/widget/quvlox_mark.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The desktop rail: the brand lockup, the two tabs and settings.
class HomeSidebar extends ConsumerWidget {
  const HomeSidebar({super.key, required this.tabsRouter});

  final TabsRouter tabsRouter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final palette = QuvloxPalette.of(context);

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
                    color: palette.ink,
                  ),
                ),
                const SizedBox(width: 10),
                Container(width: 1, height: 14, color: palette.hairline),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Quvlox Share',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontWeight: FontWeight.w500,
                      fontSize: 12.5,
                      color: palette.inkMuted,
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
}
