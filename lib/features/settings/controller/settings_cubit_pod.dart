import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';

/// One SettingsCubit for the whole app.
///
/// It is handed to BlocProvider at the root so widgets can use BlocBuilder,
/// and it is also reachable from Riverpod-only code (services and notifiers
/// that have a ref but no context) until those move to Cubit too.
final settingsCubitProvider = Provider<SettingsCubit>((ref) {
  final cubit = SettingsCubit(ref.read(appStorageProvider));
  ref.onDispose(cubit.close);
  return cubit;
});
