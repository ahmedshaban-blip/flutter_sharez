import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_sharez/data/model/file_path.dart';

export 'package:flutter_sharez/data/model/download_file.dart';
export 'package:flutter_sharez/data/model/file_path.dart';

class FilePathsModel {
  final List<FilePath> paths;
  FilePathsModel({
    required this.paths,
  });

  FilePathsModel copyWith({
    List<FilePath>? paths,
  }) {
    return FilePathsModel(
      paths: paths ?? this.paths,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'paths': paths.map((x) => x.toMap()).toList(),
    };
  }

  factory FilePathsModel.fromMap(Map<String, dynamic> map) {
    return FilePathsModel(
      paths: List<FilePath>.from(map['paths']?.map((x) => FilePath.fromMap(x))),
    );
  }

  String toJson() => json.encode(toMap());

  factory FilePathsModel.fromJson(String source) =>
      FilePathsModel.fromMap(json.decode(source));

  @override
  String toString() => 'FilePathsModel(paths: $paths)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is FilePathsModel && listEquals(other.paths, paths);
  }

  @override
  int get hashCode => paths.hashCode;
}
