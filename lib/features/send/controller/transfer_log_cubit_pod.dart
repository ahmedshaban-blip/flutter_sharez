import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';

/// One TransferLogCubit for the app: provided by BlocProvider at the root for
/// widgets, and reachable from Riverpod inside the sender service.
final transferLogCubitProvider = Provider<TransferLogCubit>((ref) {
  final cubit = TransferLogCubit();
  ref.onDispose(cubit.close);
  return cubit;
});
