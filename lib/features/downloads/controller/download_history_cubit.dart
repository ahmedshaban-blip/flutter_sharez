import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/core/local_storage/app_storage.dart';
import 'package:flutter_sharez/data/model/download_item.dart';

/// The download history, newest first, persisted as JSON under one key.
///
/// Same behaviour as the Riverpod notifier it replaces: an item with a path
/// already in the list is replaced in place rather than duplicated, and a
/// corrupt stored value falls back to an empty history instead of throwing.
class DownloadHistoryCubit extends Cubit<List<DownloadItem>> {
  DownloadHistoryCubit(this._storage) : super(_read(_storage));

  final AppStorage _storage;

  static const String key = 'download_history';

  static List<DownloadItem> _read(AppStorage storage) {
    final raw = storage.get(key: key);
    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw) as List;
      return decoded
          .map((e) => DownloadItem.fromMap(e as Map<String, dynamic>))
          .toList();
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

  void addDownload(DownloadItem item) {
    final index = state.indexWhere((e) => e.path == item.path);
    if (index != -1) {
      final next = List<DownloadItem>.from(state);
      next[index] = item;
      emit(next);
    } else {
      emit([item, ...state]);
    }
    _save();
  }

  void deleteMultiple(List<DownloadItem> items) {
    final paths = items.map((e) => e.path).toSet();
    emit(state.where((e) => !paths.contains(e.path)).toList());
    _save();
  }

  void clearHistory() {
    emit(const []);
    _save();
  }
}
