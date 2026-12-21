import 'package:flutter_sharez/i18n/strings.g.dart';

/// The startup steps the splash names, in order. The words live in the
/// translation files, so the step is an identifier here and nothing more.
enum InitStep {
  starting,
  preparingStorage,
  applyingSettings,
  securingStorage,
  openingData,
  finalizing,
  done,
  failed;

  String label(Translations t) => switch (this) {
        InitStep.starting => t.splashStarting,
        InitStep.preparingStorage => t.splashPreparingStorage,
        InitStep.applyingSettings => t.splashApplyingSettings,
        InitStep.securingStorage => t.splashSecuringStorage,
        InitStep.openingData => t.splashOpeningData,
        InitStep.finalizing => t.splashFinalizing,
        InitStep.done => t.splashDone,
        InitStep.failed => t.splashFailed,
      };
}
