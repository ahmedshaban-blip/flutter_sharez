import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/file_paths_model.dart';
import 'package:flutter_sharez/features/settings/controller/settings_cubit_pod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:platform_info/platform_info.dart' as pinfo;

/// Where this download goes: the folder picked in settings if it still
/// exists, otherwise the platform's own download folder.
Future<Directory> downloadDirectory(Ref ref) async {
  final customPath = ref.read(settingsCubitProvider).state.downloadPath;
  if (customPath != null) {
    final dir = Directory(customPath);
    if (await dir.exists()) return dir;
  }
  var directory = await pinfo.Platform.I.when(
    android: () async {
      var temp = Directory('/storage/emulated/0/Download/');
      (await temp.exists()) ? temp : await getApplicationDocumentsDirectory();
      return temp;
    },
    iOS: () async => await getApplicationDocumentsDirectory(),
    desktop: () async => await getDownloadsDirectory(),
    orElse: () async => await getTemporaryDirectory(),
  );
  return directory ?? Directory('/');
}

/// The full path the file is written to.
Future<String> downloadSavePath(Ref ref, FilePath arg) async {
  final Directory directory = await downloadDirectory(ref);
  return '${directory.path}${Platform.pathSeparator}${arg.file.name}';
}

/// Opens the downloaded file, or the folder it should be in, or starts the
/// download again when the file is not there yet.
Future<void> openDownloadedFile(
  Ref ref,
  FilePath arg, {
  required void Function() startDownload,
}) async {
  final path = utf8.decode(
    (await downloadSavePath(ref, arg)).codeUnits,
    allowMalformed: true,
  );
  if (await File(path).exists()) {
    final result = await OpenFilex.open(path);
    if (result.type == ResultType.error) {
      await OpenFilex.open((await downloadDirectory(ref)).path);
    }
  } else {
    startDownload();
  }
}
