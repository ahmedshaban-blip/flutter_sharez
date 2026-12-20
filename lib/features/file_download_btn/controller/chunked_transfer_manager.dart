import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_sharez/features/file_download_btn/controller/chunk_downloader.dart';
import 'package:flutter_sharez/features/file_download_btn/controller/chunk_part_files.dart';
import 'package:flutter_sharez/features/file_download_btn/controller/chunk_stitcher.dart';

class ChunkedTransferManager {
  final String url;
  final String savePath;
  final int fileSize;
  final int parallelChunks;

  ChunkedTransferManager({
    required this.url,
    required this.savePath,
    required this.fileSize,
    this.parallelChunks = 4,
  });

  List<CancelToken> _cancelTokens = [];
  bool _isCancelled = false;
  bool _isPaused = false;

  int _downloadedBytes = 0;
  final Map<int, int> _chunkProgress = {};
  DateTime _startTime = DateTime.now();

  Future<void> start({
    required Function(double progress, double speed, int remainTimeSec)
        onProgress,
    required Function() onMergeStart,
    required Function(bool success, String? hash) onComplete,
    required Function(String error) onError,
  }) async {
    _isCancelled = false;
    _isPaused = false;
    _cancelTokens = List.generate(parallelChunks, (_) => CancelToken());
    _startTime = DateTime.now();
    _downloadedBytes = 0;
    _chunkProgress.clear();

    final int chunkSize = (fileSize / parallelChunks).ceil();
    final List<Future<void>> futures = [];

    for (int i = 0; i < parallelChunks; i++) {
      _chunkProgress[i] = 0;
      final int startByte = i * chunkSize;
      final int endByte = (i == parallelChunks - 1)
          ? fileSize - 1
          : (startByte + chunkSize - 1);

      futures.add(_downloadChunk(i, startByte, endByte, onProgress, onError));
    }

    try {
      await Future.wait(futures);
      if (_isCancelled || _isPaused) return;

      onMergeStart();
      final result = await _stitchAndVerifyAsynchronously();
      if (result.success) {
        onComplete(true, result.hash);
      } else {
        onError("Merging failed or file size mismatch.");
      }
    } catch (e) {
      if (!_isCancelled && !_isPaused) {
        onError("Transfer failed: $e");
      }
    }
  }

  Future<void> _downloadChunk(
    int chunkIndex,
    int startByte,
    int endByte,
    Function(double progress, double speed, int remainTimeSec) onProgress,
    Function(String error) onError,
  ) =>
      downloadChunk(
        chunkIndex: chunkIndex,
        url: url,
        savePath: savePath,
        startByte: startByte,
        endByte: endByte,
        cancelToken: _cancelTokens[chunkIndex],
        isStopped: () => _isCancelled || _isPaused,
        onAlreadyOnDisk: (index, received) {
          _chunkProgress[index] = received;
          _downloadedBytes += received;
        },
        onReceived: (index, bytes) {
          _chunkProgress[index] = (_chunkProgress[index] ?? 0) + bytes;
          _downloadedBytes += bytes;
        },
        onError: onError,
        onProgress: () => _reportProgress(onProgress),
      );

  void _reportProgress(
      Function(double progress, double speed, int remainTimeSec) onProgress) {
    if (fileSize == 0) return;

    final double progress = _downloadedBytes / fileSize;
    final Duration elapsed = DateTime.now().difference(_startTime);
    final double elapsedSec = elapsed.inMilliseconds / 1000.0;

    double speed = 0.0;
    if (elapsedSec > 0) {
      speed = _downloadedBytes / elapsedSec; // bytes per second
    }

    int remainTimeSec = 0;
    if (speed > 0) {
      remainTimeSec = ((fileSize - _downloadedBytes) / speed).ceil();
    }

    onProgress(progress, speed, remainTimeSec);
  }

  void pause() {
    _isPaused = true;
    for (var token in _cancelTokens) {
      token.cancel();
    }
  }

  void cancel() {
    _isCancelled = true;
    for (var token in _cancelTokens) {
      token.cancel();
    }
    unawaited(removePartFiles(savePath, parallelChunks));
  }

  Future<({bool success, String? hash})> _stitchAndVerifyAsynchronously() {
    return stitchChunks(
      path: savePath,
      chunks: parallelChunks,
      expectedSize: fileSize,
    );
  }
}
