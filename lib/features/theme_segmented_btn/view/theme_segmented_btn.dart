import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/core/theme/theme_state.dart';

/// Three-way light / dark / system switch, driven by [ThemeCubit].
class ThemeSegmentedBtn extends StatelessWidget {
  const ThemeSegmentedBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      buildWhen: (previous, next) => previous.mode != next.mode,
      builder: (context, state) => SegmentedButton<ThemeMode>(
        segments: const <ButtonSegment<ThemeMode>>[
          ButtonSegment<ThemeMode>(
            value: ThemeMode.light,
            icon: Icon(Icons.light_mode),
          ),
          ButtonSegment<ThemeMode>(
            value: ThemeMode.dark,
            icon: Icon(Icons.dark_mode),
          ),
          ButtonSegment<ThemeMode>(
            value: ThemeMode.system,
            icon: Icon(Icons.brightness_auto),
          ),
        ],
        selected: {state.mode},
        onSelectionChanged: (modes) =>
            context.read<ThemeCubit>().selectMode(modes.first),
      ),
    );
  }
}
