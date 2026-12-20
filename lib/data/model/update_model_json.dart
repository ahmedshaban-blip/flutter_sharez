import 'dart:convert';

import 'package:flutter_sharez/data/model/asset.dart';
import 'package:flutter_sharez/data/model/asset_json.dart';
import 'package:flutter_sharez/data/model/author_json.dart';
import 'package:flutter_sharez/data/model/update_model.dart';

/// JSON mapping for [UpdateModel], kept apart so the model stays plain data.
extension UpdateModelJson on UpdateModel {
  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'assets_url': assets_url,
      'upload_url': upload_url,
      'html_url': html_url,
      'id': id,
      'author': author.toMap(),
      'node_id': node_id,
      'tag_name': tag_name,
      'target_commitish': target_commitish,
      'name': name,
      'draft': draft,
      'prerelease': prerelease,
      'created_at': created_at,
      'published_at': published_at,
      'assets': assets.map((x) => x.toMap()).toList(),
      'tarball_url': tarball_url,
      'zipball_url': zipball_url,
      'body': body,
      'mentions_count': mentions_count,
    };
  }

  String toJson() => json.encode(toMap());
}

/// Reads an [UpdateModel] from the GitHub releases API shape.
  UpdateModel updateModelFromMap(Map<String, dynamic> map) {
    return UpdateModel(
      url: map['url'] ?? '',
      assets_url: map['assets_url'] ?? '',
      upload_url: map['upload_url'] ?? '',
      html_url: map['html_url'] ?? '',
      id: map['id']?.toInt() ?? 0,
      author: authorFromMap(map['author']),
      node_id: map['node_id'] ?? '',
      tag_name: map['tag_name'] ?? '',
      target_commitish: map['target_commitish'] ?? '',
      name: map['name'] ?? '',
      draft: map['draft'] ?? false,
      prerelease: map['prerelease'] ?? false,
      created_at: map['created_at'] ?? '',
      published_at: map['published_at'] ?? '',
      assets: List<Asset>.from(
          map['assets']?.map((x) => assetFromMap(x)) ?? const []),
      tarball_url: map['tarball_url'] ?? '',
      zipball_url: map['zipball_url'] ?? '',
      body: map['body'] ?? '',
      mentions_count: map['mentions_count']?.toInt() ?? 0,
    );
  }

/// Reads an [UpdateModel] from its own JSON text.
UpdateModel updateModelFromJson(String source) =>
    updateModelFromMap(json.decode(source));
