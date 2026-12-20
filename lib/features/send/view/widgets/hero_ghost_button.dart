import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// A quiet secondary action on the hero card.
class HeroGhostButton extends StatelessWidget {
  const HeroGhostButton({
    super.key,

    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = QuvloxPalette.of(context);
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: palette.onHero,
        side: BorderSide(color: palette.onHero.withValues(alpha: 0.32)),
        backgroundColor: palette.onHero.withValues(alpha: 0.12),
        textStyle: const TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
