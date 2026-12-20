import 'dart:convert';

import 'package:flutter_sharez/data/model/asset.dart';
import 'package:flutter_sharez/data/model/uploader_json.dart';

/// JSON mapping for [Asset], kept apart so the model stays plain data.
extension AssetJson on Asset {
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

  String toJson() => json.encode(toMap());
}

/// Reads an [Asset] from the GitHub releases API shape.
  Asset assetFromMap(Map<String, dynamic> map) {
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

/// Reads an [Asset] from its own JSON text.
Asset assetFromJson(String source) => assetFromMap(json.decode(source));
