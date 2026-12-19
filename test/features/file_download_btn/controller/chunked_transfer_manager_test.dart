import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_sharez/features/file_download_btn/controller/chunked_transfer_manager.dart';
import 'package:flutter_test/flutter_test.dart';

/// Characterisation of the chunked downloader against a real local server.
void main() {
  late Directory tmp;
  late HttpServer server;
  late List<int> payload;

  Future<void> serve({required bool ignoreRange}) async {
    server.listen((HttpRequest request) async {
      if (ignoreRange) {
        final short = payload.sublist(0, 10);
        request.response.statusCode = HttpStatus.partialContent;
        request.response.headers.contentLength = short.length;
        request.response.add(short);
        await request.response.close();
        return;
      }
      final range = request.headers.value(HttpHeaders.rangeHeader);
      final match = RegExp(r'bytes=(\d+)-(\d+)').firstMatch(range ?? '');
      final start = int.parse(match!.group(1)!);
      final end = int.parse(match.group(2)!);
      final slice = payload.sublist(start, end + 1);
      request.response.statusCode = HttpStatus.partialContent;
      request.response.headers.contentLength = slice.length;
      request.response.add(slice);
      await request.response.close();
    });
  }

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('chunked_transfer_test');
    payload = List<int>.generate(20000, (i) => i % 251);
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  });

  tearDown(() async {
    await server.close(force: true);
    if (tmp.existsSync()) tmp.deleteSync(recursive: true);
  });

  test('downloads every chunk, stitches the file and reports a sha256', () async {
    await serve(ignoreRange: false);
    final savePath = '${tmp.path}/payload.bin';
    final manager = ChunkedTransferManager(
      url: 'http://127.0.0.1:${server.port}/payload.bin',
      savePath: savePath,
      fileSize: payload.length,
      parallelChunks: 4,
    );

    final progress = <double>[];
    var mergeStarted = 0;
    final done = Completer<({bool success, String? hash})>();
    var errors = <String>[];

    await manager.start(
      onProgress: (p, speed, remain) => progress.add(p),
      onMergeStart: () => mergeStarted++,
      onComplete: (success, hash) => done.complete((success: success, hash: hash)),
      onError: (e) => errors.add(e),
    );

    final result = await done.future.timeout(const Duration(seconds: 10));
    expect(errors, isEmpty);
    expect(result.success, isTrue);
    expect(mergeStarted, 1);
    expect(File(savePath).readAsBytesSync(), payload);
    expect(result.hash, sha256.convert(payload).toString());
    expect(progress, isNotEmpty);
    expect(progress.last, closeTo(1.0, 0.0001));
    expect(progress.every((p) => p >= 0 && p <= 1), isTrue);
  });

  test('a short response fails verification instead of writing a bad file', () async {
    await serve(ignoreRange: true);
    final savePath = '${tmp.path}/short.bin';
    final manager = ChunkedTransferManager(
      url: 'http://127.0.0.1:${server.port}/short.bin',
      savePath: savePath,
      fileSize: payload.length,
      parallelChunks: 2,
    );

    var errors = <String>[];
    await manager.start(
      onProgress: (p, speed, remain) {},
      onMergeStart: () {},
      onComplete: (success, hash) => fail('completed with success=$success'),
      onError: (e) => errors.add(e),
    ).timeout(const Duration(seconds: 10));

    expect(errors, isNotEmpty);
    expect(errors.first, contains('Merging failed'));
  });

  test('cancel removes the partial files', () async {
    await serve(ignoreRange: false);
    final savePath = '${tmp.path}/cancelled.bin';
    final manager = ChunkedTransferManager(
      url: 'http://127.0.0.1:${server.port}/cancelled.bin',
      savePath: savePath,
      fileSize: payload.length,
      parallelChunks: 2,
    );

    final started = Completer<void>();
    unawaited(manager.start(
      onProgress: (p, speed, remain) {
        if (!started.isCompleted) started.complete();
      },
      onMergeStart: () {},
      onComplete: (success, hash) {},
      onError: (e) {},
    ));
    await started.future.timeout(const Duration(seconds: 10));
    manager.cancel();
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(File('$savePath.part0').existsSync(), isFalse);
    expect(File('$savePath.part1').existsSync(), isFalse);
  });
}
