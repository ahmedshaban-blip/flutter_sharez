import 'package:flutter_riverpod/flutter_riverpod.dart' show AsyncError;
import 'package:flutter_sharez/data/model/update_model.dart';
import 'package:flutter_sharez/data/model/update_model_json.dart';
import 'package:flutter_sharez/features/update_app_version/controller/changelog_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/controller/update_cubit.dart';
import 'package:flutter_sharez/features/update_app_version/data/update_source.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_update_source.dart';

UpdateModel release(String name) => updateModelFromMap({
      'name': name,
      'tag_name': name,
      'body': 'notes',
      'published_at': '2026-12-19T00:00:00Z',
      'author': {'login': 'ahmedshaban-blip'},
      'assets': <dynamic>[],
    });

void main() {
  group('UpdateCubit', () {
    test('offers a release newer than the running version', () async {
      final cubit = UpdateCubit(
        FakeUpdateSource(release: release('v2.0.0'), version: 'v1.4.0+7'),
        autoCheck: false,
      );
      expect((await cubit.check())?.name, 'v2.0.0');
    });

    test('stays quiet when the running version is the latest', () async {
      final cubit = UpdateCubit(
        FakeUpdateSource(release: release('v1.4.0'), version: 'v1.4.0+7'),
        autoCheck: false,
      );
      expect(await cubit.check(), isNull);
    });

    test('stays quiet when no release is published', () async {
      final cubit = UpdateCubit(FakeUpdateSource(), autoCheck: false);
      expect(await cubit.check(), isNull);
    });

    test('stays quiet when the version cannot be read', () async {
      final cubit = UpdateCubit(
        FakeUpdateSource(release: release('v9.0.0'), version: null),
        autoCheck: false,
      );
      expect(await cubit.check(), isNull);
    });

    test('a failing source becomes an error state', () async {
      final cubit = UpdateCubit(_BrokenSource(), autoCheck: false);
      await cubit.check();
      expect(cubit.state, isA<AsyncError<UpdateModel?>>());
    });
  });

  group('ChangelogCubit', () {
    test('loads the changelog text', () async {
      final cubit = ChangelogCubit(FakeUpdateSource(changelogText: 'notes'));
      await cubit.load();
      expect(cubit.state.value, 'notes');
    });

    test('ensureLoaded only loads once', () async {
      var calls = 0;
      final cubit = ChangelogCubit(_CountingSource(() => calls++));
      cubit.ensureLoaded();
      cubit.ensureLoaded();
      await Future<void>.delayed(Duration.zero);
      expect(calls, 1);
    });
  });
}

class _BrokenSource implements UpdateSource {
  @override
  Future<String> changelog() async => throw StateError('offline');

  @override
  Future<String?> currentVersion() async => 'v1.0.0+1';

  @override
  Future<UpdateModel?> latestRelease() async => throw StateError('offline');
}

class _CountingSource extends FakeUpdateSource {
  _CountingSource(this.onCall);

  final void Function() onCall;

  @override
  Future<String> changelog() async {
    onCall();
    return 'notes';
  }
}
