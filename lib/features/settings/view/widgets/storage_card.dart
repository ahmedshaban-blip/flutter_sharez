import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Where received files land, and the picker that changes it.
class StorageCard extends ConsumerWidget {
  const StorageCard({super.key, required this.downloadPath});

  final String? downloadPath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(LucideIcons.folder),
            title: Text(t.downloadLocation),
            subtitle: Text(
              downloadPath ?? t.systemDefault,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: ShadButton.ghost(
              onPressed: () async {
                final settingsCubit = context.read<SettingsCubit>();
                final path = await FilePicker.platform.getDirectoryPath();
                if (path != null) {
                  settingsCubit.setDownloadPath(path);
                }
              },
              child: const Icon(LucideIcons.pencil, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}
