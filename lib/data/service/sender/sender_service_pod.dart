import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/file_select_model.dart';
import 'package:flutter_sharez/data/service/sender/sender_service.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit_pod.dart';

final senderServicePod = Provider.autoDispose<SenderService>((ref) {
  final service = SenderService(
    port: ref.watch(defaultPortProvider),
    ref: ref,
  );
  ref.onDispose(() => service.stopServer());
  return service;
}, name: 'senderServicePod');

final defaultPortProvider =
    NotifierProvider<DefaultPortNotifier, int>(() => DefaultPortNotifier());

class DefaultPortNotifier extends Notifier<int> {
  @override
  int build() => 4242;

  void setPort(int port) => state = port;
}

/// The queued files, re-emitted on every SelectedFilesCubit change so the
/// sender service can listen without a BuildContext.
final selectedFilesStreamProvider = StreamProvider<List<FileSelectModel>>(
  (ref) => ref.watch(selectedFilesCubitProvider).stream,
  name: 'selectedFilesStreamProvider',
);

final paltformFilesPod = Provider.autoDispose<List<PlatformFile>>(
  (ref) {
    final async = ref.watch(selectedFilesStreamProvider);
    final files = async.value ?? ref.read(selectedFilesCubitProvider).state;
    return files.map((e) => e.file).toList();
  },
  name: 'paltformFilesPod',
);
