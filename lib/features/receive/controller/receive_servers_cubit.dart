import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncValue;
import 'package:flutter_sharez/data/model/sender_model.dart';

/// The devices on this network that answered as a sharez receiver.
///
/// Scanning is injected so the cubit can be tested without a network: it owns
/// the loading state, the list, the error and the subscription lifetime.
class ReceiveServersCubit extends Cubit<AsyncValue<List<SenderModel>>> {
  ReceiveServersCubit({
    required Stream<List<SenderModel>> Function() scan,
  })  : _scan = scan,
        super(const AsyncValue.loading());

  final Stream<List<SenderModel>> Function() _scan;
  StreamSubscription<List<SenderModel>>? _sub;
  bool _started = false;

  /// Starts scanning the first time a screen asks, and never twice.
  void ensureStarted() {
    if (_started) return;
    _started = true;
    unawaited(rescan());
  }

  /// Scans again from scratch; completes when the first list arrives.
  Future<void> rescan() async {
    _started = true;
    unawaited(_sub?.cancel());
    _sub = null;
    if (isClosed) return;
    emit(const AsyncValue.loading());

    final first = Completer<void>();
    _sub = _scan().listen(
      (devices) {
        emit(AsyncValue.data(List.from(devices)));
        if (!first.isCompleted) first.complete();
      },
      onError: (Object e, StackTrace st) {
        emit(AsyncValue.error(e, st));
        if (!first.isCompleted) first.complete();
      },
    );
    return first.future;
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
