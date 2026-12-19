import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The last files this device served, newest first.
class RecentlySharedCard extends ConsumerWidget {
  const RecentlySharedCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = context.watch<SharedHistoryCubit>().state;
    final palette = QuvloxPalette.of(context);
    final theme = ShadTheme.of(context);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Recently shared',
                style: theme.textTheme.small.copyWith(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                'THIS SESSION',
                style: theme.textTheme.small.copyWith(
                  fontSize: 9,
                  letterSpacing: 1.4,
                  color: palette.inkFaint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (history.isEmpty)
            Text(
              'Nothing shared from this device yet.',
              style: theme.textTheme.muted,
            )
          else
            ...history.take(3).map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(LucideIcons.file, size: 14, color: palette.petrol),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.name,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.small,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          FileSize.getSize(item.size),
                          style: theme.textTheme.muted.copyWith(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
