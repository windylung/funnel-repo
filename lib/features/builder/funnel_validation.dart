// 입력 검증 규칙 — 기획서 §8 그대로
//
// 모든 함수는 에러 문구(String)을 반환, 정상이면 null을 반환.

import '../../data/models/block_item.dart';
import '../../data/models/funnel_block.dart';

abstract final class FunnelValidation {
  // 길이 한계
  static const int nameMax = 30;
  static const int subtitleMax = 50;
  static const int blockTitleMax = 40;
  static const int blockDescMax = 60;
  static const int platformMax = 20;
  static const int itemTitleMax = 40;
  static const int itemSubtitleMax = 40;
  static const int tagMax = 20;
  static const int tagsMax = 8;
  static const int blocksMax = 8;
  static const int itemsMax = 10;

  static String? funnelName(String value) {
    final v = value.trim();
    if (v.isEmpty) return '이름을 입력해 주세요';
    if (v.length > nameMax) return '이름은 최대 $nameMax자까지';
    return null;
  }

  static String? funnelSubtitle(String value) {
    final v = value.trim();
    if (v.length > subtitleMax) return '부제는 최대 $subtitleMax자까지';
    return null;
  }

  static String? blockTitle(String value) {
    final v = value.trim();
    if (v.isEmpty) return '제목을 입력해 주세요';
    if (v.length > blockTitleMax) return '제목은 최대 $blockTitleMax자까지';
    return null;
  }

  static String? blockDescription(String value) {
    if (value.length > blockDescMax) return '설명은 최대 $blockDescMax자까지';
    return null;
  }

  static String? platform(String value) {
    final v = value.trim();
    if (v.isEmpty) return '플랫폼 이름을 입력해 주세요';
    if (v.length > platformMax) return '플랫폼은 최대 $platformMax자까지';
    return null;
  }

  /// http(s) 스킴만 허용 (url_launcher 호환).
  static String? url(String value, {bool allowEmpty = false}) {
    final v = value.trim();
    if (v.isEmpty) return allowEmpty ? null : '링크를 입력해 주세요';
    final uri = Uri.tryParse(v);
    if (uri == null || !uri.hasAbsolutePath && uri.host.isEmpty) {
      return '올바른 링크가 아닙니다';
    }
    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      return '올바른 링크가 아닙니다';
    }
    return null;
  }

  static String? itemTitle(String value) {
    final v = value.trim();
    if (v.isEmpty) return '제목을 입력해 주세요';
    if (v.length > itemTitleMax) return '제목은 최대 $itemTitleMax자까지';
    return null;
  }

  static String? itemSubtitle(String value) {
    if (value.length > itemSubtitleMax) {
      return '부제는 최대 $itemSubtitleMax자까지';
    }
    return null;
  }

  static String? tag(String value) {
    final v = value.trim();
    if (v.isEmpty) return null;
    if (v.length > tagMax) return '태그는 최대 $tagMax자까지';
    return null;
  }

  static String? blocksList(List<FunnelBlock> blocks) {
    if (blocks.isEmpty) return '최소 1개의 블록이 필요합니다';
    if (blocks.length > blocksMax) return '블록은 최대 $blocksMax개까지';
    return null;
  }

  static String? itemsList(List<BlockItem> items) {
    if (items.length > itemsMax) return '아이템은 최대 $itemsMax개까지';
    return null;
  }
}
