import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/settings/view/widgets/settings_dialogs.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The name this device shares under, editable in place.
class DeviceIdentityCard extends ConsumerWidget {
  const DeviceIdentityCard({super.key, required this.deviceName});

  final String deviceName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ShadCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: Icon(LucideIcons.smartphone),
            title: Text(t.deviceNameLabel),
            subtitle:
                Text(deviceName.isEmpty ? t.deviceNameHint : deviceName),
            trailing: ShadButton.ghost(
              onPressed: () =>
                  showDeviceNameDialog(context, ref, deviceName),
              child: Icon(LucideIcons.pencil, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}
