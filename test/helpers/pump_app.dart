import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';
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
