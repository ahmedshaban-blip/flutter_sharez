import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/features/settings/view/widgets/settings_dialogs.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The row of thirteen accent swatches, with the custom colour entry first.
class AccentPicker extends ConsumerWidget {
  const AccentPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);
    final accentState = context.watch<ThemeCubit>().state.accentState;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                t.themeAccent,
                style:
                    theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
              ),
              if (accentState.accent == AppThemeAccent.custom)
                ShadButton.ghost(
                  onPressed: () => showCustomColorPicker(context, ref),
                  child: Text(
                    t.changeColor,
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.primary,
                    ),
                  ),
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
                final preset = AppThemeAccent.values[index];
                final isSelected = accentState.accent == preset;
                final displayColor = preset == AppThemeAccent.custom
                    ? (accentState.customColor ?? preset.color)
                    : preset.color;

                return Tooltip(
                  message: preset.name,
                  child: GestureDetector(
                    onTap: () {
                      if (preset == AppThemeAccent.custom) {
                        showCustomColorPicker(context, ref);
                      } else {
                        context.read<ThemeCubit>().selectAccent(preset);
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: displayColor,
                        shape: BoxShape.circle,
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: displayColor.withValues(alpha: 0.4),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                ),
                              ]
                            : null,
                        border: Border.all(
                          color: isSelected ? Colors.white : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white, size: 24)
                          : (preset == AppThemeAccent.custom
                              ? const Icon(Icons.colorize,
                                  color: Colors.white, size: 20)
                              : null),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
