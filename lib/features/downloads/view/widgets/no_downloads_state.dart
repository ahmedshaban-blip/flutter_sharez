import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shown when nothing has been downloaded yet.
class NoDownloadsState extends ConsumerWidget {
  const NoDownloadsState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              LucideIcons.download,
              size: 48,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            t.noDownloadsYet,
            style: theme.textTheme.h3.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(t.noDownloadsHint, style: theme.textTheme.muted),
        ],
      ),
    );
  }
}
