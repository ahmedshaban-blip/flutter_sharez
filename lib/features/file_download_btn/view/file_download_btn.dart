import 'package:duration/duration.dart';
import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/file_paths_model.dart';
import 'package:flutter_sharez/features/file_download_btn/controller/file_download_pod.dart';
import 'package:flutter_sharez/features/file_download_btn/state/file_download_state.dart';
import 'package:flutter_sharez/features/file_download_btn/view/widgets/download_idle_button.dart';
import 'package:flutter_sharez/features/file_download_btn/view/widgets/download_open_button.dart';
import 'package:flutter_sharez/features/file_download_btn/view/widgets/download_paused_button.dart';
import 'package:flutter_sharez/features/file_download_btn/view/widgets/download_progress_view.dart';
import 'package:flutter_sharez/features/file_download_btn/view/widgets/download_retry_button.dart';
import 'package:flutter_sharez/features/file_download_btn/view/widgets/download_stitching_view.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';

/// The download control for one file: start, pause, resume, open or retry,
/// depending on where the transfer is.
class FileDownloadBtn extends ConsumerWidget {
  const FileDownloadBtn({super.key, required this.filepath});

  final FilePath filepath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pod = fileDownloaderPod(filepath);
    final downloadstateAsync = ref.watch(pod);

    return downloadstateAsync.easyWhen(
      data: (downloadState) => switch (downloadState) {
        InitialDownloadState() => DownloadIdleButton(
            onDownload: () async {
              HapticFeedback.lightImpact();
              await ref.read(pod.notifier).startDownload();
            },
          ),
        DownloadingState(progress: final progress, isPaused: true) =>
          DownloadPausedButton(
            percent: (progress.currentProgress * 100).toInt(),
            onResume: () {
              HapticFeedback.selectionClick();
              ref.read(pod.notifier).resumeDownload();
            },
          ),
        DownloadingState(progress: final progress, isPaused: false) =>
          DownloadProgressView(
            speed: '${FileSize.getSize(progress.speed.toInt())}/s',
            progress: progress.currentProgress,
            remaining: '${prettyDuration(
              Duration(seconds: progress.remainTime.toInt()),
              abbreviated: true,
              upperTersity: DurationTersity.minute,
            )} remaining',
            onPause: () {
              HapticFeedback.selectionClick();
              ref.read(pod.notifier).pauseDownload();
            },
          ),
        CompletedDownloadState() => DownloadOpenButton(
            onOpen: () async {
              HapticFeedback.heavyImpact();
              ref.read(pod.notifier).openFile();
            },
          ),
        ErrorDownloadState(:final message) => DownloadRetryButton(
            message: message,
            onRetry: () => ref.read(pod.notifier).resetDownload(),
          ),
        MergeDoneState(:final isCompleted) => isCompleted
            ? DownloadOpenButton(
                onOpen: () async => ref.read(pod.notifier).openFile(),
              )
            : const DownloadStitchingView(),
      },
      loadingWidget: () => const SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      errorWidget: (error, stackTrace) => DownloadRetryButton(
        message: error.toString(),
        onRetry: () => ref.read(pod.notifier).resetDownload(),
      ),
    );
  }
}
