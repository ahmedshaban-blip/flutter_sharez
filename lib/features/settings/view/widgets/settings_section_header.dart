import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The small uppercase label that opens each group of settings.
class SettingsSectionHeader extends StatelessWidget {
  const SettingsSectionHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.small.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.mutedForeground,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
