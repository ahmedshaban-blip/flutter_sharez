import 'package:flutter_sharez/core/local_storage/app_storage.dart';

/// An in-memory AppStorage, so a test never touches Hive.
///
/// The providers under test only use get, getBool, put and putBool; every
/// other member keeps AppStorage's own behaviour against a null box.
class MemoryStorage extends AppStorage {
  MemoryStorage() : super(null);

  final Map<String, Object?> _values = {};

  Map<String, Object?> get values => _values;

  @override
  String? get({required String key}) => _values[key] as String?;

  @override
  bool? getBool({required String key}) => _values[key] as bool?;

  @override
  Future<void> put({required String key, required String value}) async {
    _values[key] = value;
  }

  @override
  Future<void> putBool({required String key, required bool value}) async {
    _values[key] = value;
  }

  @override
  Future<void> clearAllData() async {
    _values.clear();
  }
}
