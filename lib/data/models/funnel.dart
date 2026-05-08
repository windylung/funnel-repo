/// Funnel — 하나의 Funnel 전체를 담는 모델
/// 컬러 필드 없음: 모든 색은 app_colors.dart 토큰에서만 결정.

import 'funnel_block.dart';

/// 출처 — catalog는 admin 정적 등록, custom은 사용자 로컬 생성
enum FunnelSource { catalog, custom }

class Funnel {
  const Funnel({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.blocks,
    this.source = FunnelSource.catalog,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final String subtitle;
  final List<FunnelBlock> blocks;
  final FunnelSource source;

  /// epoch ms · custom 전용 (catalog는 null)
  final int? createdAt;
  final int? updatedAt;

  bool get isCustom => source == FunnelSource.custom;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subtitle': subtitle,
        'source': source.name,
        'blocks': blocks.map((b) => b.toJson()).toList(),
        if (createdAt != null) 'createdAt': createdAt,
        if (updatedAt != null) 'updatedAt': updatedAt,
      };

  factory Funnel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final subtitle = json['subtitle'];
    if (id is! String || name is! String || subtitle is! String) {
      throw const FormatException('Funnel: required fields missing');
    }

    final rawBlocks = json['blocks'];
    final blocks = (rawBlocks is List)
        ? rawBlocks
            .whereType<Map>()
            .map((m) => FunnelBlock.fromJson(m.cast<String, dynamic>()))
            .toList()
        : <FunnelBlock>[];

    final sourceName = json['source'];
    final source = sourceName == 'custom'
        ? FunnelSource.custom
        : FunnelSource.catalog;

    final createdAt = json['createdAt'];
    final updatedAt = json['updatedAt'];

    return Funnel(
      id: id,
      name: name,
      subtitle: subtitle,
      blocks: blocks,
      source: source,
      createdAt: createdAt is int ? createdAt : null,
      updatedAt: updatedAt is int ? updatedAt : null,
    );
  }

  Funnel copyWith({
    String? id,
    String? name,
    String? subtitle,
    List<FunnelBlock>? blocks,
    FunnelSource? source,
    int? createdAt,
    int? updatedAt,
  }) =>
      Funnel(
        id: id ?? this.id,
        name: name ?? this.name,
        subtitle: subtitle ?? this.subtitle,
        blocks: blocks ?? this.blocks,
        source: source ?? this.source,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
