// ignore_for_file: non_constant_identifier_names

import 'package:flutter/foundation.dart';

import 'package:flutter_sharez/data/model/asset.dart';
import 'package:flutter_sharez/data/model/author.dart';

class UpdateModel {
  final String url;
  final String assets_url;
  final String upload_url;
  final String html_url;
  final int id;
  final Author author;
  final String node_id;
  final String tag_name;
  final String target_commitish;
  final String name;
  final bool draft;
  final bool prerelease;
  final String created_at;
  final String published_at;
  final List<Asset> assets;
  final String tarball_url;
  final String zipball_url;
  final String body;
  final int mentions_count;
  UpdateModel({
    required this.url,
    required this.assets_url,
    required this.upload_url,
    required this.html_url,
    required this.id,
    required this.author,
    required this.node_id,
    required this.tag_name,
    required this.target_commitish,
    required this.name,
    required this.draft,
    required this.prerelease,
    required this.created_at,
    required this.published_at,
    required this.assets,
    required this.tarball_url,
    required this.zipball_url,
    required this.body,
    required this.mentions_count,
  });

  @override
  String toString() {
    return 'UpdateModel(url: $url, assets_url: $assets_url, upload_url: $upload_url, html_url: $html_url, id: $id, author: $author, node_id: $node_id, tag_name: $tag_name, target_commitish: $target_commitish, name: $name, draft: $draft, prerelease: $prerelease, created_at: $created_at, published_at: $published_at, assets: $assets, tarball_url: $tarball_url, zipball_url: $zipball_url, body: $body, mentions_count: $mentions_count)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UpdateModel &&
        other.url == url &&
        other.assets_url == assets_url &&
        other.upload_url == upload_url &&
        other.html_url == html_url &&
        other.id == id &&
        other.author == author &&
        other.node_id == node_id &&
        other.tag_name == tag_name &&
        other.target_commitish == target_commitish &&
        other.name == name &&
        other.draft == draft &&
        other.prerelease == prerelease &&
        other.created_at == created_at &&
        other.published_at == published_at &&
        listEquals(other.assets, assets) &&
        other.tarball_url == tarball_url &&
        other.zipball_url == zipball_url &&
        other.body == body &&
        other.mentions_count == mentions_count;
  }

  @override
  int get hashCode {
    return url.hashCode ^
        assets_url.hashCode ^
        upload_url.hashCode ^
        html_url.hashCode ^
        id.hashCode ^
        author.hashCode ^
        node_id.hashCode ^
        tag_name.hashCode ^
        target_commitish.hashCode ^
        name.hashCode ^
        draft.hashCode ^
        prerelease.hashCode ^
        created_at.hashCode ^
        published_at.hashCode ^
        assets.hashCode ^
        tarball_url.hashCode ^
        zipball_url.hashCode ^
        body.hashCode ^
        mentions_count.hashCode;
  }
}
