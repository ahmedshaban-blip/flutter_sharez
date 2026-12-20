import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The two desktop shortcuts worth knowing on the send screen.
class ShortcutsHintCard extends ConsumerWidget {
  const ShortcutsHintCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final palette = QuvloxPalette.of(context);

    Widget row(String label, String value) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            children: [
              Text(label, style: theme.textTheme.muted),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'JetBrainsMono',
                  fontSize: 11,
                  color: palette.ink,
                ),
              ),
            ],
          ),
        );

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(ref.watch(translationsPod).shortcutsTitle,
                  style: theme.textTheme.small
                      .copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              Text(
                'DESKTOP',
                style: theme.textTheme.small.copyWith(
                  fontSize: 9,
                  letterSpacing: 1.4,
                  color: palette.inkFaint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          row('Drop anywhere', 'Drag files in'),
          row('Paste clipboard', 'Ctrl + V'),
        ],
      ),
    );
  }
}
