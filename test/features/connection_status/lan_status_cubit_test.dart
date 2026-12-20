import 'dart:async';

import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';
import 'package:flutter_test/flutter_test.dart';

const _wifi = LocalAddress(address: '192.168.1.24', interfaceName: 'Wi-Fi');
const _wsl = LocalAddress(
  address: '172.18.64.1',
  interfaceName: 'vEthernet (WSL (Hyper-V firewall))',
);

void main() {
  group('LanStatusCubit', () {
    test('starts unknown, so no screen accuses the network before looking',
        () async {
      final never = Completer<List<LocalAddress>>();
      final cubit = LanStatusCubit(
        read: () => never.future,
        interval: const Duration(hours: 1),
      );
      addTearDown(cubit.close);
      expect(cubit.state.checked, isFalse);
      expect(cubit.state.isReachable, isFalse);
    });

    test('a Wi-Fi address keeps sharing reachable with the internet down',
        () async {
      final cubit = LanStatusCubit(
        read: () async => const [_wifi],
        interval: const Duration(hours: 1),
      );
      addTearDown(cubit.close);
      await cubit.refresh();
      expect(cubit.state.checked, isTrue);
      expect(cubit.state.isReachable, isTrue);
      expect(cubit.state.address, '192.168.1.24');
    });

    test('a WSL or Hyper-V address alone is not a network a phone can open',
        () async {
      final cubit = LanStatusCubit(
        read: () async => const [_wsl],
        interval: const Duration(hours: 1),
      );
      addTearDown(cubit.close);
      await cubit.refresh();
      expect(cubit.state.isReachable, isFalse);
      expect(cubit.state.address, isNull);
    });

    test('no addresses at all is reported as no local network', () async {
      final cubit = LanStatusCubit(
        read: () async => const <LocalAddress>[],
        interval: const Duration(hours: 1),
      );
      addTearDown(cubit.close);
      await cubit.refresh();
      expect(cubit.state.checked, isTrue);
      expect(cubit.state.isReachable, isFalse);
    });

    test('the Wi-Fi address wins over a virtual adapter when both are there',
        () async {
      final cubit = LanStatusCubit(
        read: () async => const [_wsl, _wifi],
        interval: const Duration(hours: 1),
      );
      addTearDown(cubit.close);
      await cubit.refresh();
      expect(cubit.state.address, '192.168.1.24');
    });

    test('a read that throws leaves the device unreachable, not stuck',
        () async {
      final cubit = LanStatusCubit(
        read: () async => throw StateError('no interfaces'),
        interval: const Duration(hours: 1),
      );
      addTearDown(cubit.close);
      await cubit.refresh();
      expect(cubit.state.checked, isTrue);
      expect(cubit.state.isReachable, isFalse);
    });

    test('the addresses are read again on the interval', () async {
      var reads = 0;
      final cubit = LanStatusCubit(
        read: () async {
          reads++;
          return const [_wifi];
        },
        interval: const Duration(milliseconds: 20),
      );
      await Future<void>.delayed(const Duration(milliseconds: 120));
      await cubit.close();
      expect(reads, greaterThan(2));
    });

    test('closing stops the reading', () async {
      var reads = 0;
      final cubit = LanStatusCubit(
        read: () async {
          reads++;
          return const [_wifi];
        },
        interval: const Duration(milliseconds: 20),
      );
      await Future<void>.delayed(const Duration(milliseconds: 60));
      await cubit.close();
      final readsAtClose = reads;
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(reads, readsAtClose);
    });
  });
}
