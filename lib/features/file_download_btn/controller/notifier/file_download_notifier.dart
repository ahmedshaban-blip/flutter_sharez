import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/data/model/file_paths_model.dart';
import 'package:flutter_sharez/features/file_download_btn/state/file_download_state.dart';

import 'package:flutter_sharez/features/file_download_btn/controller/chunked_transfer_manager.dart';
import 'package:flutter_sharez/data/model/download_item.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit_pod.dart';
import 'package:flutter_sharez/features/file_download_btn/controller/download_destination.dart';
import 'package:platform_info/platform_info.dart' as pinfo;

class FileDownloaderNotifier extends AsyncNotifier<DownloadState> {
  final FilePath arg;
  FileDownloaderNotifier(this.arg);
  ChunkedTransferManager? _manager;

  Future<Directory> defaultDirectory() => downloadDirectory(ref);

  Future<String> getSavePath() => downloadSavePath(ref, arg);

  String get _url => "http://${arg.link}";

  @override
  FutureOr<DownloadState> build() {
    ref.keepAlive();
    return DownloadState.initial();
  }

  Future<void> startDownload() async {
    try {
      state = AsyncData(
        DownloadState.downloading(
          progress: Progress(
            currentProgress: 0,
            remainTime: 0,
            speed: 0,
          ),
          isPaused: false,
        ),
      );

      final int processors = pinfo.Platform.I.numberOfProcessors;
      final int concurrency = (processors > 1) ? processors - 1 : 1;

      _manager = ChunkedTransferManager(
        url: _url,
        savePath: await getSavePath(),
        fileSize: arg.file.size,
        parallelChunks: concurrency > 4
            ? 4
            : concurrency, // Limit to 4 parallel HTTP chunks max
      );

      await _manager!.start(
        onProgress: (progress, speed, remainTime) {
          final currentState = state.value;
          if (currentState != null) {
            state = AsyncData(
              DownloadState.downloading(
                progress: Progress(
                  currentProgress: progress,
                  speed: speed,
                  remainTime: remainTime.toDouble(),
                ),
                isPaused: false,
              ),
            );
          }
        },
        onMergeStart: () {
          state = AsyncData(DownloadState.mergeDone(isCompleted: false));
        },
        onComplete: (success, hash) async {
          if (success) {
            talker.info("Transfer completed. SHA-256: $hash");
            final savePath = await getSavePath();
            ref.read(downloadHistoryCubitProvider).addDownload(
                  DownloadItem(
                    name: arg.file.name,
                    size: arg.file.size,
                    path: savePath,
                    downloadDate: DateTime.now(),
                    isCompleted: true,
                  ),
                );
            state = AsyncData(DownloadState.completed());
          } else {
            state = AsyncData(DownloadState.error("Transfer failed check sum"));
          }
        },
        onError: (err) {
          talker.error("Transfer error: $err");
          state = AsyncData(DownloadState.error(err.toString()));
        },
      );
    } catch (e) {
      talker.error("Error downloading file: $e");
      state = AsyncData(DownloadState.error(e.toString()));
    }
  }

  void cancelDownload() {
    _manager?.cancel();
    state = AsyncData(DownloadState.initial());
  }

  void pauseDownload() {
    _manager?.pause();
    final currentState = state.value;
    if (currentState != null && currentState is DownloadingState) {
      state = AsyncData(currentState.copyWith(isPaused: true));
    }
  }

  Future<void> resumeDownload() async {
    final currentState = state.value;
    if (currentState != null && currentState is DownloadingState) {
      state = AsyncData(currentState.copyWith(isPaused: false));
    }
    await startDownload();
  }

  void resetDownload() async {
    _manager?.cancel();
    state = AsyncData(DownloadState.initial());
    await startDownload();
  }

  void openFile() async =>
      openDownloadedFile(ref, arg, startDownload: startDownload);
}
