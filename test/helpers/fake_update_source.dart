import 'package:flutter_sharez/data/model/update_model.dart';
import 'package:flutter_sharez/features/update_app_version/data/update_source.dart';

/// An update source that answers from memory, for tests.
class FakeUpdateSource implements UpdateSource {
  FakeUpdateSource({
    this.release,
    this.version = 'v1.0.0+1',
    this.changelogText = '## 1.0.0\n- first release',
  });

  final UpdateModel? release;
  final String? version;
  final String changelogText;

  @override
  Future<String?> currentVersion() async => version;

  @override
  Future<UpdateModel?> latestRelease() async => release;

  @override
  Future<String> changelog() async => changelogText;
}
