import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_sharez/data/model/update_model.dart';
import 'package:flutter_sharez/data/model/update_model_json.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Where update information comes from: this app's version, the latest
/// GitHub release and the changelog. Abstract so the cubits can be tested.
abstract class UpdateSource {
  Future<String?> currentVersion();

  Future<UpdateModel?> latestRelease();

  Future<String> changelog();
}

/// The real source: package info, the GitHub API and the raw changelog.
class RemoteUpdateSource implements UpdateSource {
  RemoteUpdateSource({required this.api, required this.raw});

  final Dio api;
  final Dio raw;

  @override
  Future<String?> currentVersion() async {
    final info = await PackageInfo.fromPlatform();
    return 'v${info.version}+${info.buildNumber}';
  }

  @override
  Future<UpdateModel?> latestRelease() async {
    // Debug builds never offer an update, same as before.
    if (kDebugMode) return null;
    final result = await api.get('/releases/latest');
    return updateModelFromMap(result.data);
  }

  @override
  Future<String> changelog() async {
    final result = await raw.get('/CHANGELOG.md');
    if (result.statusCode == 200) return result.data.toString();
    throw 'Error getting changelog';
  }
}
