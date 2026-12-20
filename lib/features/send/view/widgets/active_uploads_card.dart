import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/service/sender/transfer_progress_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The uploads in flight, each with its speed and a progress bar. Renders
/// nothing when the portal is idle.
class ActiveUploadsCard extends ConsumerWidget {
  const ActiveUploadsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final t = ref.watch(translationsPod);
    final uploads = ref.watch(uploadProgressPod);
    if (uploads.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: ShadCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(LucideIcons.upload,
                    size: 16, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  t.activeUploads,
                  style:
                      theme.textTheme.small.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...uploads.values.map(
              (info) => Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            info.fileName,
                            style: theme.textTheme.small,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          '${FileSize.getSize(info.speed.toInt())}/s',
                          style: theme.textTheme.muted.copyWith(fontSize: 10),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ShadProgress(value: info.progress),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
