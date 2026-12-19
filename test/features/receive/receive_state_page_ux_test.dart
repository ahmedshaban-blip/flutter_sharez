import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/features/receive/view/receive_state_page.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// A receive cubit whose scan never answers, so the page stays on loading.
ReceiveServersCubit loadingCubit() =>
    ReceiveServersCubit(scan: () => const Stream<List<SenderModel>>.empty());

/// A receive cubit whose scan answers with the given devices.
ReceiveServersCubit cubitWith(List<SenderModel> devices) =>
    ReceiveServersCubit(scan: () => Stream.value(devices));

void main() {
  group('ReceiveStatePage UX Tests', () {
    testWidgets('Loading state shows scanning text', (tester) async {
      final t = AppLocale.en.buildSync();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [translationsPod.overrideWith((ref) => t)],
          child: BlocProvider<ReceiveServersCubit>.value(
            value: loadingCubit(),
            child: ShadApp(home: const ReceiveStatePage()),
          ),
        ),
      );

      expect(find.text(t.scanningNetwork), findsOneWidget);
      expect(find.text("Looking for nearby devices..."), findsOneWidget);
    });

    testWidgets('Empty state shows no devices text', (tester) async {
      final t = AppLocale.en.buildSync();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [translationsPod.overrideWith((ref) => t)],
          child: BlocProvider<ReceiveServersCubit>.value(
            value: cubitWith(const []),
            child: ShadApp(home: const ReceiveStatePage()),
          ),
        ),
      );

      await tester.pump();

      expect(find.text(t.noDevicesinNetwork), findsOneWidget);
    });
  });
}
