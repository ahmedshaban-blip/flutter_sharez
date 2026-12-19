import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/data/service/sender/sender_service_pod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_gateway.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit_pod.dart';
import 'package:flutter_sharez/shared/api_client/dio/dio_client_provider.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';

/// One send cubit for the app, started as soon as it is provided.
final sendCubitProvider = Provider<SendCubit>((ref) {
  final cubit = SendCubit(
    _RiverpodSendGateway(ref),
    confirm: (receiver) => _confirmReceiver(ref, receiver),
  );
  ref.onDispose(cubit.close);
  return cubit;
});

/// The real gateway: the sender service, the push call and the side effects.
class _RiverpodSendGateway implements SendGateway {
  _RiverpodSendGateway(this._ref);

  final Ref _ref;

  @override
  Future<ServerInfo> start({
    required Future<bool> Function(ReceiverModel receiver) confirm,
  }) async {
    final service = _ref.read(senderServicePod);
    final result = await service.startServer(onCheckServerCalled: confirm);
    return result.when<ServerInfo>(
      (_) => service.getServerInfo(),
      (error) => throw SendStartException(error.message),
    );
  }

  @override
  Future<void> stop() => _ref.read(senderServicePod).stopServer();

  @override
  void onStarted() {
    _ref
        .read(sharedHistoryCubitProvider)
        .addSharedFiles(_ref.read(paltformFilesPod));
    _ref.read(transferLogCubitProvider).start(DateTime.now());
  }

  @override
  Future<void> push(ReceiverModel receiver, ServerInfo info) async {
    final ips = await getAllIPs();
    final myIp = ips.when((success) => success.first, (error) => '');

    final senderModel = SenderModel(
      ip: myIp,
      port: info.port,
      filesCount: _ref.read(selectedFilesCubitProvider).state.length,
      host: info.host,
      deviceName: info.deviceName,
      deviceUUID: info.deviceUUID,
      os: info.os,
      version: info.version,
    );

    try {
      final dio = _ref.read(dioProvider('http://${receiver.ip}:${receiver.port}'));
      await dio.post('/push', data: senderModel.toMap());
    } catch (_) {
      // The receiver is gone or refused; the button simply stays as it was.
    }
  }
}

/// Asks the user whether to accept a receiver, and opens its files when yes.
Future<bool> _confirmReceiver(Ref ref, ReceiverModel receiver) async {
  final answer = await ref.read(autorouterProvider).navigate(
        ConfirmConnectionDialogRoute(
          receiverModel: receiver,
          onCofirmation: (accepted) {
            if (accepted == true) {
              ref.read(autorouterProvider).navigate(
                    DeviceShareRoute(
                      senderModel: SenderModel(
                        ip: receiver.ip,
                        port: receiver.port,
                        filesCount: 0,
                        host: receiver.host,
                        deviceName: receiver.host,
                        deviceUUID: receiver.deviceUUID,
                        os: receiver.os,
                        version: receiver.version,
                      ),
                    ),
                  );
            }
          },
        ),
      );
  return answer is bool ? answer : false;
}
