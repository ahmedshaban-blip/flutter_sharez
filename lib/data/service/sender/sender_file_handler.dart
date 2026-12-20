import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/range_header.dart';
import 'package:flutter_sharez/data/service/sender/transfer_progress_pod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit_pod.dart';
import 'package:path/path.dart' as p;
import 'package:shelf/shelf.dart';

/// Serves one file from the shared list, honouring `Range` requests so a
/// download can resume, and reporting every transfer to the transfer log.
Future<Response> handleFileRequest(
  Request request,
  String id, {
  required List<PlatformFile> files,
  required Ref ref,
}) async {
  final decodedID = Uri.decodeComponent(id);
  final filenamelist = files.map((e) => e.name).toList();
  final isFileAvailable = filenamelist.contains(decodedID);

  if (!isFileAvailable) {
    return Response.notFound(jsonEncode({'message': 'File Not Found'}),
        headers: {'content-type': 'application/json'});
  }

  final fileIndex = filenamelist.indexOf(decodedID);
  final currentFile = files[fileIndex];
  final file = File(currentFile.path!);
  final fileSize = currentFile.size;

  // Support for HEAD requests (often used to check file size before download).
  if (request.method == 'HEAD') {
    ref.read(transferLogCubitProvider).record(
          method: 'HEAD',
          file: currentFile.name,
          status: 200,
          bytes: 0,
        );
    return Response.ok(null, headers: {
      'content-length': fileSize.toString(),
      'accept-ranges': 'bytes',
    });
  }

  if (request.method == 'GET') {
    final rangeHeader = request.headers['range'];
    final range = parseRangeHeader(rangeHeader, fileSize);
    final fileName = p.basename(currentFile.path!);
    final encodedFileName = Uri.encodeComponent(fileName);

    final responseHeaders = {
      'Content-Disposition': 'attachment; filename=$encodedFileName',
      'accept-ranges': 'bytes',
    };

    // Full file download
    if (range.start == 0 && range.end == null) {
      ref.read(transferLogCubitProvider).record(
            method: 'GET',
            file: currentFile.name,
            status: 200,
            bytes: fileSize,
          );
      responseHeaders['content-length'] = fileSize.toString();
      final stream = file.openRead().map((data) {
        ref
            .read(uploadProgressPod.notifier)
            .updateProgress(currentFile.name, fileSize, data.length);
        return data;
      }).handleError((e) {
        ref.read(uploadProgressPod.notifier).removeTransfer(currentFile.name);
      });
      return Response.ok(stream, headers: responseHeaders);
    } else {
      // Partial content download (Resuming or multi-part download)
      final start = range.start;
      final end = range.end ?? fileSize - 1;
      final contentLength = end - start + 1;

      if (end >= fileSize) {
        return Response(416, headers: {'Content-Range': 'bytes */$fileSize'});
      }

      ref.read(transferLogCubitProvider).record(
            method: 'GET',
            file: currentFile.name,
            status: 206,
            bytes: contentLength,
          );
      responseHeaders['Content-Range'] = 'bytes $start-$end/$fileSize';
      responseHeaders['content-length'] = contentLength.toString();

      final stream = file.openRead(start, end + 1).map((data) {
        ref
            .read(uploadProgressPod.notifier)
            .updateProgress(currentFile.name, fileSize, data.length);
        return data;
      }).handleError((e) {
        ref.read(uploadProgressPod.notifier).removeTransfer(currentFile.name);
      });

      return Response(HttpStatus.partialContent,
          body: stream, headers: responseHeaders);
    }
  }

  return Response.notFound('Method Not Allowed');
}
