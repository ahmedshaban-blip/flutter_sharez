// coverage:ignore-file

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/shared/helper/app_flash.dart';
import 'package:flutter_sharez/shared/helper/app_overlay.dart';

///The mixin screens use for dialogs, overlays, bottom sheets and snackbars
///which are disposed together with the screen.
///
///The widgets themselves live in app_overlay.dart and app_flash.dart; this
///mixin only binds them to the screen's context and lifecycle.
mixin GlobalHelper<T extends StatefulWidget> on State<T> {
  final AppOverlayController _overlay = AppOverlayController();
  Completer completer = Completer();

  void showCustomOverlay({
    required BuildContext context,
    required WidgetBuilder builder,
  }) =>
      _overlay.show(context: context, builder: builder);

  void showCProgressOverlay({
    required BuildContext context,
    required TickerProvider vsync,
  }) =>
      _overlay.showProgress(context: context, vsync: vsync);

  set updateProgress(double value) => _overlay.progress = value;

  void hideOverlay() => _overlay.hide();

  Future<T?> showCustomBottomSheet({
    required BuildContext context,
    required WidgetBuilder builder,
    double? elevation,
  }) {
    return showModalBottomSheet(
      context: context,
      builder: builder,
      enableDrag: false,
      elevation: elevation,
    );
  }

  void hideBottomSheet({
    required BuildContext context,
  }) {
    Navigator.of(context).pop();
  }

  void hideDialog() {
    Navigator.of(context).pop();
  }

  void showFlashOverlay({
    required Widget content,
    Widget? title,
    Widget? icon,
  }) {
    completer = showPersistentFlash(
      context: context,
      content: content,
      title: title,
      icon: icon,
    );
  }

  void showErrorSnack({required Widget child}) =>
      showToneBar<T>(context: context, tone: FlashTone.error, child: child);

  void showInfoSnack({required Widget child}) =>
      showToneBar<T>(context: context, tone: FlashTone.info, child: child);

  void showSuccessSnack({required Widget child}) =>
      showToneBar<T>(context: context, tone: FlashTone.success, child: child);

  void hideFlashOverlay() {
    if (!completer.isCompleted) {
      completer.complete();
    }
  }

  void hideKeyboard() {
    if (context.mounted) {
      final currentFocus = FocusScope.of(context);
      if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
        FocusManager.instance.primaryFocus?.unfocus();
      }
    }
  }

  Future<void> copyToClipBoard(
      {required String text, required String message}) async {
    talker.debug('copy clipbaord');
    await Clipboard.setData(ClipboardData(text: text)).then((value) =>
        showInfoSnack(
            child: Text(message,
                style: const TextStyle(fontWeight: FontWeight.bold))));
  }

  @override
  void dispose() {
    hideFlashOverlay();
    hideOverlay();
    super.dispose();
  }
}
