import 'dart:io';

import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

/// The name and stable id this device broadcasts to other devices.
class SenderIdentity {
  const SenderIdentity({required this.deviceName, required this.deviceUUID});

  final String deviceName;
  final String deviceUUID;

  /// Reads both from local storage, generating and persisting them the first
  /// time this device shares anything.
  factory SenderIdentity.fromStorage(Ref ref) {
    final storage = ref.read(appStorageProvider);
    var uuid = storage.get(key: 'device_uuid');
    if (uuid == null) {
      uuid = const Uuid().v4();
      storage.put(key: 'device_uuid', value: uuid);
    }

    var name = storage.get(key: 'device_name');
    if (name == null) {
      final random =
          DateTime.now().millisecondsSinceEpoch.toString().substring(9);
      name = "${Platform.operatingSystem}-$random";
      storage.put(key: 'device_name', value: name);
    }

    return SenderIdentity(deviceName: name, deviceUUID: uuid);
  }
}
