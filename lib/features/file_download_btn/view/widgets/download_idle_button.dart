import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that starts a download.
class DownloadIdleButton extends ConsumerWidget {
  const DownloadIdleButton({super.key, required this.onDownload});

  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadButton.outline(
      onPressed: onDownload,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsetsDirectional.only(end: 8),
            child: Icon(LucideIcons.download, size: 16),
          ),
          Text(t.downloadAction),
        ],
      ),
    );
  }
}
