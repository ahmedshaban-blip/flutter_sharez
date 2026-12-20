// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart' hide AppLocaleUtils;
import 'package:flutter_sharez/core/router/auto_route_observer.dart';
import 'package:flutter_sharez/core/router/router.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/core/theme/app_theme.dart';
import 'package:flutter_sharez/core/theme/theme_cubit.dart';
import 'package:flutter_sharez/core/theme/theme_cubit_pod.dart';
import 'package:flutter_sharez/core/theme/theme_state.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit.dart';
import 'package:flutter_sharez/features/connection_status/controller/lan_status_cubit_pod.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit_pod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit_pod.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/send_cubit_pod.dart';
import 'package:flutter_sharez/features/receive/controller/receive_servers_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit.dart';
import 'package:flutter_sharez/features/send/controller/receiver_discovery_cubit_pod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_cubit_pod.dart';
import 'package:flutter_sharez/features/settings/controller/current_version_cubit.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/changelog_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit_pod.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit_pod.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';

import 'package:flutter_sharez/app/wrapper/app_wrapper.dart';
import 'package:flutter_sharez/shared/helper/global_helper.dart';
import 'package:flutter_sharez/translation_pod.dart';


/// Global wrapper that integrates Responsive Framework scaling with Shadcn UI breakpoint detection
///This class holds Material App or Router with routing, theming and locale setup.
class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> with GlobalHelper {
  @override
  Widget build(BuildContext context) {
    final approuter = ref.watch(autorouterProvider);
    final themeCubit = ref.watch(themeCubitProvider);

    // The theme is read inside the builder, so a mode or accent chosen in
    // settings reaches every screen on the next frame instead of on the next
    // launch.
    return BlocProvider<ThemeCubit>.value(
      value: themeCubit,
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) => _buildApp(approuter, themeState),
      ),
    );
  }

  Widget _buildApp(AppRouter approuter, ThemeState themeState) {
    final themeMode = themeState.mode;
    return ShadApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Quvlox Share',
      themeMode: themeMode,
      materialThemeBuilder: (context, theme) {
        return theme.brightness == Brightness.light
            ? Themes.theme(themeState.scheme(Brightness.light))
            : Themes.darkTheme(themeState.scheme(Brightness.dark));
      },
      theme: themeState.accentState.getShadTheme(Brightness.light),
      darkTheme: themeState.accentState.getShadTheme(Brightness.dark),
      routerConfig: approuter.config(
        navRestorationScopeId: "app",
        placeholder: (context) => const SizedBox.shrink(),
        navigatorObservers: () => [RouterObserver()],
        includePrefixMatches: true,
        rebuildStackOnDeepLink: true,
      ),
      locale: ref.watch(translationsPod).$meta.locale.flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => MultiBlocProvider(
        providers: [
          BlocProvider<LanStatusCubit>.value(
            value: ref.watch(lanStatusCubitProvider),
          ),
          BlocProvider<SettingsCubit>.value(
            value: ref.watch(settingsCubitProvider),
          ),
          BlocProvider<DownloadHistoryCubit>.value(
            value: ref.watch(downloadHistoryCubitProvider),
          ),
          BlocProvider<TransferLogCubit>.value(
            value: ref.watch(transferLogCubitProvider),
          ),
          BlocProvider<SelectedFilesCubit>.value(
            value: ref.watch(selectedFilesCubitProvider),
          ),
          BlocProvider<ReceiverDiscoveryCubit>.value(
            value: ref.watch(receiverDiscoveryCubitProvider),
          ),
          BlocProvider<ReceiveServersCubit>.value(
            value: ref.watch(receiveServersCubitProvider),
          ),
          BlocProvider<SendCubit>.value(value: ref.watch(sendCubitProvider)),
          BlocProvider<UpdateCubit>.value(value: ref.watch(updateCubitProvider)),
          BlocProvider<SharedHistoryCubit>.value(
            value: ref.watch(sharedHistoryCubitProvider),
          ),
          BlocProvider<ChangelogCubit>.value(
            value: ref.watch(changelogCubitProvider),
          ),
          BlocProvider<CurrentVersionCubit>.value(
            value: ref.watch(currentVersionCubitProvider),
          ),
        ],
        child: AppWrapper(
          currentTheme: themeMode,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}
