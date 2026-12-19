import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/local_storage/app_storage_pod.dart';
import 'package:flutter_sharez/data/model/download_item.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_pod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/memory_storage.dart';

/// Characterisation of download history as it behaves today.
void main() {
  late MemoryStorage storage;
  late ProviderContainer container;

  DownloadItem item(String name, {String? path, bool done = true}) => DownloadItem(
        name: name,
        size: 1024,
        path: path ?? '/downloads/$name',
        downloadDate: DateTime.fromMillisecondsSinceEpoch(1700000000000),
        isCompleted: done,
      );

  ProviderContainer fresh() {
    final c = ProviderContainer(
      overrides: [appStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(c.dispose);
    return c;
  }

  setUp(() {
    storage = MemoryStorage();
    container = fresh();
  });

  test('starts empty', () {
    expect(container.read(downloadHistoryPod), isEmpty);
  });

  test('addDownload prepends the newest item', () {
    final notifier = container.read(downloadHistoryPod.notifier);
    notifier.addDownload(item('a.pdf'));
    notifier.addDownload(item('b.pdf'));
    expect(
      container.read(downloadHistoryPod).map((e) => e.name),
      ['b.pdf', 'a.pdf'],
    );
  });

  test('adding the same path replaces it in place instead of duplicating', () {
    final notifier = container.read(downloadHistoryPod.notifier);
    notifier.addDownload(item('a.pdf'));
    notifier.addDownload(item('b.pdf'));
    notifier.addDownload(item('a.pdf', done: false));
    final history = container.read(downloadHistoryPod);
    expect(history.map((e) => e.name), ['b.pdf', 'a.pdf']);
    expect(history.last.isCompleted, isFalse);
  });

  test('history is persisted as JSON under download_history', () {
    container.read(downloadHistoryPod.notifier).addDownload(item('a.pdf'));
    final raw = storage.values['download_history'] as String;
    final decoded = jsonDecode(raw) as List;
    expect(decoded, hasLength(1));
    expect((decoded.single as Map)['path'], '/downloads/a.pdf');
  });

  test('a stored history is read back on first build', () {
    final encoded = jsonEncode([item('stored.pdf').toMap()]);
    storage.values['download_history'] = encoded;
    final c = fresh();
    expect(c.read(downloadHistoryPod).single.name, 'stored.pdf');
  });

  test('corrupt stored JSON falls back to an empty history', () {
    storage.values['download_history'] = 'not json';
    final c = fresh();
    expect(c.read(downloadHistoryPod), isEmpty);
  });

  test('deleteMultiple removes every matching path and keeps the rest', () {
    final notifier = container.read(downloadHistoryPod.notifier);
    notifier.addDownload(item('a.pdf'));
    notifier.addDownload(item('b.pdf'));
    notifier.addDownload(item('c.pdf'));
    notifier.deleteMultiple([item('a.pdf'), item('c.pdf')]);
    expect(container.read(downloadHistoryPod).map((e) => e.name), ['b.pdf']);
  });

  test('clearHistory empties the list and the stored value', () {
    final notifier = container.read(downloadHistoryPod.notifier);
    notifier.addDownload(item('a.pdf'));
    notifier.clearHistory();
    expect(container.read(downloadHistoryPod), isEmpty);
    expect(jsonDecode(storage.values['download_history'] as String), isEmpty);
  });
}
