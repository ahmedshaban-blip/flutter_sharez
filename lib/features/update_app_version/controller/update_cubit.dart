import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncValue;
import 'package:flutter_sharez/data/model/update_model.dart';
import 'package:flutter_sharez/features/update_app_version/data/update_source.dart';
import 'package:flutter_sharez/shared/helper/version.dart';

/// Is there a newer release than the one running?
///
/// Same rule as before: compare the running version with the release tag and
/// report the release only when it is newer.
class UpdateCubit extends Cubit<AsyncValue<UpdateModel?>> {
  UpdateCubit(this._source, {bool autoCheck = true})
      : super(const AsyncValue.loading()) {
    if (autoCheck) unawaited(check());
  }

  final UpdateSource _source;

  Future<UpdateModel?> check() async {
    if (isClosed) return null;
    emit(const AsyncValue.loading());
    final result = await AsyncValue.guard(_check);
    if (!isClosed) emit(result);
    return result.value;
  }

  Future<UpdateModel?> _check() async {
    final latest = await _source.latestRelease();
    if (latest == null) return null;

    final running = (await _source.currentVersion())?.replaceFirst('v', '');
    if (running == null) return null;

    final available =
        Version.parse(running) < Version.parse(latest.name.replaceFirst('v', ''));
    return available ? latest : null;
  }
}
