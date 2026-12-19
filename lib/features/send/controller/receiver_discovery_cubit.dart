import 'dart:async';

import 'package:bonsoir/bonsoir.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'
    show AsyncValue, AsyncData, AsyncError, AsyncLoading;
import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/core/local_storage/app_storage.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/features/send/controller/receiver_mapping.dart';

/// Browses the local network for devices that run the push receiver.
///
/// Same behaviour as the Riverpod notifier: one discovery at a time, resolved
/// services mapped through [receiverFromService], errors surfaced as
/// AsyncError with the browser stopped.
class ReceiverDiscoveryCubit
    extends Cubit<AsyncValue<List<ReceiverModel>>> {
  ReceiverDiscoveryCubit(this._storage) : super(const AsyncLoading());

  final AppStorage _storage;
  final _found = <ReceiverModel>[];
  BonsoirDiscovery? _discovery;
  StreamSubscription? _subscription;

  String get _selfUuid => _storage.get(key: 'device_uuid') ?? '';

  bool _started = false;

  /// Starts the browser the first time a screen asks for it, and does nothing
  /// afterwards, so rebuilding the view never opens a second browser.
  void ensureStarted() {
    if (_started) return;
    _started = true;
    start();
  }

  Future<void> start() async {
    talker.info('Starting Receiver Discovery (Cubit Version)...');
    try {
      _cleanup();
      _discovery = BonsoirDiscovery(type: '_sharezpush._tcp');
      await _discovery!.initialize();

      _subscription = _discovery!.eventStream!.listen(
        (event) {
          if (event is BonsoirDiscoveryServiceFoundEvent) {
            event.service.resolve(_discovery!.serviceResolver);
          } else if (event is BonsoirDiscoveryServiceResolvedEvent) {
            final service = event.service;
            final receiver = receiverFromService(
              serviceName: service.name,
              port: service.port,
              attributes: service.attributes,
              selfUuid: _selfUuid,
              knownUuids: _found.map((r) => r.deviceUUID),
            );
            if (receiver != null) {
              _found.add(receiver);
              emit(AsyncData(List.from(_found)));
            }
          }
        },
        onError: (Object e, StackTrace st) {
          talker.error('mDNS Discovery Stream error: $e', e, st);
          emit(AsyncError(e, st));
          _cleanup();
        },
      );

      await _discovery!.start();
    } catch (e, st) {
      talker.error('Failed to start Receiver Discovery: $e', e, st);
      emit(AsyncError(e, st));
      _cleanup();
    }
  }

  void _cleanup() {
    _subscription?.cancel();
    _discovery?.stop();
    _subscription = null;
    _discovery = null;
  }

  /// Manually restart the discovery process.
  Future<void> restart() async {
    _started = true;
    _found.clear();
    emit(const AsyncLoading());
    await start();
  }

  @override
  Future<void> close() {
    _cleanup();
    return super.close();
  }
}
