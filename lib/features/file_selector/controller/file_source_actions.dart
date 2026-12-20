import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sharez/bootstrap.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:platform_info/platform_info.dart';
import 'package:permission_handler/permission_handler.dart';

/// Zips a folder into the temp directory and hands it back as a shareable file.
Future<PlatformFile> zipFolder(String directory) async {
  final dir = Directory(directory);
  final folderName = p.basename(directory);
  final tempDir = await getTemporaryDirectory();
  final zipPath = p.join(tempDir.path, "$folderName.zip");

  final encoder = ZipFileEncoder();
  encoder.create(zipPath);
  await encoder.addDirectory(dir);
  encoder.close();

  final file = File(zipPath);
  return PlatformFile(
    path: zipPath,
    name: "$folderName.zip",
    size: await file.length(),
  );
}

/// Writes the clipboard's text to a temp file, or null when it holds no text.
Future<PlatformFile?> clipboardTextFile() async {
  final ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
  if (data?.text == null) return null;

  final content = data!.text!;
  final tempDir = await getTemporaryDirectory();
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  final filePath = p.join(tempDir.path, "clipboard_$timestamp.txt");
  final file = File(filePath);
  await file.writeAsString(content);

  return PlatformFile(
    path: filePath,
    name: "clipboard_$timestamp.txt",
    size: await file.length(),
  );
}

/// Desktop and web can always read; mobile has to be asked.
Future<bool> ensureStoragePermission({
  required void Function(String error) onError,
}) async {
  if (platform.js || platform.desktop) return true;
  if (await Permission.storage.request().isGranted) return true;

  try {
    final photoStatus = await Permission.photos.status;
    final externalStorage = await Permission.manageExternalStorage.status;
    talker.debug(externalStorage);
    talker.debug(photoStatus);
    final status = await Permission.storage.status;
    switch (status) {
      case PermissionStatus.denied:
        onError('Permisson Denied');
        openAppSettings();
        return false;
      case PermissionStatus.granted:
        return true;
      case PermissionStatus.restricted:
        onError('Permisson Restricted');
        return false;
      case PermissionStatus.limited:
        onError('Permisson Restricted');
        return false;
      case PermissionStatus.permanentlyDenied:
        onError('Permisson Restricted');
        return false;
      case PermissionStatus.provisional:
        onError('Provisionally restricted');
        return false;
    }
  } on Exception catch (e) {
    onError(e.toString());
    return false;
  }
}
