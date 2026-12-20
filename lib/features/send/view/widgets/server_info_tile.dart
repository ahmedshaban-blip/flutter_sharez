import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// One labelled value in the portal card, with an optional copy button.
class ServerInfoTile extends StatelessWidget {
  const ServerInfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.copyText,
    this.copyMessage,
    this.customIcon,
    this.compact = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? copyText;
  final String? copyMessage;
  final Widget? customIcon;

  /// The small two-line form used in the grid under the device name.
  final bool compact;

  void _copy(BuildContext context) {
    Clipboard.setData(ClipboardData(text: copyText!));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(copyMessage ?? 'Copied')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final leading = customIcon ??
        Icon(
          icon,
          size: compact ? 16 : 18,
          color: theme.colorScheme.mutedForeground,
        );

    if (!compact) {
      return Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.small),
                Text(
                  value,
                  style: theme.textTheme.large
                      .copyWith(fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (copyText != null)
            ShadButton.ghost(
              padding: EdgeInsets.zero,
              width: 32,
              height: 32,
              onPressed: () => _copy(context),
              child: const Icon(LucideIcons.copy, size: 14),
            ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: theme.textTheme.small,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        value,
                        style: theme.textTheme.p.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (copyText != null) ...[
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => _copy(context),
                        child: Icon(
                          LucideIcons.copy,
                          size: 12,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
