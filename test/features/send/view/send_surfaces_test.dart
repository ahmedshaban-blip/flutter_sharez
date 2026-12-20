import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:flutter_sharez/features/send/view/widgets/privacy_note_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/recently_shared_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/session_summary_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/shortcuts_hint_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/transfer_log_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../helpers/memory_storage.dart';

/// The five surfaces added for the identity, each rendered on its own.
void main() {
  Widget host(Widget card) => ProviderScope(
        overrides: [
          appStorageProvider.overrideWithValue(MemoryStorage()),
          translationsPod.overrideWith((ref) => AppLocale.en.buildSync()),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<TransferLogCubit>(create: (_) => TransferLogCubit()),
            BlocProvider<SharedHistoryCubit>(
              create: (_) => SharedHistoryCubit(MemoryStorage()),
            ),
          ],
          child: ShadApp(
          theme: ShadThemeData(
            brightness: Brightness.light,
            colorScheme: ShadSlateColorScheme.light(),
          ),
            home: Scaffold(
              body: Padding(padding: const EdgeInsets.all(16), child: card),
            ),
          ),
        ),
      );

  testWidgets('session summary shows an empty live session', (tester) async {
    await tester.pumpWidget(host(const SessionSummaryCard()));
    expect(find.text('This session'), findsOneWidget);
    expect(find.text('LIVE'), findsOneWidget);
    expect(find.text('--:--'), findsOneWidget);
  });

  testWidgets('transfer log explains an empty session', (tester) async {
    await tester.pumpWidget(host(const TransferLogCard()));
    expect(find.text('Transfer log'), findsOneWidget);
    expect(find.text('No requests yet.'), findsOneWidget);
  });

  testWidgets('recently shared explains an empty history', (tester) async {
    await tester.pumpWidget(host(const RecentlySharedCard()));
    expect(find.text('Recently shared'), findsOneWidget);
    expect(find.text('Nothing shared from this device yet.'), findsOneWidget);
  });

  testWidgets('privacy note names the rule', (tester) async {
    await tester.pumpWidget(host(const PrivacyNoteCard()));
    expect(find.text('Privacy'), findsOneWidget);
    expect(find.textContaining('Anyone on this Wi-Fi'), findsOneWidget);
  });

  testWidgets('shortcuts lists the two desktop shortcuts', (tester) async {
    await tester.pumpWidget(host(const ShortcutsHintCard()));
    expect(find.text('Shortcuts'), findsOneWidget);
    expect(find.text('Ctrl + V'), findsOneWidget);
    expect(find.text('Drag files in'), findsOneWidget);
  });
}
