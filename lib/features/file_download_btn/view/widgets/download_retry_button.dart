import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that starts a failed download over, with the reason on hover.
class DownloadRetryButton extends ConsumerWidget {
  const DownloadRetryButton({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;
  final String? message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadTooltip(
      builder: (context) => Text(message ?? 'Unknown error'),
      child: ShadButton.destructive(
        onPressed: onRetry,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsetsDirectional.only(end: 8),
              child: Icon(LucideIcons.refreshCw, size: 16),
            ),
            Text(t.retry),
          ],
        ),
      ),
    );
  }
}
