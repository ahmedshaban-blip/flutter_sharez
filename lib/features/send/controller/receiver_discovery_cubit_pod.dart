import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';

/// One discovery cubit for the app, started by whoever needs it.
final receiverDiscoveryCubitProvider = Provider<ReceiverDiscoveryCubit>((ref) {
  final cubit = ReceiverDiscoveryCubit(ref.read(appStorageProvider));
  ref.onDispose(cubit.close);
  return cubit;
});
