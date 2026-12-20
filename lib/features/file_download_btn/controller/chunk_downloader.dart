import 'dart:io';

import 'package:dio/dio.dart';

/// Streams one byte range of the file into its `.part` file, resuming from
/// whatever is already on disk, and reports the bytes as they land.
Future<void> downloadChunk({
  required int chunkIndex,
  required String url,
  required String savePath,
  required int startByte,
  required int endByte,
  required CancelToken cancelToken,
  required bool Function() isStopped,
  required void Function(int chunkIndex, int received) onAlreadyOnDisk,
  required void Function(int chunkIndex, int bytes) onReceived,
  required void Function(String error) onError,
  required void Function() onProgress,
}) async {
  final String partPath = '$savePath.part$chunkIndex';
  final File partFile = File(partPath);
  final dio = Dio();

  int received = 0;
  if (await partFile.exists()) {
    received = await partFile.length();
    onAlreadyOnDisk(chunkIndex, received);
  }

  if (received >= (endByte - startByte + 1)) {
    return; // Already finished this chunk
  }

  final int currentStartByte = startByte + received;

  try {
    final response = await dio.get<ResponseBody>(
      url,
      options: Options(
        responseType: ResponseType.stream,
        headers: {HttpHeaders.rangeHeader: 'bytes=$currentStartByte-$endByte'},
      ),
      cancelToken: cancelToken,
    );

    final stream = response.data!.stream;
    final sink = partFile.openWrite(mode: FileMode.append);

    try {
      await for (final chunk in stream) {
        if (isStopped()) {
          await sink.close();
          return;
        }

        sink.add(chunk);
        received += chunk.length;
        onReceived(chunkIndex, chunk.length);

        onProgress();
      }
      await sink.close();
    } catch (e) {
      await sink.close();
      rethrow;
    }
  } catch (e) {
    if (e is DioException && e.type == DioExceptionType.cancel) return;
    onError("Chunk $chunkIndex error: $e");
    rethrow;
  }
}
