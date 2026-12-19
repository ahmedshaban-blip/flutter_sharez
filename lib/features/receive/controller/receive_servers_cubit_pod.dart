import 'dart:async';

import 'package:bonsoir/bonsoir.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/shared/api_client/dio/dio_client_provider.dart';
import 'package:network_discovery/network_discovery.dart';

/// One receive-list cubit for the app.
final receiveServersCubitProvider = Provider<ReceiveServersCubit>((ref) {
  final cubit = ReceiveServersCubit(scan: () => _scan(ref));
  ref.onDispose(cubit.close);
  return cubit;
});

/// Asks one address whether it is a sharez sender, and returns its model.
Future<SenderModel?> _probe(Ref ref, String ip, int port) async {
  try {
    final deviceAddress = 'http://$ip:$port';
    final result = await ref.read(dioProvider(deviceAddress)).get('/server');
    if (result.statusCode == 200) {
      final model = SenderModel.fromMap(result.data);
      // The reaching IP wins: older versions advertise 0.0.0.0.
      return model.copyWith(ip: ip);
    }
  } catch (e) {
    return null;
  }
  return null;
}

/// Browses mDNS and sweeps the usual ports on this subnet, de-duplicated by
/// device UUID and never including this device.
Stream<List<SenderModel>> _scan(Ref ref) async* {
  final controller = StreamController<List<SenderModel>>();
  final found = <SenderModel>[];
  final myUuid = ref.read(appStorageProvider).get(key: 'device_uuid');

  void addIfNew(SenderModel? device) {
    if (device == null || device.deviceUUID == myUuid) return;
    if (found.any((d) => d.deviceUUID == device.deviceUUID)) return;
    found.add(device);
    controller.add(List.from(found));
  }

  final localAddress = await NetworkDiscovery.discoverDeviceIpAddress();
  final subnet =
      localAddress.substring(0, localAddress.lastIndexOf('.'));
  const ports = [80, 443, 445, 8080];
  talker.info('current subnet $subnet');

  final discovery = BonsoirDiscovery(type: '_sharez._tcp');
  await discovery.initialize();

  final mdns = discovery.eventStream!.listen((event) async {
    if (event is BonsoirDiscoveryServiceFoundEvent) {
      event.service.resolve(discovery.serviceResolver);
    } else if (event is BonsoirDiscoveryServiceResolvedEvent) {
      final service = event.service;
      final ip = service.attributes['ip'] ?? service.name;
      addIfNew(await _probe(ref, ip, service.port));
    }
  });

  await discovery.start();

  final sweep = NetworkDiscovery.discoverMultiplePorts(subnet, ports).listen(
    (address) async {
      talker.info('address $address');
      if (address.ip == localAddress) return;
      await Future.wait(
        address.openPorts.map((port) async {
          addIfNew(await _probe(ref, address.ip, port));
        }),
      );
    },
    onDone: () {
      if (found.isEmpty) controller.add(const []);
    },
  );

  ref.onDispose(() {
    mdns.cancel();
    sweep.cancel();
    discovery.stop();
    controller.close();
  });

  yield* controller.stream;
}
