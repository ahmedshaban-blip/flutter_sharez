import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';

/// Every dialog route opens the same way: a [DialogRoute] over the page it
/// was asked for.
Route<T> _dialogRoute<T>(
  BuildContext context,
  Widget child,
  AutoRoutePage<T> page,
) =>
    DialogRoute<T>(
      context: context,
      settings: page,
      builder: (_) => child,
    );

/// The app's routes: the shell with send and receive, the downloads and
/// settings pages, and the dialogs that open over them.
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  late final List<AutoRoute> routes = [
    AutoRoute(
      page: HomeRoute.page,
      path: '/',
      initial: true,
      children: [
        AutoRoute(
          page: SendRoute.page,
          path: 'send',
          initial: true,
          children: [
            RedirectRoute(
              path: '',
              redirectTo: 'sendState',
            ),
            AutoRoute(
              page: FileSelectorRoute.page,
              path: 'selectFiles',
            ),
            AutoRoute(
              page: SendStateRoute.page,
              path: 'sendState',
            ),
          ],
        ),
        AutoRoute(
          page: ReceiveRoute.page,
          path: 'receive',
          children: [
            RedirectRoute(
              path: '',
              redirectTo: 'receiveState',
            ),
            AutoRoute(
              page: ReceiveStateRoute.page,
              path: 'receiveState',
            ),
            AutoRoute(
              page: DeviceShareRoute.page,
              path: 'deviceShare',
              children: [
                AutoRoute(
                  page: DeviceInfoTabRoute.page,
                  path: 'info',
                ),
                AutoRoute(
                  page: SenderFilesTabRoute.page,
                  path: 'senderFiles',
                ),
                AutoRoute(
                  page: FileSelectorRoute.page,
                  path: 'myFiles',
                ),
              ],
            ),
          ],
        )
      ],
    ),
    AutoRoute(
      page: DownloadsRoute.page,
      path: '/download',
    ),
    AutoRoute(
      page: SettingsRoute.page,
      path: '/settings',
    ),
    CustomRoute(
      page: ConfirmConnectionDialogRoute.page,
      path: '/confirmation',
      customRouteBuilder: _dialogRoute,
    ),
    CustomRoute(
      page: QrScanRoute.page,
      path: '/qrScanner',
      customRouteBuilder: _dialogRoute,
    ),
    CustomRoute(
      page: ManualConnectRoute.page,
      path: '/manualConnect',
      customRouteBuilder: _dialogRoute,
    ),
    CustomRoute(
      page: HelpDialogRoute.page,
      path: '/helpDialog',
      customRouteBuilder: _dialogRoute,
    ),
    CustomRoute(
      page: ChangelogRoute.page,
      path: '/changeLog',
      customRouteBuilder: _dialogRoute,
    ),
    CustomRoute(
      page: StopServerActionDialogRoute.page,
      path: '/stopServerActionDialog',
      customRouteBuilder: _dialogRoute,
    ),
  ];
}
