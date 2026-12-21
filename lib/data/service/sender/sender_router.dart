import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/file_model.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/data/service/sender/sender_file_handler.dart';
import 'package:flutter_sharez/shared/helper/file_list_html_render.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf_web_socket/shelf_web_socket.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

/// Everything the sender's HTTP endpoints need, supplied by [SenderService]
/// so the routes stay free of server lifecycle state.
class SenderRouteDeps {
  const SenderRouteDeps({
    required this.files,
    required this.serverInfo,
    required this.deviceName,
    required this.deviceUUID,
    required this.onWebSocket,
    required this.onCheckServerCalled,
    required this.ref,
  });

  final List<PlatformFile> Function() files;
  final ServerInfo Function() serverInfo;
  final String Function() deviceName;
  final String Function() deviceUUID;
  final void Function(WebSocketChannel) onWebSocket;
  final Future<bool> Function(ReceiverModel receiverModel) onCheckServerCalled;
  final Ref ref;
}

/// Builds the HTTP surface a receiver talks to: the WebSocket that announces
/// file-list changes, the JSON file list, the browser page, the file stream,
/// this device's identity, and the connection request.
Router buildSenderRouter(SenderRouteDeps deps) {
  final router = Router();

  // WS Endpoint: Used by receivers to know when the file list is updated.
  router.get(
      '/ws',
      webSocketHandler(
          (WebSocketChannel webSocket, String? protocol) =>
              deps.onWebSocket(webSocket)));

  // JSON metadata endpoint: Returns the files and their download links.
  router.get('/filepath', (Request request) {
    final filejson = deps.files().map((e) {
      final encode = Uri.encodeFull(e.name);
      return {
        'file':
            FileModel(name: e.name, size: e.size, fileExt: e.extension ?? "")
                .toMap(),
        'link': "/files/$encode",
      };
    }).toList();

    return Response.ok(
      jsonEncode({'paths': filejson}),
      headers: {'content-type': 'application/json'},
    );
  });

  // Browser-friendly UI: Allows downloading files via a simple HTML page.
  router.get('/web', (Request request) {
    final html = htmlFiles(
      files: deps.files(),
      serverInfo: deps.serverInfo(),
      t: deps.ref.read(translationsPod),
    );
    return Response.ok(html, headers: {'content-type': 'text/html'});
  });

  // File download endpoint: Handles chunked and resumable file streaming.
  router.all('/files/<id>', (Request request, String id) {
    return handleFileRequest(request, id, files: deps.files(), ref: deps.ref);
  });

  // Server identity endpoint: Returns info about this device.
  router.get('/server', (Request request) {
    final info = deps.serverInfo();
    return Response.ok(
      jsonEncode(SenderModel(
        ip: info.ip,
        port: info.port,
        filesCount: deps.files().length,
        host: Platform.localHostname,
        deviceName: deps.deviceName(),
        deviceUUID: deps.deviceUUID(),
        os: Platform.operatingSystem,
        version: Platform.operatingSystemVersion,
      ).toMap()),
      headers: {'content-type': 'application/json'},
    );
  });

  // Connection verification endpoint: Called by receivers to request access.
  router.post('/checkServer', (Request request) async {
    final payload = await request.readAsString();
    final body = jsonDecode(payload);

    if (body is Map<String, dynamic>) {
      try {
        final model = ReceiverModelMapper.fromMap(body);
        final result = await deps.onCheckServerCalled(model);
        if (result) {
          return Response.ok(
            jsonEncode({'message': 'Accepted', 'token': 'token'}),
            headers: {'content-type': 'application/json'},
          );
        } else {
          return Response.ok(
            jsonEncode({'message': 'Rejected'}),
            headers: {'content-type': 'application/json'},
          );
        }
      } catch (e) {
        return Response.badRequest(
            body: jsonEncode({'message': 'Invalid Request'}),
            headers: {'content-type': 'application/json'});
      }
    }
    return Response.badRequest();
  });

  return router;
}
