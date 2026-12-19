import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncValue;
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/features/send/controller/send_gateway.dart';
import 'package:flutter_sharez/features/send/state/send_state.dart';

/// The sharing portal: starts it, stops it and pushes to a receiver.
///
/// Same behaviour as the Riverpod notifier it replaces, including the
/// automatic start and the wording of the failure message.
class SendCubit extends Cubit<AsyncValue<SendState>> {
  SendCubit(
    this._gateway, {
    required this.confirm,
    bool autoStart = true,
  }) : super(const AsyncValue.loading()) {
    if (autoStart) unawaited(startServer());
  }

  final SendGateway _gateway;

  /// Asks the user before answering a receiver, and returns the answer.
  final Future<bool> Function(ReceiverModel receiver) confirm;

  Future<void> startServer() async {
    if (isClosed) return;
    emit(const AsyncValue.loading());
    emit(await AsyncValue.guard(_start));
  }

  Future<SendState> _start() async {
    try {
      final info = await _gateway.start(confirm: confirm);
      _gateway.onStarted();
      return StartedServer(serverInfo: info);
    } on SendStartException catch (e) {
      return ServerError(
        error: 'Server cannot be started due to ${e.message}. '
            'Please make sure you have connected to wifi',
      );
    }
  }

  Future<void> stopServer() async {
    emit(const AsyncValue.loading());
    await _gateway.stop();
    if (isClosed) return;
    emit(const AsyncValue.data(StoppedServer()));
  }

  Future<void> pushTo(ReceiverModel receiver) async {
    final current = state.value;
    if (current is! StartedServer) return;
    await _gateway.push(receiver, current.serverInfo);
  }
}
