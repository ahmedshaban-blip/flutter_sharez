import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'
    show AsyncValue, AsyncData;
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/receive/state/connect_btn_state_pod.dart';

/// Connects this device to one discovered sender.
///
/// The network call is injected so the cubit stays testable: it owns the
/// connecting state and turns a throw into a failed state, exactly as the
/// Riverpod notifier did.
class ConnectCubit extends Cubit<AsyncValue<ConnectBtnState>> {
  ConnectCubit({
    required this.sender,
    required Future<ConnectBtnState> Function(SenderModel sender) onConnect,
  })  : _onConnect = onConnect,
        super(AsyncData(UnconnectedState()));

  final SenderModel sender;
  final Future<ConnectBtnState> Function(SenderModel sender) _onConnect;

  Future<void> connectToDevice() async {
    if (state.value is ConnectingState) return;
    emit(AsyncData(ConnectingState()));
    emit(await AsyncValue.guard(() => _onConnect(sender)));
  }
}
