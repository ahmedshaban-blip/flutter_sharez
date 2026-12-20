import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit.dart';

/// One LanStatusCubit for the app: handed to BlocProvider at the root for
/// widgets, and reachable from Riverpod for code without a context.
final lanStatusCubitProvider = Provider<LanStatusCubit>((ref) {
  final cubit = LanStatusCubit();
  ref.onDispose(cubit.close);
  return cubit;
});
