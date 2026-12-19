import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Asks for a new device name and saves it when it is not empty.
void showDeviceNameDialog(
  BuildContext context,
  WidgetRef ref,
  String currentName,
) {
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

/// Lets the user pick a colour for the custom accent.
void showCustomColorPicker(BuildContext context, WidgetRef ref) {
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
            ...Colors.primaries.map(
              (color) => GestureDetector(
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
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
