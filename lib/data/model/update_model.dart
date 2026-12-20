// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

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

  UpdateModel copyWith({
    String? url,
    String? assets_url,
    String? upload_url,
    String? html_url,
    int? id,
    Author? author,
    String? node_id,
    String? tag_name,
    String? target_commitish,
    String? name,
    bool? draft,
    bool? prerelease,
    String? created_at,
    String? published_at,
    List<Asset>? assets,
    String? tarball_url,
    String? zipball_url,
    String? body,
    int? mentions_count,
  }) {
    return UpdateModel(
      url: url ?? this.url,
      assets_url: assets_url ?? this.assets_url,
      upload_url: upload_url ?? this.upload_url,
      html_url: html_url ?? this.html_url,
      id: id ?? this.id,
      author: author ?? this.author,
      node_id: node_id ?? this.node_id,
      tag_name: tag_name ?? this.tag_name,
      target_commitish: target_commitish ?? this.target_commitish,
      name: name ?? this.name,
      draft: draft ?? this.draft,
      prerelease: prerelease ?? this.prerelease,
      created_at: created_at ?? this.created_at,
      published_at: published_at ?? this.published_at,
      assets: assets ?? this.assets,
      tarball_url: tarball_url ?? this.tarball_url,
      zipball_url: zipball_url ?? this.zipball_url,
      body: body ?? this.body,
      mentions_count: mentions_count ?? this.mentions_count,
    );
  }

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

  factory UpdateModel.fromMap(Map<String, dynamic> map) {
    return UpdateModel(
      url: map['url'] ?? '',
      assets_url: map['assets_url'] ?? '',
      upload_url: map['upload_url'] ?? '',
      html_url: map['html_url'] ?? '',
      id: map['id']?.toInt() ?? 0,
      author: Author.fromMap(map['author']),
      node_id: map['node_id'] ?? '',
      tag_name: map['tag_name'] ?? '',
      target_commitish: map['target_commitish'] ?? '',
      name: map['name'] ?? '',
      draft: map['draft'] ?? false,
      prerelease: map['prerelease'] ?? false,
      created_at: map['created_at'] ?? '',
      published_at: map['published_at'] ?? '',
      assets: List<Asset>.from(
          map['assets']?.map((x) => Asset.fromMap(x)) ?? const []),
      tarball_url: map['tarball_url'] ?? '',
      zipball_url: map['zipball_url'] ?? '',
      body: map['body'] ?? '',
      mentions_count: map['mentions_count']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory UpdateModel.fromJson(String source) =>
      UpdateModel.fromMap(json.decode(source));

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
