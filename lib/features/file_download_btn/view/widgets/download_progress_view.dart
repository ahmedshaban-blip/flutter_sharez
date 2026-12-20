import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// A running download: speed, a pause button, the bar and the time left.
class DownloadProgressView extends StatelessWidget {
  const DownloadProgressView({
    super.key,
    required this.speed,
    required this.progress,
    required this.remaining,
    required this.onPause,
  });

  final String speed;
  final double progress;
  final String remaining;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(speed, style: theme.textTheme.muted.copyWith(fontSize: 12)),
            const SizedBox(width: 12),
            ShadButton.ghost(
              size: ShadButtonSize.sm,
              width: 32,
              height: 32,
              onPressed: onPause,
              child: const Icon(LucideIcons.pause, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(width: 120, child: ShadProgress(value: progress)),
        const SizedBox(height: 4),
        Text(remaining, style: theme.textTheme.muted.copyWith(fontSize: 10)),
      ],
    );
  }
}
