import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';

/// Raised when the portal cannot come up at all.
class SendStartException implements Exception {
  const SendStartException(this.message);

  final String message;

  @override
  String toString() => 'SendStartException($message)';
}

/// Everything [SendCubit] needs from the outside world: the server, the push
/// call, the side effects of a started portal and this device's own model.
abstract class SendGateway {
  /// Starts the portal. [confirm] is asked before any receiver is answered.
  Future<ServerInfo> start({
    required Future<bool> Function(ReceiverModel receiver) confirm,
  });

  Future<void> stop();

  /// Tells a receiver that this device has files for it.
  Future<void> push(ReceiverModel receiver, ServerInfo info);

  /// Runs when the portal came up: history and transfer log.
  void onStarted();
}
