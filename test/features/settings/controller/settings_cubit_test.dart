import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/memory_storage.dart';

/// The settings Cubit, holding the same behaviour the Riverpod notifiers had.
void main() {
  late MemoryStorage storage;
  late SettingsCubit cubit;

  setUp(() {
    storage = MemoryStorage();
    cubit = SettingsCubit(storage);
    addTearDown(cubit.close);
  });

  group('device name', () {
    test('starts empty', () {
      expect(cubit.state.deviceName, '');
    });

    test('reads a stored name', () {
      storage.values[SettingsCubit.deviceNameKey] = 'Ahmed-Laptop';
      final fresh = SettingsCubit(storage);
      addTearDown(fresh.close);
      expect(fresh.state.deviceName, 'Ahmed-Laptop');
    });

    test('set writes through and emits', () async {
      final emitted = expectLater(
        cubit.stream,
        emits(predicate<SettingsState>((s) => s.deviceName == 'Studio-PC')),
      );
      cubit.setDeviceName('Studio-PC');
      await emitted;
      expect(cubit.state.deviceName, 'Studio-PC');
      expect(storage.values[SettingsCubit.deviceNameKey], 'Studio-PC');
    });

    test('an empty name is stored as empty', () {
      cubit.setDeviceName('');
      expect(storage.values[SettingsCubit.deviceNameKey], '');
    });
  });

  group('auto-start server', () {
    test('defaults to false', () {
      expect(cubit.state.autoStartServer, isFalse);
    });

    test('reads a stored true', () {
      storage.values[SettingsCubit.autoStartKey] = true;
      final fresh = SettingsCubit(storage);
      addTearDown(fresh.close);
      expect(fresh.state.autoStartServer, isTrue);
    });

    test('set stores both ways', () {
      cubit.setAutoStartServer(true);
      expect(cubit.state.autoStartServer, isTrue);
      expect(storage.values[SettingsCubit.autoStartKey], isTrue);
      cubit.setAutoStartServer(false);
      expect(cubit.state.autoStartServer, isFalse);
      expect(storage.values[SettingsCubit.autoStartKey], isFalse);
    });
  });

  group('download path', () {
    test('defaults to null', () {
      expect(cubit.state.downloadPath, isNull);
    });

    test('set stores the path', () {
      cubit.setDownloadPath(r'C:\Users\Ahmed\Downloads');
      expect(cubit.state.downloadPath, r'C:\Users\Ahmed\Downloads');
      expect(storage.values[SettingsCubit.downloadPathKey],
          r'C:\Users\Ahmed\Downloads');
    });

    test('null clears the state but leaves the stored path', () {
      cubit.setDownloadPath(r'D:\Shared');
      cubit.setDownloadPath(null);
      expect(cubit.state.downloadPath, isNull);
      expect(storage.values[SettingsCubit.downloadPathKey], r'D:\Shared');
    });
  });

  test('state equality is by value', () {
    expect(const SettingsState(), const SettingsState());
    expect(const SettingsState(deviceName: 'a'),
        isNot(const SettingsState(deviceName: 'b')));
  });
}
