import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/app/view/app.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/core/theme/theme_cubit_pod.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit_pod.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit_pod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit_pod.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/send_gateway.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit_pod.dart';
import 'package:flutter_sharez/features/settings/controller/current_version_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit_pod.dart';
import 'package:flutter_sharez/features/update_app_version/controller/changelog_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit_pod.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_update_source.dart';
import 'memory_storage.dart';

/// The real [App], with every provider that would touch the network, the disk
/// or a platform channel replaced, so the whole widget tree runs in a test.
///
/// Returns the storage the app reads, so a test can check what was saved.
class PumpedApp {
  PumpedApp(this.tester, this.storage, this.themeCubit, this.lanStatusCubit);

  final WidgetTester tester;
  final MemoryStorage storage;
  final ThemeCubit themeCubit;
  final LanStatusCubit lanStatusCubit;

  /// Taps and lets the frame settle, swallowing the debug-only framework
  /// notices the app's own cards raise (a ListTile inside a decorated card),
  /// which have nothing to do with what a test is checking.
  Future<void> tap(Finder finder) async {
    await tester.tap(finder);
    await settle(20);
  }

  /// Lets the deferred pages finish loading and the first frame settle.
  final List<Object> errors = [];

  Future<void> settle([int frames = 12]) async {
    for (var i = 0; i < frames; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      final error = tester.takeException();
      if (error != null) errors.add(error);
    }
  }
}

/// A Wi-Fi address, so the status banner stays quiet in an unrelated test.
const List<LocalAddress> wifiOnly = [
  LocalAddress(address: '192.168.1.24', interfaceName: 'Wi-Fi'),
];

Future<PumpedApp> pumpFullApp(
  WidgetTester tester, {
  List<LocalAddress> lanAddresses = wifiOnly,
  Translations? translations,
}) async {
  final storage = MemoryStorage();
  final themeCubit = ThemeCubit(storage);
  final lanStatusCubit = LanStatusCubit(
    read: () async => lanAddresses,
    interval: Duration.zero,
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appStorageProvider.overrideWithValue(storage),
        translationsPod.overrideWith((ref) => translations ?? AppLocale.en.buildSync()),
        themeCubitProvider.overrideWithValue(themeCubit),
        lanStatusCubitProvider.overrideWithValue(lanStatusCubit),
        settingsCubitProvider.overrideWithValue(SettingsCubit(storage)),
        downloadHistoryCubitProvider
            .overrideWithValue(DownloadHistoryCubit(storage)),
        sharedHistoryCubitProvider
            .overrideWithValue(SharedHistoryCubit(storage)),
        transferLogCubitProvider.overrideWithValue(TransferLogCubit()),
        selectedFilesCubitProvider.overrideWithValue(SelectedFilesCubit()),
        receiverDiscoveryCubitProvider
            .overrideWithValue(ReceiverDiscoveryCubit(storage)),
        receiveServersCubitProvider.overrideWithValue(
          ReceiveServersCubit(scan: () => const Stream<List<Never>>.empty()),
        ),
        sendCubitProvider.overrideWithValue(
          SendCubit(
            _OfflineSendGateway(),
            confirm: (_) async => false,
            autoStart: false,
          ),
        ),
        updateCubitProvider
            .overrideWithValue(UpdateCubit(FakeUpdateSource(), autoCheck: false)),
        changelogCubitProvider.overrideWithValue(ChangelogCubit(FakeUpdateSource())),
        currentVersionCubitProvider
            .overrideWithValue(CurrentVersionCubit(FakeUpdateSource())),
      ],
      child: const App(),
    ),
  );
  final pumped = PumpedApp(tester, storage, themeCubit, lanStatusCubit);
  await pumped.settle();
  return pumped;
}

/// A send gateway that never opens a socket, for a pumped app in a test.
class _OfflineSendGateway implements SendGateway {
  @override
  Future<ServerInfo> start({
    required Future<bool> Function(ReceiverModel receiver) confirm,
  }) async =>
      throw const SendStartException('no server in a test');

  @override
  Future<void> stop() async {}

  @override
  void onStarted() {}

  @override
  Future<void> push(ReceiverModel receiver, ServerInfo info) async {}
}
