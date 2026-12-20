import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Whether the share server comes up with the app.
class ServerBehaviorCard extends ConsumerWidget {
  const ServerBehaviorCard({super.key, required this.isAutoStart});

  final bool isAutoStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    return ShadCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SwitchListTile.adaptive(
            secondary: Icon(LucideIcons.zap),
            title: Text(t.autoStartServer),
            subtitle: Text(t.autoStartServerHint),
            value: isAutoStart,
            onChanged: (v) =>
                context.read<SettingsCubit>().setAutoStartServer(v),
            activeTrackColor: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
