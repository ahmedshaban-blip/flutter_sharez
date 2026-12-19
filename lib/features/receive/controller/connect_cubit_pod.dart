import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/data/service/receive/push_receiver_service.dart';
import 'package:flutter_sharez/data/service/receiver/receiver_service_pod.dart';
import 'package:flutter_sharez/features/receive/controller/connect_cubit.dart';
import 'package:flutter_sharez/features/receive/state/connect_btn_state_pod.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';

/// One connect cubit per discovered sender, kept alive while its button is on
/// screen. The connect request itself lives here, where the services are.
final connectCubitProvider =
    Provider.autoDispose.family<ConnectCubit, SenderModel>((ref, sender) {
  final cubit = ConnectCubit(
    sender: sender,
    onConnect: (target) async {
      final dioCT = CancelToken();
      final storage = ref.read(appStorageProvider);
      final uuid = storage.get(key: 'device_uuid') ?? '';
      final ipRes = await getAllIPs();
      final myIp = ipRes.when((success) => success.first, (error) => '');

      final localPort = ref.read(pushReceiverProvider).port ?? 0;
      final result = await ref.read(receiverServicePod).connectToDevice(
            ip: target.ip,
            port: target.port.toString(),
            currentIP: myIp,
            localPort: localPort,
            deviceUUID: uuid,
            cancelToken: dioCT,
          );
      return result.when(
        (isAccepted) => ConenctionAcceptanceState(isAccepted: isAccepted),
        (error) => ConnectionFailedState(message: error.message),
      );
    },
  );
  ref.onDispose(cubit.close);
  return cubit;
});
