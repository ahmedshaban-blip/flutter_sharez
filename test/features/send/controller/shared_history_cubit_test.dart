import 'package:file_picker/file_picker.dart';
import 'package:flutter_sharez/features/send/controller/shared_history_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/memory_storage.dart';

PlatformFile f(String name) =>
    PlatformFile(name: name, size: 10, path: '/tmp/$name');

void main() {
  group('SharedHistoryCubit', () {
    test('starts empty', () {
      expect(SharedHistoryCubit(MemoryStorage()).state, isEmpty);
    });

    test('newest shared file comes first', () {
      final cubit = SharedHistoryCubit(MemoryStorage());
      cubit.addSharedFiles([f('a.pdf')]);
      cubit.addSharedFiles([f('b.pdf')]);
      expect(cubit.state.map((e) => e.name), ['b.pdf', 'a.pdf']);
    });

    test('the same path moves to the front instead of duplicating', () {
      final cubit = SharedHistoryCubit(MemoryStorage());
      cubit.addSharedFiles([f('a.pdf'), f('b.pdf')]);
      cubit.addSharedFiles([f('a.pdf')]);
      expect(cubit.state.map((e) => e.name), ['a.pdf', 'b.pdf']);
    });

    test('keeps only the last 50', () {
      final cubit = SharedHistoryCubit(MemoryStorage());
      for (var i = 0; i < 55; i++) {
        cubit.addSharedFiles([f('$i.pdf')]);
      }
      expect(cubit.state, hasLength(SharedHistoryCubit.maxItems));
      expect(cubit.state.first.name, '54.pdf');
    });

    test('removeItems drops only the given paths', () {
      final cubit = SharedHistoryCubit(MemoryStorage());
      cubit.addSharedFiles([f('a.pdf'), f('b.pdf')]);
      cubit.removeItems(cubit.state.where((e) => e.name == 'a.pdf').toList());
      expect(cubit.state.map((e) => e.name), ['b.pdf']);
    });

    test('clearHistory empties it', () {
      final cubit = SharedHistoryCubit(MemoryStorage());
      cubit.addSharedFiles([f('a.pdf')]);
      cubit.clearHistory();
      expect(cubit.state, isEmpty);
    });

    test('persists across instances', () {
      final storage = MemoryStorage();
      SharedHistoryCubit(storage).addSharedFiles([f('kept.pdf')]);
      expect(SharedHistoryCubit(storage).state.single.name, 'kept.pdf');
    });

    test('corrupt stored value falls back to empty', () {
      final storage = MemoryStorage();
      storage.put(key: SharedHistoryCubit.key, value: 'not json');
      expect(SharedHistoryCubit(storage).state, isEmpty);
    });
  });
}
