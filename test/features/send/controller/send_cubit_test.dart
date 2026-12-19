
import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncValue, AsyncError;
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_gateway.dart';
import 'package:flutter_sharez/features/send/state/send_state.dart';
import 'package:flutter_test/flutter_test.dart';

ServerInfo info() => ServerInfo(
      ip: '192.168.1.10',
      port: 4242,
      host: 'Ahmed-Laptop',
      deviceName: 'Ahmed-Laptop',
      deviceUUID: 'uuid-a',
      os: 'windows',
      version: '1.0.0',
    );

ReceiverModel receiver() => ReceiverModel(
      ip: '192.168.1.20',
      port: 4242,
      host: 'Ahmed-Phone',
      os: 'android',
      version: '1.0.0',
      deviceUUID: 'uuid-b',
    );

class FakeGateway implements SendGateway {
  FakeGateway({this.failWith, this.info});
  final String? failWith;
  final ServerInfo? info;
  bool started = false;
  bool stopped = false;
  final pushes = <ReceiverModel>[];

  @override
  Future<ServerInfo> start({
    required Future<bool> Function(ReceiverModel receiver) confirm,
  }) async {
    if (failWith != null) throw SendStartException(failWith!);
    return info ?? ServerInfo(
      ip: '0.0.0.0',
      port: 1,
      host: 'h',
      deviceName: 'd',
      deviceUUID: 'u',
      os: 'o',
      version: 'v',
    );
  }

  @override
  Future<void> stop() async => stopped = true;

  @override
  void onStarted() => started = true;

  @override
  Future<void> push(ReceiverModel receiver, ServerInfo serverInfo) async =>
      pushes.add(receiver);
}

void main() {
  group('SendCubit', () {
    test('starts the portal and lands on started', () async {
      final gateway = FakeGateway(info: info());
      final cubit = SendCubit(gateway, confirm: (_) async => false);
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.value, isA<StartedServer>());
      expect((cubit.state.value! as StartedServer).serverInfo.port, 4242);
      expect(gateway.started, isTrue);
    });

    test('a portal that cannot start becomes a server error', () async {
      final cubit = SendCubit(
        FakeGateway(failWith: 'port busy'),
        confirm: (_) async => false,
      );
      await Future<void>.delayed(Duration.zero);
      final state = cubit.state.value;
      expect(state, isA<ServerError>());
      expect((state! as ServerError).error, contains('port busy'));
      expect((state as ServerError).error, contains('connected to wifi'));
    });

    test('stop lands on stopped', () async {
      final gateway = FakeGateway(info: info());
      final cubit = SendCubit(gateway, confirm: (_) async => false);
      await Future<void>.delayed(Duration.zero);
      await cubit.stopServer();
      expect(cubit.state.value, isA<StoppedServer>());
      expect(gateway.stopped, isTrue);
    });

    test('pushTo forwards the receiver once the portal is up', () async {
      final gateway = FakeGateway(info: info());
      final cubit = SendCubit(gateway, confirm: (_) async => false);
      await Future<void>.delayed(Duration.zero);
      await cubit.pushTo(receiver());
      expect(gateway.pushes.single.deviceUUID, 'uuid-b');
    });

    test('pushTo does nothing while the portal is down', () async {
      final gateway = FakeGateway(failWith: 'offline');
      final cubit = SendCubit(gateway, confirm: (_) async => false);
      await Future<void>.delayed(Duration.zero);
      await cubit.pushTo(receiver());
      expect(gateway.pushes, isEmpty);
    });

    test('autoStart false leaves it on loading until asked', () async {
      final gateway = FakeGateway(info: info());
      final cubit = SendCubit(
        gateway,
        confirm: (_) async => false,
        autoStart: false,
      );
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state, isA<AsyncValue<SendState>>());
      expect(cubit.state.value, isNull);
      await cubit.startServer();
      expect(cubit.state.value, isA<StartedServer>());
    });

    test('a thrown start is reported as an error state', () async {
      final cubit = SendCubit(
        _ThrowingGateway(),
        confirm: (_) async => false,
      );
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state, isA<AsyncError<SendState>>());
    });
  });
}

class _ThrowingGateway implements SendGateway {
  @override
  Future<ServerInfo> start({
    required Future<bool> Function(ReceiverModel receiver) confirm,
  }) async =>
      throw StateError('boom');

  @override
  Future<void> stop() async {}

  @override
  void onStarted() {}

  @override
  Future<void> push(ReceiverModel receiver, ServerInfo info) async {}
}
