import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that starts a failed download over, with the reason on hover.
class DownloadRetryButton extends StatelessWidget {
  const DownloadRetryButton({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return ShadTooltip(
      builder: (context) => Text(message ?? 'Unknown error'),
      child: ShadButton.destructive(
        onPressed: onRetry,
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: 8),
              child: Icon(LucideIcons.refreshCw, size: 16),
            ),
            Text('Retry'),
          ],
        ),
      ),
    );
  }
}
