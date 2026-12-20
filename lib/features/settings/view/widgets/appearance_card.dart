import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/settings/view/widgets/accent_picker.dart';
import 'package:flutter_sharez/features/theme_segmented_btn/view/theme_segmented_btn.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Light, dark or system, and the accent that goes with it.
class AppearanceCard extends ConsumerWidget {
  const AppearanceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadCard(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(LucideIcons.palette),
            title: Text(t.themeMode),
            trailing: const ThemeSegmentedBtn(),
          ),
          const Divider(),
          const AccentPicker(),
        ],
      ),
    );
  }
}
