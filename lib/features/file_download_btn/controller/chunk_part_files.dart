import 'dart:io';

/// Removes the partial files once the cancelled streams have closed their
/// sinks. Windows refuses to delete a file that is still open, so this waits
/// and retries instead of failing the cancel.
Future<void> removePartFiles(String savePath, int count) async {
  for (int i = 0; i < count; i++) {
    final file = File('$savePath.part$i');
    for (int attempt = 0; attempt < 10; attempt++) {
      try {
        if (file.existsSync()) file.deleteSync();
        break;
      } on FileSystemException {
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }
  }
}
