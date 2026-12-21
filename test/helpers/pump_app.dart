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
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/current_version_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/changelog_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart' hide AppLocaleUtils;

import 'fake_update_source.dart';
import 'memory_storage.dart';

extension PumpApp on WidgetTester {
  /// Pumps [widget] inside the app's translations and both app-wide cubits,
  /// so a screen that reads settings or the theme works in a test.
  Future<void> pumpApp(Widget widget, {Locale? locale, bool shad = false}) {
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
          BlocProvider<UpdateCubit>(
            create: (_) => UpdateCubit(FakeUpdateSource(), autoCheck: false),
          ),
          BlocProvider<SharedHistoryCubit>(
            create: (_) => SharedHistoryCubit(storage),
          ),
          BlocProvider<ChangelogCubit>(
            create: (_) => ChangelogCubit(FakeUpdateSource()),
          ),
          BlocProvider<CurrentVersionCubit>(
            create: (_) => CurrentVersionCubit(FakeUpdateSource()),
          ),
        ],
        child: TranslationProvider(
          child: shad
              ? ShadApp(
                  debugShowCheckedModeBanner: false,
                  locale: locale,
                  supportedLocales: AppLocaleUtils.supportedLocales,
                  localizationsDelegates: GlobalMaterialLocalizations.delegates,
                  home: widget,
                )
              : MaterialApp(
                  debugShowCheckedModeBanner: false,
                  locale: locale,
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
