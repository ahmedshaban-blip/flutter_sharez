import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/features/theme_segmented_btn/view/theme_segmented_btn.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/memory_storage.dart';

void main() {
  late ThemeCubit cubit;

  setUp(() => cubit = ThemeCubit(MemoryStorage()));
  tearDown(() => cubit.close());

  Future<void> pumpButton(WidgetTester tester) => tester.pumpWidget(
        ProviderScope(
          child: BlocProvider<ThemeCubit>.value(
            value: cubit,
            child: const MaterialApp(
              home: Scaffold(body: Center(child: ThemeSegmentedBtn())),
            ),
          ),
        ),
      );

  testWidgets('renders the three modes', (tester) async {
    await pumpButton(tester);
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    expect(find.byIcon(Icons.brightness_auto), findsOneWidget);
  });

  testWidgets('the control reflects the mode the cubit holds', (tester) async {
    await pumpButton(tester);
    cubit.selectMode(ThemeMode.dark);
    await tester.pumpAndSettle();
    expect(cubit.state.mode, ThemeMode.dark);
    final button = tester.widget<SegmentedButton<ThemeMode>>(
      find.byType(SegmentedButton<ThemeMode>),
    );
    expect(button.selected, {ThemeMode.dark});
  });

  testWidgets('tapping a segment changes the mode', (tester) async {
    await pumpButton(tester);
    expect(cubit.state.mode, isNot(ThemeMode.dark));
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();
    expect(cubit.state.mode, ThemeMode.dark);
  });

  testWidgets('tapping back to light changes the mode again', (tester) async {
    await pumpButton(tester);
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.light_mode));
    await tester.pumpAndSettle();
    expect(cubit.state.mode, ThemeMode.light);
  });
}
