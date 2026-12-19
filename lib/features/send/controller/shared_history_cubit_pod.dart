import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';

/// One shared-history cubit for the app.
final sharedHistoryCubitProvider = Provider<SharedHistoryCubit>((ref) {
  final cubit = SharedHistoryCubit(ref.read(appStorageProvider));
  ref.onDispose(cubit.close);
  return cubit;
});
