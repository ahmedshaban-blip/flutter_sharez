import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncError, AsyncLoading;
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

SenderModel device(String uuid) => SenderModel(
      ip: '192.168.1.$uuid',
      port: 4242,
      filesCount: 1,
      host: 'host-$uuid',
      deviceName: 'device-$uuid',
      deviceUUID: uuid,
      os: 'android',
      version: '1.0.0',
    );

void main() {
  group('ReceiveServersCubit', () {
    test('starts loading', () {
      final cubit = ReceiveServersCubit(
        scan: () => const Stream<List<SenderModel>>.empty(),
      );
      expect(cubit.state, isA<AsyncLoading<List<SenderModel>>>());
    });

    test('emits the devices the scan finds', () async {
      final cubit = ReceiveServersCubit(
        scan: () => Stream.value([device('a')]),
      );
      await cubit.rescan();
      expect(cubit.state.value!.single.deviceUUID, 'a');
    });

    test('a scan error becomes an error state', () async {
      final cubit = ReceiveServersCubit(
        scan: () => Stream.error(StateError('no network')),
      );
      await cubit.rescan();
      expect(cubit.state, isA<AsyncError<List<SenderModel>>>());
    });

    test('ensureStarted scans once, however often it is called', () async {
      var scans = 0;
      final cubit = ReceiveServersCubit(
        scan: () {
          scans++;
          return Stream.value(const <SenderModel>[]);
        },
      );
      cubit.ensureStarted();
      cubit.ensureStarted();
      await Future<void>.delayed(Duration.zero);
      expect(scans, 1);
    });

    test('rescan goes back to loading and asks again', () async {
      var scans = 0;
      final cubit = ReceiveServersCubit(
        scan: () {
          scans++;
          return Stream.value([device('$scans')]);
        },
      );
      await cubit.rescan();
      expect(cubit.state.value!.single.deviceUUID, '1');
      await cubit.rescan();
      expect(scans, 2);
      expect(cubit.state.value!.single.deviceUUID, '2');
    });

    test('closing cancels the scan', () async {
      final controller = StreamController<List<SenderModel>>();
      final cubit = ReceiveServersCubit(scan: () => controller.stream);
      unawaited(cubit.rescan());
      await cubit.close();
      expect(controller.hasListener, isFalse);
      await controller.close();
    });
  });
}
