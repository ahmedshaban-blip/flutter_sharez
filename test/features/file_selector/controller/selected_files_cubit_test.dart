import 'package:file_picker/file_picker.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

PlatformFile f(String name) =>
    PlatformFile(name: name, size: 1, path: '/tmp/$name');

void main() {
  group('SelectedFilesCubit', () {
    late SelectedFilesCubit cubit;

    setUp(() => cubit = SelectedFilesCubit());
    tearDown(() => cubit.close());

    test('starts empty', () => expect(cubit.state, isEmpty));

    test('addFile appends once and ignores a repeated path', () {
      cubit.addFile(f('a.pdf'));
      cubit.addFile(f('a.pdf'));
      cubit.addFile(f('b.pdf'));
      expect(cubit.state.map((e) => e.file.name), ['a.pdf', 'b.pdf']);
    });

    test('addFile ignores a file with no path', () {
      cubit.addFile(PlatformFile(name: 'no-path.pdf', size: 1));
      expect(cubit.state, isEmpty);
    });

    test('addFiles skips paths already queued', () {
      cubit.addFile(f('a.pdf'));
      cubit.addFiles([f('a.pdf'), f('c.pdf')]);
      expect(cubit.state.map((e) => e.file.name), ['a.pdf', 'c.pdf']);
    });

    test('deleteItem removes only that index', () {
      cubit.addFiles([f('a.pdf'), f('b.pdf')]);
      cubit.deleteItem(0);
      expect(cubit.state.map((e) => e.file.name), ['b.pdf']);
    });

    test('resetState clears the queue', () {
      cubit.addFiles([f('a.pdf'), f('b.pdf')]);
      cubit.resetState();
      expect(cubit.state, isEmpty);
    });

    test('a queued file is not selected by default', () {
      cubit.addFile(f('a.pdf'));
      expect(cubit.state.single.isSelected, isFalse);
    });
  });
}
