import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that starts a download.
class DownloadIdleButton extends StatelessWidget {
  const DownloadIdleButton({super.key, required this.onDownload});

  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    return ShadButton.outline(
      onPressed: onDownload,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 8),
            child: Icon(LucideIcons.download, size: 16),
          ),
          Text('Download'),
        ],
      ),
    );
  }
}
