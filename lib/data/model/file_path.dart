import 'dart:convert';

import 'package:flutter_sharez/data/model/download_file.dart';

class FilePath {
  final DownloadFile file;
  final String link;
  FilePath({
    required this.file,
    required this.link,
  });

  FilePath copyWith({
    DownloadFile? file,
    String? link,
  }) {
    return FilePath(
      file: file ?? this.file,
      link: link ?? this.link,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'file': file.toMap(),
      'link': link,
    };
  }

  factory FilePath.fromMap(Map<String, dynamic> map) {
    return FilePath(
      file: DownloadFile.fromMap(map['file']),
      link: map['link'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory FilePath.fromJson(String source) =>
      FilePath.fromMap(json.decode(source));

  @override
  String toString() => 'Path(file: $file, link: $link)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is FilePath && other.file == file && other.link == link;
  }

  @override
  int get hashCode => file.hashCode ^ link.hashCode;
}
