import 'dart:convert';


class DownloadFile {
  final String name;
  final int size;
  final String fileExt;
  DownloadFile({
    required this.name,
    required this.size,
    required this.fileExt,
  });

  DownloadFile copyWith({
    String? name,
    int? size,
    String? fileExt,
  }) {
    return DownloadFile(
      name: name ?? this.name,
      size: size ?? this.size,
      fileExt: fileExt ?? this.fileExt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'size': size,
      'fileExt': fileExt,
    };
  }

  factory DownloadFile.fromMap(Map<String, dynamic> map) {
    return DownloadFile(
      name: map['name'] ?? '',
      size: map['size']?.toInt() ?? 0,
      fileExt: map['fileExt'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory DownloadFile.fromJson(String source) =>
      DownloadFile.fromMap(json.decode(source));

  @override
  String toString() => 'File(name: $name, size: $size, fileExt: $fileExt)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DownloadFile &&
        other.name == name &&
        other.size == size &&
        other.fileExt == fileExt;
  }

  @override
  int get hashCode => name.hashCode ^ size.hashCode ^ fileExt.hashCode;
}
