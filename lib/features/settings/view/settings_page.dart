import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/theme_segmented_btn/view/theme_segmented_btn.dart';
import 'package:flutter_sharez/shared/widget/app_locale_popup.dart';
import 'package:flutter_sharez/features/settings/view/widgets/accent_picker.dart';
import 'package:flutter_sharez/features/settings/view/widgets/settings_dialogs.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:file_picker/file_picker.dart';

@RoutePage(
  deferredLoading: true,
)
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    final settings = context.watch<SettingsCubit>().state;
    final deviceName = settings.deviceName;
    final isAutoStart = settings.autoStartServer;
    final downloadPath = settings.downloadPath;

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: Text(t.settingsPage),
        backgroundColor: theme.colorScheme.background,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          _buildSectionHeader(context, t.deviceIdentity),
          const SizedBox(height: 12),
          ShadCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(LucideIcons.smartphone),
                  title: Text(t.deviceNameLabel),
                  subtitle: Text(deviceName.isEmpty ? t.deviceNameHint : deviceName),
                  trailing: ShadButton.ghost(
                    onPressed: () => showDeviceNameDialog(context, ref, deviceName),
                    child: Icon(LucideIcons.pencil, size: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader(context, t.serverBehavior),
          const SizedBox(height: 12),
          ShadCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  secondary: Icon(LucideIcons.zap),
                  title: Text(t.autoStartServer),
                  subtitle: Text(t.autoStartServerHint),
                  value: isAutoStart,
                  onChanged: (v) => context.read<SettingsCubit>().setAutoStartServer(v),
                  activeTrackColor: theme.colorScheme.primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader(context, t.storageSection),
          const SizedBox(height: 12),
          ShadCard(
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
          ),
          const SizedBox(height: 24),
          _buildSectionHeader(context, t.appearanceSection),
          const SizedBox(height: 12),
          ShadCard(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(LucideIcons.palette),
                  title: Text(t.themeMode),
                  trailing: const ThemeSegmentedBtn(),
                ),
                const Divider(),
                const AccentPicker(),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader(context, t.preferences),
          const SizedBox(height: 12),
          ShadCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(LucideIcons.languages),
                  title: Text(t.changeLanguage),
                  trailing: const AppLocalePopUp(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Text(
        title.toUpperCase(),
        style: ShadTheme.of(context).textTheme.small.copyWith(
              fontWeight: FontWeight.bold,
              color: ShadTheme.of(context).colorScheme.mutedForeground,
              letterSpacing: 1.2,
            ),
      ),
    );
  }
}
