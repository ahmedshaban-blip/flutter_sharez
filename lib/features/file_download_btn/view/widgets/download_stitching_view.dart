import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shown while the finished chunks are stitched into one file.
class DownloadStitchingView extends StatelessWidget {
  const DownloadStitchingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: 8),
        Text(
          'Stitching...',
          style: ShadTheme.of(context).textTheme.muted.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}
