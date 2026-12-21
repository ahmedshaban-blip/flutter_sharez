import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';
import 'package:flutter_sharez/shared/widget/connection_status_banner.dart';
import 'package:flutter_test/flutter_test.dart';

const _wifi = LocalAddress(address: '192.168.1.24', interfaceName: 'Wi-Fi');
const _wsl = LocalAddress(
  address: '172.18.64.1',
  interfaceName: 'vEthernet (WSL (Hyper-V firewall))',
);

Future<LanStatusCubit> _pump(
  WidgetTester tester,
  List<LocalAddress> addresses, {
  bool settle = true,
}) async {
  final cubit = LanStatusCubit(
    read: () async => addresses,
    interval: Duration.zero,
  );
  addTearDown(cubit.close);
  if (settle) await cubit.refresh();
  await tester.pumpWidget(
    ProviderScope(
      child: BlocProvider<LanStatusCubit>.value(
        value: cubit,
        child: const MaterialApp(
          home: Scaffold(body: ConnectionStatusBanner()),
        ),
      ),
    ),
  );
  await tester.pump();
  return cubit;
}

void main() {
  group('ConnectionStatusBanner', () {
    testWidgets('says nothing while this device has a Wi-Fi address',
        (tester) async {
      await _pump(tester, const [_wifi]);
      expect(find.byKey(const ValueKey(ConnectionStatusBanner.messageKey)),
          findsNothing);
    });

    testWidgets('says nothing before the first read comes back', (tester) async {
      await _pump(tester, const [_wifi], settle: false);
      expect(find.byKey(const ValueKey(ConnectionStatusBanner.messageKey)),
          findsNothing);
    });

    testWidgets('says so when the only address is a virtual adapter',
        (tester) async {
      await _pump(tester, const [_wsl]);
      expect(find.byKey(const ValueKey(ConnectionStatusBanner.messageKey)),
          findsOneWidget);
    });

    testWidgets('says the device is not on a local network when it has none',
        (tester) async {
      await _pump(tester, const []);
      expect(find.byKey(const ValueKey(ConnectionStatusBanner.messageKey)),
          findsOneWidget);
      expect(find.textContaining('internet'), findsNothing);
    });

    testWidgets('asks again when Check again is tapped', (tester) async {
      var reads = 0;
      final cubit = LanStatusCubit(
        read: () async {
          reads++;
          return const <LocalAddress>[];
        },
        interval: Duration.zero,
      );
      addTearDown(cubit.close);
      await tester.pumpWidget(
        ProviderScope(
          child: BlocProvider<LanStatusCubit>.value(
            value: cubit,
            child: const MaterialApp(
              home: Scaffold(body: ConnectionStatusBanner()),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      final before = reads;
      await tester.tap(find.byKey(const ValueKey('connection_status_recheck')));
      await tester.pump();
      await tester.pump();
      expect(reads, greaterThan(before));
    });

    testWidgets('the message sits above the page header, never over it',
        (tester) async {
      final cubit = LanStatusCubit(
        read: () async => const <LocalAddress>[],
        interval: Duration.zero,
      );
      addTearDown(cubit.close);
      await cubit.refresh();
      await tester.pumpWidget(
        ProviderScope(
          child: BlocProvider<LanStatusCubit>.value(
            value: cubit,
            child: MaterialApp(
              home: Column(
                children: [
                  const ConnectionStatusBanner(),
                  Expanded(
                    child: Scaffold(
                      appBar: AppBar(
                        leading: BackButton(onPressed: () {}),
                        title: const Text('Settings'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      final banner = tester.getRect(
        find.byKey(const ValueKey(ConnectionStatusBanner.messageKey)),
      );
      final appBar = tester.getRect(find.byType(AppBar));
      final back = tester.getRect(find.byType(BackButton));
      expect(banner.bottom, lessThanOrEqualTo(appBar.top));
      expect(back.top, greaterThanOrEqualTo(appBar.top));
    });
  });
}
