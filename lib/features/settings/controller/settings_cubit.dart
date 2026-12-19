import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/core/local_storage/app_storage.dart';
import 'package:flutter_sharez/features/settings/controller/settings_state.dart';

/// Device name, auto-start and the download folder.
///
/// Behaviour is the one the Riverpod notifiers had, key for key, so a stored
/// preference survives the conversion:
///   device_name        string, empty when never set
///   auto_start_server  bool, false when never set
///   download_path      string or absent
///
/// One quirk is kept on purpose: clearing the download path clears the state
/// but leaves the stored value alone, which is what the app did before.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._storage) : super(_read(_storage));

  final AppStorage _storage;

  static const String deviceNameKey = 'device_name';
  static const String autoStartKey = 'auto_start_server';
  static const String downloadPathKey = 'download_path';

  static SettingsState _read(AppStorage storage) => SettingsState(
        deviceName: storage.get(key: deviceNameKey) ?? '',
        autoStartServer: storage.getBool(key: autoStartKey) ?? false,
        downloadPath: storage.get(key: downloadPathKey),
      );

  void setDeviceName(String name) {
    _storage.put(key: deviceNameKey, value: name);
    emit(state.copyWith(deviceName: name));
  }

  void setAutoStartServer(bool value) {
    _storage.putBool(key: autoStartKey, value: value);
    emit(state.copyWith(autoStartServer: value));
  }

  void setDownloadPath(String? path) {
    if (path != null) {
      _storage.put(key: downloadPathKey, value: path);
    }
    emit(path == null
        ? state.copyWith(clearDownloadPath: true)
        : state.copyWith(downloadPath: path));
  }
}
