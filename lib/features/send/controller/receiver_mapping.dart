import 'package:flutter_sharez/data/model/receiver_model.dart';

/// Maps one resolved mDNS service to a receiver, or null when it is this
/// device or something already known.
///
/// Pure on purpose: discovery itself needs a live network, the mapping does
/// not, so this is the part that gets tested.
ReceiverModel? receiverFromService({
  required String serviceName,
  required int port,
  required Map<String, String> attributes,
  required String selfUuid,
  required Iterable<String> knownUuids,
}) {
  final uuid = attributes['uuid'] ?? '';
  if (uuid == selfUuid || knownUuids.contains(uuid)) return null;

  return ReceiverModel(
    ip: attributes['ip'] ?? serviceName,
    port: port,
    host: serviceName,
    os: attributes['os'] ?? 'Unknown',
    version: attributes['version'] ?? '1.0.0',
    deviceUUID: uuid,
  );
}
