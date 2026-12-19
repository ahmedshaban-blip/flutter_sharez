import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/features/settings/controller/settings_pod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/memory_storage.dart';

/// Characterisation of the settings controllers as they behave today.
///
/// These lock in what the app does now so the Riverpod to Cubit conversion
/// cannot change it silently.
void main() {
  late MemoryStorage storage;
  late ProviderContainer container;

  setUp(() {
    storage = MemoryStorage();
    container = ProviderContainer(
      overrides: [appStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);
  });

  group('device name', () {
    test('starts empty when nothing is stored', () {
      expect(container.read(deviceNameProvider), '');
    });

    test('reads the stored name on first build', () {
      storage.values['device_name'] = 'Ahmed-Laptop';
      final fresh = ProviderContainer(
        overrides: [appStorageProvider.overrideWithValue(storage)],
      );
      addTearDown(fresh.dispose);
      expect(fresh.read(deviceNameProvider), 'Ahmed-Laptop');
    });

    test('set writes the name through to storage and to the state', () {
      container.read(deviceNameProvider.notifier).set('Studio-PC');
      expect(container.read(deviceNameProvider), 'Studio-PC');
      expect(storage.values['device_name'], 'Studio-PC');
    });

    test('set accepts an empty name and stores it', () {
      container.read(deviceNameProvider.notifier).set('');
      expect(container.read(deviceNameProvider), '');
      expect(storage.values['device_name'], '');
    });
  });

  group('auto-start server', () {
    test('defaults to false', () {
      expect(container.read(autoStartServerProvider), isFalse);
    });

    test('reads a stored true', () {
      storage.values['auto_start_server'] = true;
      final fresh = ProviderContainer(
        overrides: [appStorageProvider.overrideWithValue(storage)],
      );
      addTearDown(fresh.dispose);
      expect(fresh.read(autoStartServerProvider), isTrue);
    });

    test('set stores the value both ways', () {
      final notifier = container.read(autoStartServerProvider.notifier);
      notifier.set(true);
      expect(container.read(autoStartServerProvider), isTrue);
      expect(storage.values['auto_start_server'], isTrue);
      notifier.set(false);
      expect(container.read(autoStartServerProvider), isFalse);
      expect(storage.values['auto_start_server'], isFalse);
    });
  });

  group('download path', () {
    test('defaults to null', () {
      expect(container.read(downloadPathProvider), isNull);
    });

    test('set stores the path', () {
      container.read(downloadPathProvider.notifier).set(r'C:\Users\Ahmed\Downloads');
      expect(container.read(downloadPathProvider), r'C:\Users\Ahmed\Downloads');
      expect(storage.values['download_path'], r'C:\Users\Ahmed\Downloads');
    });

    test('set(null) clears the state but leaves the stored path untouched', () {
      final notifier = container.read(downloadPathProvider.notifier);
      notifier.set(r'D:\Shared');
      notifier.set(null);
      expect(container.read(downloadPathProvider), isNull);
      expect(storage.values['download_path'], r'D:\Shared');
    });
  });
}
