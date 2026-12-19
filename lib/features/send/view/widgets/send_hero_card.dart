import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';

/// The Quvlox hero on the send screen: the petrol to jade gradient, a mono
/// kicker, the display line and the actions.
class SendHeroCard extends ConsumerWidget {
  const SendHeroCard({
    super.key,
    required this.deviceName,
    required this.isWide,
    required this.onAddFiles,
    required this.onAddFolder,
    required this.onClipboard,
    required this.onShowFiles,
  });

  final String deviceName;
  final bool isWide;
  final VoidCallback onAddFiles;
  final VoidCallback onAddFolder;
  final VoidCallback onClipboard;
  final VoidCallback onShowFiles;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = QuvloxPalette.of(context);
    final files = context.watch<SelectedFilesCubit>().state;
    final isEmpty = files.isEmpty;
    final totalBytes = files.fold<int>(0, (sum, f) => sum + f.file.size);

    final kicker = isEmpty
        ? 'READY · LOCAL NETWORK ONLY'
        : 'PORTAL LIVE · ${files.length} FILES · ${FileSize.getSize(totalBytes)}';
    final headline = isEmpty ? 'Your laptop is the server.' : 'Sharing ${files.length} files.';
    final body = isEmpty
        ? 'Drop a file and any device on this Wi-Fi can pull it straight from this '
            'machine. Nothing is uploaded anywhere.'
        : '$deviceName is serving them on this network.';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isWide ? 24 : 18),
      decoration: BoxDecoration(
        gradient: palette.heroGradient,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: palette.onHero,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                kicker,
                style: TextStyle(
                  fontFamily: 'JetBrainsMono',
                  fontSize: 9,
                  letterSpacing: 1.44,
                  fontWeight: FontWeight.w500,
                  color: palette.onHero.withValues(alpha: 0.76),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            headline,
            style: TextStyle(
              fontFamily: 'SpaceGrotesk',
              fontSize: isWide ? 29 : 23,
              height: 1.06,
              letterSpacing: -0.9,
              fontWeight: FontWeight.w600,
              color: palette.onHero,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 13,
              height: 1.55,
              color: palette.onHero.withValues(alpha: 0.76),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: onAddFiles,
                icon: const Icon(Icons.add, size: 18),
                label: Text(isEmpty ? 'Add files' : 'Add more'),
                style: FilledButton.styleFrom(
                  backgroundColor: palette.coral,
                  foregroundColor: QuvloxPalette.onColour(palette.coral),
                ),
              ),
              _HeroGhostButton(
                label: 'Add folder',
                icon: Icons.create_new_folder_outlined,
                onPressed: onAddFolder,
              ),
              _HeroGhostButton(
                label: 'Clipboard',
                icon: Icons.content_paste,
                onPressed: onClipboard,
              ),
              if (!isEmpty)
                _HeroGhostButton(
                  label: 'Show files',
                  icon: Icons.list_alt,
                  onPressed: onShowFiles,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroGhostButton extends StatelessWidget {
  const _HeroGhostButton({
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
