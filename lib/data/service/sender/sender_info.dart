import 'dart:io';

import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/data/service/sender/sender_identity.dart';

/// The address a receiver should use: the real local IP rather than the
/// wildcard address the socket is bound to.
String _reachableIp(HttpServer? server, List<String> allIps) {
  if (server?.address.address == '0.0.0.0') {
    return allIps.isNotEmpty ? allIps.first : '0.0.0.0';
  }
  return server?.address.address ?? '0.0.0.0';
}

/// A snapshot of this device as other devices see it.
ServerInfo buildServerInfo({
  required HttpServer? server,
  required List<String> allIps,
  required int port,
  required SenderIdentity identity,
}) {
  return ServerInfo(
    ip: _reachableIp(server, allIps),
    allIps: allIps,
    port: server?.port ?? port,
    host: Platform.localHostname,
    deviceName: identity.deviceName,
    deviceUUID: identity.deviceUUID,
    os: Platform.operatingSystem,
    version: Platform.operatingSystemVersion,
  );
}
