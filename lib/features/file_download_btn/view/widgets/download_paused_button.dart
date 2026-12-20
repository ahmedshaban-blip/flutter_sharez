import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that resumes a paused download, with how far it got.
class DownloadPausedButton extends ConsumerWidget {
  const DownloadPausedButton({
    super.key,
    required this.percent,
    required this.onResume,
  });

  final int percent;
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadButton(
      onPressed: onResume,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsetsDirectional.only(end: 8),
            child: Icon(LucideIcons.play, size: 16),
          ),
          Text(t.pausedPercent(percent: percent)),
        ],
      ),
    );
  }
}
