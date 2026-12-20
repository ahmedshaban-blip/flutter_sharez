import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shown while the finished chunks are stitched into one file.
class DownloadStitchingView extends ConsumerWidget {
  const DownloadStitchingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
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
          t.stitching,
          style: ShadTheme.of(context).textTheme.muted.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}
