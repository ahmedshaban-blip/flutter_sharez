import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';

/// One ThemeCubit for the app: handed to BlocProvider at the root for
/// widgets, and reachable from Riverpod for code without a context.
final themeCubitProvider = Provider<ThemeCubit>((ref) {
  final cubit = ThemeCubit(ref.read(appStorageProvider));
  ref.onDispose(cubit.close);
  return cubit;
});
