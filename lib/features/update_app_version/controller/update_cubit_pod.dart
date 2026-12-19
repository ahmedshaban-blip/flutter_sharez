import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/update_model.dart';
import 'package:flutter_sharez/features/settings/controller/current_version_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/changelog_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/data/update_source.dart';
import 'package:flutter_sharez/shared/api_client/dio/dio_client_provider.dart';

/// The real update source, wired to the two hosts the app already used.
final updateSourceProvider = Provider<UpdateSource>((ref) {
  return RemoteUpdateSource(
    api: ref.watch(
      dioProvider('https://api.github.com/repos/Shreemanarjun/flutter_sharez'),
    ),
    raw: ref.watch(
      dioProvider(
          'https://raw.githubusercontent.com/Shreemanarjun/flutter_sharez/main'),
    ),
  );
});

final updateCubitProvider = Provider<UpdateCubit>((ref) {
  final cubit = UpdateCubit(ref.watch(updateSourceProvider));
  ref.onDispose(cubit.close);
  return cubit;
});

final changelogCubitProvider = Provider<ChangelogCubit>((ref) {
  final cubit = ChangelogCubit(ref.watch(updateSourceProvider));
  ref.onDispose(cubit.close);
  return cubit;
});

final currentVersionCubitProvider = Provider<CurrentVersionCubit>((ref) {
  final cubit = CurrentVersionCubit(ref.watch(updateSourceProvider));
  ref.onDispose(cubit.close);
  return cubit;
});

/// Every update check result, so a screen can listen without a context.
final updateStreamProvider = StreamProvider<AsyncValue<UpdateModel?>>(
  (ref) => ref.watch(updateCubitProvider).stream,
  name: 'updateStreamProvider',
);
