import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';

/// One DownloadHistoryCubit for the app: BlocProvider at the root for
/// widgets, and reachable from Riverpod for notifiers without a context.
final downloadHistoryCubitProvider = Provider<DownloadHistoryCubit>((ref) {
  final cubit = DownloadHistoryCubit(ref.read(appStorageProvider));
  ref.onDispose(cubit.close);
  return cubit;
});
