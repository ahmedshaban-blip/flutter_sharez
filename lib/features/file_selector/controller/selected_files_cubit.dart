import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/data/model/file_select_model.dart';
import 'package:flutter_sharez/features/file_selector/controller/file_source_actions.dart';

/// The files queued for the next share: picked files, a zipped folder or a
/// clipboard snippet, with the same de-duplication by path as before.
class SelectedFilesCubit extends Cubit<List<FileSelectModel>> {
  SelectedFilesCubit() : super(const []);

  var _isPickerAlreadyOpened = false;

  Future<void> selectFiles({
    required void Function(String error) onError,
  }) async {
    if (_isPickerAlreadyOpened) return;
    try {
      _isPickerAlreadyOpened = true;
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        withReadStream: false,
        withData: false,
        lockParentWindow: true,
      );
      if (result != null) {
        addFiles(result.files);
      }
    } finally {
      _isPickerAlreadyOpened = false;
    }
  }

  Future<void> selectFolder({
    required void Function(String error) onError,
  }) async {
    try {
      String? selectedDirectory = await FilePicker.platform.getDirectoryPath(
        lockParentWindow: true,
      );
      if (selectedDirectory != null) {
        addFile(await zipFolder(selectedDirectory));
      }
    } catch (e) {
      onError(e.toString());
    }
  }

  Future<void> addClipboardContent({
    required void Function(String error) onError,
  }) async {
    try {
      final platformFile = await clipboardTextFile();
      if (platformFile == null) {
        onError("Clipboard is empty or doesn't contain text");
        return;
      }
      addFile(platformFile);
    } catch (e) {
      onError(e.toString());
    }
  }

  void addFile(PlatformFile file) {
    if (file.path == null) return;
    final exists = state.any((e) => e.file.path == file.path);
    if (!exists) {
      emit([...state, FileSelectModel(isSelected: false, file: file)]);
    }
  }

  void addFiles(List<PlatformFile> files) {
    final existingPaths = state.map((m) => m.file.path).toSet();
    final List<FileSelectModel> newFiles = [];
    for (final f in files) {
      if (f.path != null && !existingPaths.contains(f.path)) {
        newFiles.add(FileSelectModel(isSelected: false, file: f));
      }
    }
    emit([...state, ...newFiles]);
  }

  void deleteItem(int index) {
    final list = List<FileSelectModel>.from(state);
    list.removeAt(index);
    emit(list);
  }

  void resetState() {
    emit(const []);
  }

  Future<bool> checkFilePermission({
    required void Function(String error) onError,
  }) =>
      ensureStoragePermission(onError: onError);
}
