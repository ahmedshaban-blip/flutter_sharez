import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/shared/pods/locale_cubit.dart';

/// One locale cubit for the app.
final localeCubitProvider = Provider<LocaleCubit>((ref) {
  final cubit = LocaleCubit(ref.read(appStorageProvider));
  ref.onDispose(cubit.close);
  return cubit;
});
