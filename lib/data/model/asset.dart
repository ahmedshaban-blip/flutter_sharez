// ignore_for_file: non_constant_identifier_names
import 'dart:convert';

import 'package:flutter_sharez/data/model/uploader.dart';
import 'package:flutter_sharez/data/model/uploader_json.dart';


class Asset {
  final String url;
  final int id;
  final String node_id;
  final String name;
  final String label;
  final Uploader uploader;
  final String content_type;
  final String state;
  final int size;
  final int download_count;
  final String created_at;
  final String updated_at;
  final String browser_download_url;
  Asset({
    required this.url,
    required this.id,
    required this.node_id,
    required this.name,
    required this.label,
    required this.uploader,
    required this.content_type,
    required this.state,
    required this.size,
    required this.download_count,
    required this.created_at,
    required this.updated_at,
    required this.browser_download_url,
  });

  Asset copyWith({
    String? url,
    int? id,
    String? node_id,
    String? name,
    String? label,
    Uploader? uploader,
    String? content_type,
    String? state,
    int? size,
    int? download_count,
    String? created_at,
    String? updated_at,
    String? browser_download_url,
  }) {
    return Asset(
      url: url ?? this.url,
      id: id ?? this.id,
      node_id: node_id ?? this.node_id,
      name: name ?? this.name,
      label: label ?? this.label,
      uploader: uploader ?? this.uploader,
      content_type: content_type ?? this.content_type,
      state: state ?? this.state,
      size: size ?? this.size,
      download_count: download_count ?? this.download_count,
      created_at: created_at ?? this.created_at,
      updated_at: updated_at ?? this.updated_at,
      browser_download_url: browser_download_url ?? this.browser_download_url,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'id': id,
      'node_id': node_id,
      'name': name,
      'label': label,
      'uploader': uploader.toMap(),
      'content_type': content_type,
      'state': state,
      'size': size,
      'download_count': download_count,
      'created_at': created_at,
      'updated_at': updated_at,
      'browser_download_url': browser_download_url,
    };
  }

  factory Asset.fromMap(Map<String, dynamic> map) {
    return Asset(
      url: map['url'] ?? '',
      id: map['id']?.toInt() ?? 0,
      node_id: map['node_id'] ?? '',
      name: map['name'] ?? '',
      label: map['label'] ?? '',
      uploader: uploaderFromMap(map['uploader']),
      content_type: map['content_type'] ?? '',
      state: map['state'] ?? '',
      size: map['size']?.toInt() ?? 0,
      download_count: map['download_count']?.toInt() ?? 0,
      created_at: map['created_at'] ?? '',
      updated_at: map['updated_at'] ?? '',
      browser_download_url: map['browser_download_url'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Asset.fromJson(String source) => Asset.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Asset(url: $url, id: $id, node_id: $node_id, name: $name, label: $label, uploader: $uploader, content_type: $content_type, state: $state, size: $size, download_count: $download_count, created_at: $created_at, updated_at: $updated_at, browser_download_url: $browser_download_url)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Asset &&
        other.url == url &&
        other.id == id &&
        other.node_id == node_id &&
        other.name == name &&
        other.label == label &&
        other.uploader == uploader &&
        other.content_type == content_type &&
        other.state == state &&
        other.size == size &&
        other.download_count == download_count &&
        other.created_at == created_at &&
        other.updated_at == updated_at &&
        other.browser_download_url == browser_download_url;
  }

  @override
  int get hashCode {
    return url.hashCode ^
        id.hashCode ^
        node_id.hashCode ^
        name.hashCode ^
        label.hashCode ^
        uploader.hashCode ^
        content_type.hashCode ^
        state.hashCode ^
        size.hashCode ^
        download_count.hashCode ^
        created_at.hashCode ^
        updated_at.hashCode ^
        browser_download_url.hashCode;
  }
}
