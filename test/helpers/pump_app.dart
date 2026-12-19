import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_gateway.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';

import 'memory_storage.dart';

extension PumpApp on WidgetTester {
  /// Pumps [widget] inside the app's translations and both app-wide cubits,
  /// so a screen that reads settings or the theme works in a test.
  Future<void> pumpApp(Widget widget) {
    final storage = MemoryStorage();
    return pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(storage)),
          BlocProvider<SettingsCubit>(create: (_) => SettingsCubit(storage)),
          BlocProvider<DownloadHistoryCubit>(
            create: (_) => DownloadHistoryCubit(storage),
          ),
          BlocProvider<TransferLogCubit>(create: (_) => TransferLogCubit()),
          BlocProvider<SelectedFilesCubit>(create: (_) => SelectedFilesCubit()),
          BlocProvider<ReceiverDiscoveryCubit>(
            create: (_) => ReceiverDiscoveryCubit(storage),
          ),
          BlocProvider<ReceiveServersCubit>(
            create: (_) => ReceiveServersCubit(
              scan: () => const Stream<List<SenderModel>>.empty(),
            ),
          ),
          BlocProvider<SendCubit>(
            create: (_) => SendCubit(
              _NoopSendGateway(),
              confirm: (_) async => false,
              autoStart: false,
            ),
          ),
        ],
        child: TranslationProvider(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            supportedLocales: AppLocaleUtils.supportedLocales,
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: widget,
          ),
        ),
      ),
    );
  }
}

/// A send gateway that never touches the network, for screens pumped in tests.
class _NoopSendGateway implements SendGateway {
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
