// FunnelBlock — 카드 하나에 대응하는 데이터 모델
// type: 'music' | 'video' | 'books' | 'running' | 'strava' | 'podcast' ...

import 'block_item.dart';

class FunnelBlock {
  const FunnelBlock({
    required this.type,
    required this.platform,
    required this.title,
    required this.description,
    required this.items,
    required this.url,
    this.tags = const [],
    this.dataSourceKey,
  });

  final String type;
  final String platform;
  final String title;
  final String description;
  final List<BlockItem> items;
  final String url;
  final List<String> tags;

  /// Later: Open-Meteo + AQI + sunset, marathon RSS, etc. Null = fully static.
  final String? dataSourceKey;

  Map<String, dynamic> toJson() => {
        'type': type,
        'platform': platform,
        'title': title,
        'description': description,
        'url': url,
        'items': items.map((i) => i.toJson()).toList(),
        'tags': tags,
        if (dataSourceKey != null) 'dataSourceKey': dataSourceKey,
      };

  factory FunnelBlock.fromJson(Map<String, dynamic> json) {
    final type = json['type'];
    final platform = json['platform'];
    final title = json['title'];
    final url = json['url'];
    if (type is! String ||
        platform is! String ||
        title is! String ||
        url is! String) {
      throw const FormatException('FunnelBlock: required fields missing');
    }

    final rawItems = json['items'];
    final items = (rawItems is List)
        ? rawItems
            .whereType<Map>()
            .map((m) => BlockItem.fromJson(m.cast<String, dynamic>()))
            .toList()
        : <BlockItem>[];

    final rawTags = json['tags'];
    final tags = (rawTags is List)
        ? rawTags.whereType<String>().toList()
        : <String>[];

    final description = json['description'];
    final dsk = json['dataSourceKey'];

    return FunnelBlock(
      type: type,
      platform: platform,
      title: title,
      description: description is String ? description : '',
      url: url,
      items: items,
      tags: tags,
      dataSourceKey: dsk is String ? dsk : null,
    );
  }

  FunnelBlock copyWith({
    String? type,
    String? platform,
    String? title,
    String? description,
    String? url,
    List<BlockItem>? items,
    List<String>? tags,
    String? dataSourceKey,
  }) =>
      FunnelBlock(
        type: type ?? this.type,
        platform: platform ?? this.platform,
        title: title ?? this.title,
        description: description ?? this.description,
        url: url ?? this.url,
        items: items ?? this.items,
        tags: tags ?? this.tags,
        dataSourceKey: dataSourceKey ?? this.dataSourceKey,
      );
}
