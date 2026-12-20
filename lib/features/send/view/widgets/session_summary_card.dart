import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// What this portal has served since it came up.
class SessionSummaryCard extends ConsumerWidget {
  const SessionSummaryCard({super.key});

  static String _clock(DateTime? at) {
    if (at == null) return '--:--';
    final h = at.hour.toString().padLeft(2, '0');
    final m = at.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final session = context.watch<TransferLogCubit>().state;
    final palette = QuvloxPalette.of(context);
    final theme = ShadTheme.of(context);

    Widget row(String label, String value) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Text(label, style: theme.textTheme.muted),
              const Spacer(),
              Text(
                value,
                style: theme.textTheme.small.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'JetBrainsMono',
                ),
              ),
            ],
          ),
        );

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(t.thisSession,
                  style: theme.textTheme.small
                      .copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              Row(children: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: palette.jade,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'LIVE',
                  style: theme.textTheme.small.copyWith(
                    fontSize: 9,
                    letterSpacing: 1.2,
                    color: palette.inkFaint,
                  ),
                ),
              ]),
            ],
          ),
          const SizedBox(height: 10),
          row('Started', _clock(session.startedAt)),
          row('Requests served', '${session.requests}'),
          row('Bytes served', FileSize.getSize(session.bytesServed)),
        ],
      ),
    );
  }
}
