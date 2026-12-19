import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncError;
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/receive/controller/connect_cubit.dart';
import 'package:flutter_sharez/features/receive/state/connect_btn_state_pod.dart';
import 'package:flutter_test/flutter_test.dart';

SenderModel sender() => SenderModel(
      ip: '192.168.1.20',
      port: 4242,
      filesCount: 3,
      host: 'Ahmed-Laptop',
      deviceName: 'Ahmed-Laptop',
      deviceUUID: 'uuid-b',
      os: 'windows',
      version: '1.0.0',
    );

void main() {
  group('ConnectCubit', () {
    test('starts unconnected', () {
      final cubit = ConnectCubit(
        sender: sender(),
        onConnect: (_) async => ConenctionAcceptanceState(isAccepted: true),
      );
      expect(cubit.state.value, isA<UnconnectedState>());
    });

    test('accepted connection ends in the acceptance state', () async {
      final cubit = ConnectCubit(
        sender: sender(),
        onConnect: (_) async => ConenctionAcceptanceState(isAccepted: true),
      );
      await cubit.connectToDevice();
      expect(
        cubit.state.value,
        ConenctionAcceptanceState(isAccepted: true),
      );
    });

    test('rejected connection keeps the rejection', () async {
      final cubit = ConnectCubit(
        sender: sender(),
        onConnect: (_) async => ConenctionAcceptanceState(isAccepted: false),
      );
      await cubit.connectToDevice();
      expect(
        cubit.state.value,
        ConenctionAcceptanceState(isAccepted: false),
      );
    });

    test('a failed request surfaces as an error state', () async {
      final cubit = ConnectCubit(
        sender: sender(),
        onConnect: (_) async => throw StateError('offline'),
      );
      await cubit.connectToDevice();
      expect(cubit.state, isA<AsyncError<ConnectBtnState>>());
      expect(cubit.state.error, isA<StateError>());
    });

    test('connecting state is shown while the request runs', () async {
      final completer = Completer<ConnectBtnState>();
      final cubit = ConnectCubit(
        sender: sender(),
        onConnect: (_) => completer.future,
      );
      unawaited(cubit.connectToDevice());
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.value, isA<ConnectingState>());
      completer.complete(ConenctionAcceptanceState(isAccepted: true));
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.value, ConenctionAcceptanceState(isAccepted: true));
    });

    test('a second tap while connecting does not start another request', () async {
      var calls = 0;
      final completer = Completer<ConnectBtnState>();
      final cubit = ConnectCubit(
        sender: sender(),
        onConnect: (_) {
          calls++;
          return completer.future;
        },
      );
      unawaited(cubit.connectToDevice());
      await Future<void>.delayed(Duration.zero);
      await cubit.connectToDevice();
      expect(calls, 1);
      completer.complete(ConenctionAcceptanceState(isAccepted: true));
    });
  });
}
