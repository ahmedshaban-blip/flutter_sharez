import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncValue;
import 'package:flutter_sharez/features/update_app_version/data/update_source.dart';

/// The version string shown on the about tile.
class CurrentVersionCubit extends Cubit<AsyncValue<String?>> {
  CurrentVersionCubit(this._source) : super(const AsyncValue.loading());

  final UpdateSource _source;
  bool _loaded = false;

  Future<void> load() async {
    _loaded = true;
    emit(const AsyncValue.loading());
    final result = await AsyncValue.guard(_source.currentVersion);
    if (!isClosed) emit(result);
  }

  void ensureLoaded() {
    if (_loaded) return;
    load();
  }
}
