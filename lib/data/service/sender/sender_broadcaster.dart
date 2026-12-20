import 'package:bonsoir/bonsoir.dart';
import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/data/service/sender/sender_identity.dart';

/// Announces this device on the local network as `_sharez._tcp` so receivers
/// can find it without typing an address.
class SenderBroadcaster {
  BonsoirBroadcast? _broadcast;

  /// Starts the mDNS announcement; failures are logged, not thrown, so a
  /// blocked network never stops the server itself.
  Future<void> start({
    required String ip,
    required int port,
    required SenderIdentity identity,
  }) async {
    try {
      final service = BonsoirService(
        name: identity.deviceName,
        type: '_sharez._tcp',
        port: port,
        attributes: {
          'ip': ip,
          'uuid': identity.deviceUUID,
        },
      );

      _broadcast = BonsoirBroadcast(service: service);
      await _broadcast!.initialize();
      await _broadcast!.start();
      talker.info(
          "mDNS Broadcasting started for ${identity.deviceName} (${identity.deviceUUID})");
    } catch (e) {
      talker.error("mDNS Error: $e");
    }
  }

  Future<void> stop() async {
    if (_broadcast == null) return;
    await _broadcast!.stop();
    _broadcast = null;
  }
}
