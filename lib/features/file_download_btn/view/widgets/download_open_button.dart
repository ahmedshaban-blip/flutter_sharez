import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The button that opens a finished download.
class DownloadOpenButton extends ConsumerWidget {
  const DownloadOpenButton({super.key, required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadButton(
      onPressed: onOpen,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsetsDirectional.only(end: 8),
            child: Icon(LucideIcons.check, size: 16),
          ),
          Text(t.openAction),
        ],
      ),
    );
  }
}
