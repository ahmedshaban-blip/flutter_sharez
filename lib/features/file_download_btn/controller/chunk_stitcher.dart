import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';

/// Joins the part files into the finished file and checks its size and hash,
/// on its own isolate so a large download does not block the UI.
Future<({bool success, String? hash})> stitchChunks({
  required String path,
  required int chunks,
  required int expectedSize,
}) {
  return Isolate.run(() async {
    try {
      final finalFile = File(path);
      if (finalFile.existsSync()) finalFile.deleteSync();

      final sink = finalFile.openWrite();
      for (int i = 0; i < chunks; i++) {
        final partFile = File('$path.part$i');
        if (!partFile.existsSync()) return (success: false, hash: null);

        await sink.addStream(partFile.openRead());
        partFile.deleteSync();
      }
      await sink.close();

      final verifyFile = File(path);
      if (await verifyFile.length() != expectedSize) {
        return (success: false, hash: null);
      }

      final sha = await sha256.bind(verifyFile.openRead()).first;
      return (success: true, hash: sha.toString());
    } catch (_) {
      return (success: false, hash: null);
    }
  });
}
