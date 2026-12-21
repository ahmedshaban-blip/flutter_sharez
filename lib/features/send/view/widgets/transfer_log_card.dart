import 'package:flutter/material.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The last few requests the portal answered, newest first.
class TransferLogCard extends ConsumerWidget {
  const TransferLogCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final session = context.watch<TransferLogCubit>().state;
    final palette = QuvloxPalette.of(context);
    final theme = ShadTheme.of(context);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(t.transferLog,
                  style: theme.textTheme.small
                      .copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              Text(
                t.thisSession.toUpperCase(),
                style: theme.textTheme.small.copyWith(
                  fontSize: 9,
                  letterSpacing: 1.4,
                  color: palette.inkFaint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (session.entries.isEmpty)
            Text(t.noRequestsYet, style: theme.textTheme.muted)
          else
            ...session.entries.take(4).map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '${entry.clock}  ${entry.method}  ${entry.file}  ${entry.status}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'JetBrainsMono',
                        fontSize: 10.5,
                        color: palette.inkMuted,
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
