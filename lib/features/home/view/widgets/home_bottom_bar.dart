import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/home/view/widgets/bottom_nav_item.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The phone bottom bar: send and receive.
class HomeBottomBar extends ConsumerWidget {
  const HomeBottomBar({super.key, required this.tabsRouter});

  final TabsRouter tabsRouter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.background,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, -2),
            blurRadius: 10,
          ),
        ],
        border: Border(top: BorderSide(color: theme.colorScheme.border)),
      ),
      padding: EdgeInsetsDirectional.only(
        bottom: MediaQuery.paddingOf(context).bottom + 12,
        top: 12,
        start: 16,
        end: 16,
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
