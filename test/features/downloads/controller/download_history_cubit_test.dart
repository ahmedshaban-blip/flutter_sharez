import 'package:flutter_sharez/data/model/download_item.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/memory_storage.dart';

DownloadItem item(String name, {String? path, int size = 10}) => DownloadItem(
      name: name,
      size: size,
      path: path ?? '/downloads/$name',
      downloadDate: DateTime(2026, 12, 19),
      isCompleted: true,
    );

void main() {
  group('DownloadHistoryCubit', () {
    test('starts empty', () {
      expect(DownloadHistoryCubit(MemoryStorage()).state, isEmpty);
    });

    test('newest download comes first', () {
      final cubit = DownloadHistoryCubit(MemoryStorage());
      cubit.addDownload(item('a.pdf'));
      cubit.addDownload(item('b.pdf'));
      expect(cubit.state.map((e) => e.name), ['b.pdf', 'a.pdf']);
    });

    test('same path replaces instead of duplicating', () {
      final cubit = DownloadHistoryCubit(MemoryStorage());
      cubit.addDownload(item('a.pdf', size: 1));
      cubit.addDownload(item('a.pdf', size: 2));
      expect(cubit.state, hasLength(1));
      expect(cubit.state.single.size, 2);
    });

    test('deleteMultiple removes only the given paths', () {
      final cubit = DownloadHistoryCubit(MemoryStorage());
      cubit.addDownload(item('a.pdf'));
      cubit.addDownload(item('b.pdf'));
      cubit.deleteMultiple([item('a.pdf')]);
      expect(cubit.state.map((e) => e.name), ['b.pdf']);
    });

    test('clearHistory empties the list', () {
      final cubit = DownloadHistoryCubit(MemoryStorage());
      cubit.addDownload(item('a.pdf'));
      cubit.clearHistory();
      expect(cubit.state, isEmpty);
    });

    test('persists across instances', () {
      final storage = MemoryStorage();
      DownloadHistoryCubit(storage).addDownload(item('stored.pdf'));
      expect(DownloadHistoryCubit(storage).state.single.name, 'stored.pdf');
    });

    test('corrupt stored value falls back to empty', () {
      final storage = MemoryStorage();
      storage.put(key: DownloadHistoryCubit.key, value: 'not json');
      expect(DownloadHistoryCubit(storage).state, isEmpty);
    });
  });
}
