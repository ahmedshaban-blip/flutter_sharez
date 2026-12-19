import 'package:flutter_sharez/features/send/controller/receiver_mapping.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('receiverFromService', () {
    test('maps a resolved service to a receiver', () {
      final receiver = receiverFromService(
        serviceName: 'Ahmed-Phone',
        port: 4242,
        attributes: {
          'ip': '192.168.1.20',
          'os': 'android',
          'version': '1.4.0',
          'uuid': 'uuid-b',
        },
        selfUuid: 'uuid-a',
        knownUuids: const [],
      );
      expect(receiver, isNotNull);
      expect(receiver!.ip, '192.168.1.20');
      expect(receiver.port, 4242);
      expect(receiver.host, 'Ahmed-Phone');
      expect(receiver.os, 'android');
      expect(receiver.version, '1.4.0');
      expect(receiver.deviceUUID, 'uuid-b');
    });

    test('falls back to the service name when no ip is advertised', () {
      final receiver = receiverFromService(
        serviceName: 'Ahmed-Phone',
        port: 4242,
        attributes: const {'uuid': 'uuid-b'},
        selfUuid: 'uuid-a',
        knownUuids: const [],
      );
      expect(receiver!.ip, 'Ahmed-Phone');
    });

    test('defaults os and version when the service does not say', () {
      final receiver = receiverFromService(
        serviceName: 'x',
        port: 1,
        attributes: const {'uuid': 'uuid-b'},
        selfUuid: 'uuid-a',
        knownUuids: const [],
      );
      expect(receiver!.os, 'Unknown');
      expect(receiver.version, '1.0.0');
    });

    test('skips this device', () {
      final receiver = receiverFromService(
        serviceName: 'me',
        port: 1,
        attributes: const {'uuid': 'uuid-a'},
        selfUuid: 'uuid-a',
        knownUuids: const [],
      );
      expect(receiver, isNull);
    });

    test('skips a device already in the list', () {
      final receiver = receiverFromService(
        serviceName: 'other',
        port: 1,
        attributes: const {'uuid': 'uuid-b'},
        selfUuid: 'uuid-a',
        knownUuids: const ['uuid-b'],
      );
      expect(receiver, isNull);
    });
  });
}
