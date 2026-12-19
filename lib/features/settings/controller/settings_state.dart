import 'package:flutter/foundation.dart';

/// What the settings screen and the rest of the app read.
@immutable
class SettingsState {
  const SettingsState({
    this.deviceName = '',
    this.autoStartServer = false,
    this.downloadPath,
  });

  final String deviceName;
  final bool autoStartServer;
  final String? downloadPath;

  SettingsState copyWith({
    String? deviceName,
    bool? autoStartServer,
    String? downloadPath,
    bool clearDownloadPath = false,
  }) =>
      SettingsState(
        deviceName: deviceName ?? this.deviceName,
        autoStartServer: autoStartServer ?? this.autoStartServer,
        downloadPath:
            clearDownloadPath ? null : (downloadPath ?? this.downloadPath),
      );

  @override
  bool operator ==(Object other) =>
      other is SettingsState &&
      other.deviceName == deviceName &&
      other.autoStartServer == autoStartServer &&
      other.downloadPath == downloadPath;

  @override
  int get hashCode => Object.hash(deviceName, autoStartServer, downloadPath);
}
