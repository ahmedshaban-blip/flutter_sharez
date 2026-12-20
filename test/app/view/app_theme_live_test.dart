import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/app_theme_pod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/features/settings/view/settings_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../helpers/pump_full_app.dart';

/// The theme has to come from the cubit's state on the frame it changes, not
/// from a value read once at startup.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('choosing dark in settings repaints the app without a restart',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final app = await pumpFullApp(tester);

    expect(tester.widget<ShadApp>(find.byType(ShadApp)).themeMode,
        ThemeMode.system);

    await app.tap(find.byIcon(LucideIcons.settings).first);
    expect(find.byType(SettingsPage), findsOneWidget);

    await app.tap(find.byIcon(Icons.dark_mode));
    await tester.pump();

    expect(tester.widget<ShadApp>(find.byType(ShadApp)).themeMode,
        ThemeMode.dark);
    expect(app.storage.values[ThemeCubit.modeKey], ThemeMode.dark.name);
  });

  testWidgets('choosing an accent repaints both themes without a restart',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final app = await pumpFullApp(tester);

    await app.tap(find.byIcon(LucideIcons.settings).first);
    final swatch = find.descendant(
      of: find.byTooltip(AppThemeAccent.forest.name),
      matching: find.byType(AnimatedContainer),
    );
    expect(swatch, findsOneWidget);

    await app.tap(swatch);

    final shad = tester.widget<ShadApp>(find.byType(ShadApp));
    expect(shad.theme?.colorScheme.primary, AppThemeAccent.forest.color);
    expect(shad.darkTheme?.colorScheme.primary, AppThemeAccent.forest.color);
    expect(app.storage.values[ThemeCubit.accentKey], AppThemeAccent.forest.id);
  });

  testWidgets('the choice survives a restart', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final app = await pumpFullApp(tester);

    app.themeCubit.selectMode(ThemeMode.dark);
    app.themeCubit.selectAccent(AppThemeAccent.ocean);
    await tester.pump();

    final restarted = ThemeCubit(app.storage);
    expect(restarted.state.mode, ThemeMode.dark);
    expect(restarted.state.accent, AppThemeAccent.ocean);
    await restarted.close();
  });

  testWidgets('light and dark both take the chosen accent', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final app = await pumpFullApp(tester);

    app.themeCubit.selectAccent(AppThemeAccent.gold);
    app.themeCubit.selectMode(ThemeMode.light);
    await tester.pump();

    final light = tester.widget<ShadApp>(find.byType(ShadApp));
    expect(light.theme?.brightness, Brightness.light);
    expect(light.theme?.colorScheme.primary, AppThemeAccent.gold.color);

    app.themeCubit.selectMode(ThemeMode.dark);
    await tester.pump();

    final dark = tester.widget<ShadApp>(find.byType(ShadApp));
    expect(dark.themeMode, ThemeMode.dark);
    expect(dark.darkTheme?.brightness, Brightness.dark);
    expect(dark.darkTheme?.colorScheme.primary, AppThemeAccent.gold.color);
  });
}
