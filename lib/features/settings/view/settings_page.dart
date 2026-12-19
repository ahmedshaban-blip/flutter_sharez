import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/theme_segmented_btn/view/theme_segmented_btn.dart';
import 'package:flutter_sharez/shared/widget/app_locale_popup.dart';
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
                    onPressed: () => _showDeviceNameDialog(context, ref, deviceName),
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            t.themeAccent,
                            style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
                          ),
                          if (context.watch<ThemeCubit>().state.accent == AppThemeAccent.custom)
                            ShadButton.ghost(
                              onPressed: () => _showCustomColorPicker(context, ref),
                              child: Text(t.changeColor, style: TextStyle(fontSize: 12, color: theme.colorScheme.primary)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 54,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: AppThemeAccent.values.length,
                          separatorBuilder: (context, index) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final accentPreset = AppThemeAccent.values[index];
                            final currentThemeState = context.watch<ThemeCubit>().state.accentState;
                            final isSelected = currentThemeState.accent == accentPreset;
                            
                            // Use the actual color from the preset or the custom color if selected
                            final displayColor = accentPreset == AppThemeAccent.custom 
                              ? (currentThemeState.customColor ?? accentPreset.color)
                              : accentPreset.color;

                            return Tooltip(
                              message: accentPreset.name,
                              child: GestureDetector(
                                onTap: () {
                                  if (accentPreset == AppThemeAccent.custom) {
                                    _showCustomColorPicker(context, ref);
                                  } else {
                                    context.read<ThemeCubit>().selectAccent(accentPreset);
                                  }
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: displayColor,
                                    shape: BoxShape.circle,
                                    boxShadow: isSelected ? [
                                      BoxShadow(
                                        color: displayColor.withValues(alpha: 0.4),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      )
                                    ] : null,
                                    border: Border.all(
                                      color: isSelected ? Colors.white : Colors.transparent,
                                      width: 3,
                                    ),
                                  ),
                                  child: isSelected
                                      ? const Icon(Icons.check, color: Colors.white, size: 24)
                                      : (accentPreset == AppThemeAccent.custom ? const Icon(Icons.colorize, color: Colors.white, size: 20) : null),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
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

  void _showDeviceNameDialog(BuildContext context, WidgetRef ref, String currentName) {
    final t = ref.read(translationsPod);
    final controller = TextEditingController(text: currentName);
    showShadDialog(
      context: context,
      builder: (context) => ShadDialog(
        title: Text(t.editDeviceName),
        description: Text(t.editDeviceNameHint),
        actions: [
          ShadButton.outline(
            child: Text(t.cancel),
            onPressed: () => Navigator.pop(context),
          ),
          ShadButton(
            child: Text(t.save),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                context.read<SettingsCubit>().setDeviceName(controller.text);
                Navigator.pop(context);
              }
            },
          ),
        ],
        child: Container(
          width: 400,
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: ShadInput(
            controller: controller,
            placeholder: const Text('Enter device name'),
          ),
        ),
      ),
    );
  }

  void _showCustomColorPicker(BuildContext context, WidgetRef ref) {
    final t = ref.read(translationsPod);
    showShadDialog(
      context: context,
      builder: (context) => ShadDialog(
        title: Text(t.pickCustomColor),
        description: Text(t.pickCustomColorHint),
        actions: [
          ShadButton.outline(
            child: Text(t.cancel),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        child: Container(
          width: 400,
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              ...Colors.primaries.map((color) {
                return GestureDetector(
                  onTap: () {
                    context.read<ThemeCubit>().selectCustomColor(color);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
