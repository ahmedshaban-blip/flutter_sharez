import 'dart:async';

import 'package:flash/flash.dart';
import 'package:flash/flash_helper.dart';
import 'package:flutter/material.dart';

/// Which tone a flash bar is shown in. The tone picks the icon, the indicator
/// colour and the bar style, so the three call sites cannot drift apart.
enum FlashTone { error, info, success }

/// Shows a bar in the given [tone], with a close button unless
/// [showCloseIcon] is false.
void showToneBar<T>({
  required BuildContext context,
  required FlashTone tone,
  required Widget child,
  bool showCloseIcon = true,
  FlashPosition position = FlashPosition.bottom,
  Duration duration = const Duration(seconds: 3),
  Icon? icon,
  Color? indicatorColor,
  FlashBuilder<T>? primaryActionBuilder,
}) {
  if (!context.mounted) return;

  final action = closeAction<T>(showCloseIcon, primaryActionBuilder);
  final content = child;

  switch (tone) {
    case FlashTone.error:
      context.showErrorBar<T>(
        content: content,
        duration: duration,
        position: position,
        icon: icon ?? const Icon(Icons.error_outline),
        indicatorColor: indicatorColor ?? const Color(0xFFE57373),
        primaryActionBuilder: action,
      );
    case FlashTone.info:
      context.showInfoBar<T>(
        content: content,
        duration: duration,
        position: position,
        icon: icon ?? const Icon(Icons.info_outline),
        indicatorColor: indicatorColor ?? const Color(0xFF64B5F6),
        primaryActionBuilder: action,
      );
    case FlashTone.success:
      context.showSuccessBar<T>(
        content: content,
        duration: duration,
        position: position,
        icon: icon ?? const Icon(Icons.check_circle_outline),
        indicatorColor: indicatorColor ?? const Color(0xFF81C784),
        primaryActionBuilder: action,
      );
  }
}

/// The close button a bar carries, or the caller's own action, or nothing.
FlashBuilder<T>? closeAction<T>(
  bool showCloseIcon,
  FlashBuilder<T>? custom,
) {
  if (!showCloseIcon) return null;
  return custom ??
      (context, controller) => IconButton(
            onPressed: controller.dismiss,
            icon: const Icon(Icons.close),
          );
}

/// A two-button bar asking the user to confirm; resolves with the bar's value.
Future<S?> showConfirmFlash<S>({
  required BuildContext context,
  required Widget content,
  required VoidCallback onConfirm,
  required String cancelLabel,
  required String confirmLabel,
  Widget? title,
  List<Widget>? actions,
}) async {
  if (context.mounted) {
    await context.showFlash<S>(
      builder: (context, controller) => FlashBar(
        controller: controller,
        indicatorColor: Colors.red,
        icon: const Icon(Icons.tips_and_updates_outlined),
        title: title,
        content: content,
        actions: actions ??
            [
              TextButton(
                onPressed: controller.dismiss,
                child: Text(cancelLabel),
              ),
              TextButton(
                onPressed: () {
                  onConfirm();
                  controller.dismiss();
                },
                child: Text(confirmLabel),
              )
            ],
      ),
    );
  }
  return null;
}

/// A bar that stays until its returned completer completes.
Completer showPersistentFlash({
  required BuildContext context,
  required Widget content,
  Widget? title,
  Widget? icon,
}) {
  final completer = Completer();
  context.showFlash(
    persistent: true,
    dismissCompleter: completer,
    builder: (context, controller) {
      return PopScope(
        canPop: false,
        child: FlashBar(
          controller: controller,
          margin: const EdgeInsets.all(32.0),
          behavior: FlashBehavior.floating,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            side: BorderSide(
              color: Colors.yellow,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          indicatorColor: Colors.amber,
          title: title,
          icon: icon,
          content: content,
        ),
      );
    },
  );
  return completer;
}
