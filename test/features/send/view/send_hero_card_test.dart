import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_sharez/features/send/view/widgets/send_hero_card.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget harness() => ProviderScope(
        child: BlocProvider<SelectedFilesCubit>(
          create: (_) => SelectedFilesCubit(),
          child: MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: SendHeroCard(
                deviceName: 'Ahmed-Laptop',
                isWide: true,
                onAddFiles: () {},
                onAddFolder: () {},
                onClipboard: () {},
                onShowFiles: () {},
              ),
            ),
          ),
        ),
        ),
      );

  testWidgets('empty state invites the first file', (tester) async {
    await tester.pumpWidget(harness());
    expect(find.text('Your laptop is the server.'), findsOneWidget);
    expect(find.text('READY · LOCAL NETWORK ONLY'), findsOneWidget);
    expect(find.text('Add files'), findsOneWidget);
    expect(find.text('Show files'), findsNothing);
  });
}
