import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The floating hint that follows the pointer while files are dragged in.
class DragFollower extends StatelessWidget {
  final Offset position;
  const DragFollower({super.key, required this.position});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            // Background dim
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: 1.0,
              child: Container(
                color: theme.colorScheme.primary.withValues(alpha: 0.05),
              ),
            ),
            // Floating Indicator
            AnimatedPositioned(
              duration: const Duration(milliseconds: 50),
              left: position.dx - 100,
              top: position.dy - 60,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.primary,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.2),
                      blurRadius: 15,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.copyPlus,
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Drop to Share",
                      style: theme.textTheme.p.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Full Screen Border Glow
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.3),
                  width: 4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
