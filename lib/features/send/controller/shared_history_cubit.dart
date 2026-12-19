import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/core/local_storage/app_storage.dart';
import 'package:flutter_sharez/data/model/shared_item.dart';

/// What this device shared before, newest first, capped at 50 and persisted.
class SharedHistoryCubit extends Cubit<List<SharedItem>> {
  SharedHistoryCubit(this._storage) : super(_read(_storage));

  static const String key = 'shared_history';
  static const int maxItems = 50;

  final AppStorage _storage;

  static List<SharedItem> _read(AppStorage storage) {
    final raw = storage.get(key: key);
    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw) as List;
      return decoded.map((e) => SharedItem.fromMap(e)).toList();
    } catch (_) {
      return const [];
    }
  }

  void _save() {
    _storage.put(
      key: key,
      value: jsonEncode(state.map((e) => e.toMap()).toList()),
    );
  }

  void addSharedFiles(List<PlatformFile> files) {
    final current = List<SharedItem>.from(state);
    for (final file in files) {
      if (file.path == null) continue;
      current.removeWhere((e) => e.path == file.path);
      current.insert(
        0,
        SharedItem(
          name: file.name,
          size: file.size,
          path: file.path!,
          shareDate: DateTime.now(),
        ),
      );
    }
    emit(current.take(maxItems).toList());
    _save();
  }

  void removeItems(List<SharedItem> items) {
    final paths = items.map((e) => e.path).toSet();
    emit(state.where((e) => !paths.contains(e.path)).toList());
    _save();
  }

  void clearHistory() {
    emit(const []);
    _save();
  }
}
