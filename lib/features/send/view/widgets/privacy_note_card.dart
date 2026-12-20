import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Says plainly who can reach the portal while it is up.
class PrivacyNoteCard extends ConsumerWidget {
  const PrivacyNoteCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final palette = QuvloxPalette.of(context);
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(ref.watch(translationsPod).privacyTitle,
                  style: theme.textTheme.small
                      .copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              Text(
                'NO CLOUD',
                style: theme.textTheme.small.copyWith(
                  fontSize: 9,
                  letterSpacing: 1.4,
                  color: palette.inkFaint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Anyone on this Wi-Fi can open the address while the portal is up. '
            'Stopping the server closes it immediately.',
            style: theme.textTheme.muted,
          ),
        ],
      ),
    );
  }
}
