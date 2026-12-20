import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/settings/view/widgets/appearance_card.dart';
import 'package:flutter_sharez/features/settings/view/widgets/device_identity_card.dart';
import 'package:flutter_sharez/features/settings/view/widgets/preferences_card.dart';
import 'package:flutter_sharez/features/settings/view/widgets/server_behavior_card.dart';
import 'package:flutter_sharez/features/settings/view/widgets/settings_section_header.dart';
import 'package:flutter_sharez/features/settings/view/widgets/storage_card.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: Text(t.settingsPage),
        backgroundColor: theme.colorScheme.background,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          SettingsSectionHeader(title: t.deviceIdentity),
          const SizedBox(height: 12),
          DeviceIdentityCard(deviceName: settings.deviceName),
          const SizedBox(height: 24),
          SettingsSectionHeader(title: t.serverBehavior),
          const SizedBox(height: 12),
          ServerBehaviorCard(isAutoStart: settings.autoStartServer),
          const SizedBox(height: 24),
          SettingsSectionHeader(title: t.storageSection),
          const SizedBox(height: 12),
          StorageCard(downloadPath: settings.downloadPath),
          const SizedBox(height: 24),
          SettingsSectionHeader(title: t.appearanceSection),
          const SizedBox(height: 12),
          const AppearanceCard(),
          const SizedBox(height: 24),
          SettingsSectionHeader(title: t.preferences),
          const SizedBox(height: 12),
          const PreferencesCard(),
        ],
      ),
    );
  }
}
