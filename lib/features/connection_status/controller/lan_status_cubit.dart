import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/connection_status/state/lan_status.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';

/// Reads this device's addresses and keeps the answer fresh, so a screen can
/// say honestly whether another device on the network can reach this one.
///
/// A [interval] of [Duration.zero] reads once and again only on [refresh],
/// which is what a test wants: no timer left running behind it.
class LanStatusCubit extends Cubit<LanStatus> {
  LanStatusCubit({
    Future<List<LocalAddress>> Function()? read,
    Duration interval = const Duration(seconds: 5),
  })  : _read = read ?? readLocalAddresses,
        _interval = interval,
        super(const LanStatus()) {
    unawaited(refresh());
    if (_interval > Duration.zero) {
      _timer = Timer.periodic(_interval, (_) => unawaited(refresh()));
    }
  }

  final Future<List<LocalAddress>> Function() _read;
  final Duration _interval;
  Timer? _timer;

  /// The device's own addresses, or none when the system will not say.
  static Future<List<LocalAddress>> readLocalAddresses() async {
    final result = await listLocalAddresses();
    return result.when((addresses) => addresses, (_) => const []);
  }

  Future<void> refresh() async {
    List<LocalAddress> addresses;
    try {
      addresses = await _read();
    } catch (_) {
      // The system refused to list the interfaces; that is not a network a
      // peer could reach either.
      addresses = const [];
    }
    if (isClosed) return;
    emit(LanStatus(addresses: addresses, checked: true));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    _timer = null;
    return super.close();
  }
}
