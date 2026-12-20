import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/data/service/sender/sender_broadcaster.dart';
import 'package:flutter_sharez/data/service/sender/sender_identity.dart';
import 'package:flutter_sharez/data/service/sender/sender_info.dart';
import 'package:flutter_sharez/data/service/sender/sender_router.dart';
import 'package:flutter_sharez/data/service/sender/sender_service_pod.dart';
import 'package:flutter_sharez/shared/exception/base_exception.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:web_socket_channel/web_socket_channel.dart';

/// [SenderService] runs the local HTTP server and mDNS broadcast for sharing
/// files from this device. The endpoints live in [buildSenderRouter]; this
/// class owns the server lifecycle, the broadcast and the connected receivers.
class SenderService {
  /// The port the HTTP server binds.
  final int port;

  final Ref ref;

  final SenderBroadcaster _broadcaster = SenderBroadcaster();

  /// Receivers currently listening for file-list updates.
  final List<WebSocketChannel> _webSocketClients = [];

  List<String> _allIps = [];

  late final SenderIdentity _identity;

  /// Local cache of currently selected files for sharing.
  List<PlatformFile> _currentFiles = [];

  SenderService({
    required this.port,
    required this.ref,
  }) {
    _identity = SenderIdentity.fromStorage(ref);

    _currentFiles = ref.read(paltformFilesPod);
    ref.listen(paltformFilesPod, (previous, next) {
      _currentFiles = next;
      talker.debug(
          "Files updated, notifying ${_webSocketClients.length} sessions");
      _notifyClients();
    });
  }

  HttpServer? server;

  void _notifyClients() {
    for (var client in _webSocketClients) {
      try {
        client.sink.add(jsonEncode({'type': 'update'}));
      } catch (e) {
        talker.error("Failed to notify session: $e");
      }
    }
  }

  void _addWebSocket(WebSocketChannel webSocket) {
    _webSocketClients.add(webSocket);
    webSocket.stream.listen(null, onDone: () {
      _webSocketClients.remove(webSocket);
    });
  }

  /// Configures and starts the HTTP server.
  ///
  /// [onCheckServerCalled] is a callback invoked when another device
  /// attempts to connect, allowing the UI to show a confirmation dialog.
  Future<Result<bool, BaseException>> startServer({
    required Future<bool> Function(ReceiverModel receiverModel)
        onCheckServerCalled,
  }) async {
    try {
      final router = buildSenderRouter(SenderRouteDeps(
        files: () => _currentFiles,
        serverInfo: getServerInfo,
        deviceName: () => _identity.deviceName,
        deviceUUID: () => _identity.deviceUUID,
        onWebSocket: _addWebSocket,
        onCheckServerCalled: onCheckServerCalled,
        ref: ref,
      ));

      // Parallelize IP finding and Server setup
      final results = await Future.wait([
        getAllIPs(),
        io.serve(router.call, InternetAddress.anyIPv4, port, shared: true),
      ]);

      final ipresult = results[0] as Result<List<String>, BaseException>;
      server = results[1] as HttpServer;

      final List<String> iplist = ipresult.when(
        (list) => list,
        (error) => [],
      );
      _allIps = iplist;

      final String? ip = iplist.isNotEmpty ? iplist.first : null;

      if (ip == null) {
        return Error(BaseException(message: "No IP found"));
      }

      talker.info('Server started at http://${server!.address.address}:$port');

      // Start broadcasting in background to avoid blocking the UI return
      unawaited(_broadcaster.start(ip: ip, port: port, identity: _identity));

      return const Success(true);
    } catch (e) {
      talker.error(e);
      await stopServer();
      return Error(BaseException(message: e.toString()));
    }
  }

  ServerInfo getServerInfo() => buildServerInfo(
        server: server,
        allIps: _allIps,
        port: port,
        identity: _identity,
      );

  /// Stops the HTTP server and the mDNS broadcast.
  Future<void> stopServer() async {
    try {
      await _broadcaster.stop();
      if (server != null) {
        await server!.close(force: true);
        server = null;
      }
      talker.log('Server Closed');
    } catch (e) {
      talker.error(e);
    }
  }
}
