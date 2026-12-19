import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/data/model/download_item.dart';
import 'package:flutter_sharez/features/downloads/view/widgets/download_file_icon.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// One row of the download history: name, size, date, and an open button
/// unless the list is in selection mode.
class DownloadTile extends StatelessWidget {
  const DownloadTile({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isSelectionMode,
    required this.onTap,
    required this.onLongPress,
    required this.onOpen,
  });

  final DownloadItem item;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return GestureDetector(
      onLongPress: onLongPress,
      onTap: onTap,
      child: ShadCard(
        padding: const EdgeInsets.all(16),
        backgroundColor:
            isSelected ? theme.colorScheme.primary.withValues(alpha: 0.1) : null,
        child: Row(
          children: [
            if (isSelectionMode)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 12),
                child: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                downloadIconFor(item),
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: theme.textTheme.large
                        .copyWith(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        FileSize.getSize(item.size),
                        style: theme.textTheme.muted.copyWith(fontSize: 12),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.mutedForeground
                              .withValues(alpha: 0.3),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('MMM dd, HH:mm').format(item.downloadDate),
                        style: theme.textTheme.muted.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (!isSelectionMode) ...[
              const SizedBox(width: 12),
              ShadButton.outline(
                size: ShadButtonSize.sm,
                onPressed: onOpen,
                child: const Icon(LucideIcons.externalLink, size: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
