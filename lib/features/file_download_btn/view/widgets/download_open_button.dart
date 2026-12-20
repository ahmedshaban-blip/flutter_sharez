import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that opens a finished download.
class DownloadOpenButton extends StatelessWidget {
  const DownloadOpenButton({super.key, required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return ShadButton(
      onPressed: onOpen,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 8),
            child: Icon(LucideIcons.check, size: 16),
          ),
          Text('Open'),
        ],
      ),
    );
  }
}
