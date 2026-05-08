// Spotify / YouTube / 밀리의 서재 https 링크를 네이티브 앱에서 열기 위한 후보 URI 목록.
// 순서: 앱 전용 스킴 → 원본 https (앱 미설치 시 브라우저/폴백).

import 'package:flutter/foundation.dart';

/// 동일 URL 중복 제거하며 후보 나열.
List<Uri> nativeLaunchCandidates(String rawUrl) {
  final parsed = Uri.tryParse(rawUrl.trim());
  if (parsed == null || !parsed.hasScheme) {
    return [Uri.parse(rawUrl)];
  }

  if (parsed.scheme != 'http' && parsed.scheme != 'https') {
    return [parsed];
  }

  final out = <Uri>[];
  void addUnique(Uri u) {
    if (out.every((e) => e.toString() != u.toString())) {
      out.add(u);
    }
  }

  final spotify = _spotifyFromHttps(parsed);
  if (spotify != null) addUnique(spotify);

  final youtube = _youtubeFromHttps(parsed);
  if (youtube != null) addUnique(youtube);

  final millie = _millieFromHttps(parsed);
  if (millie != null) addUnique(millie);

  addUnique(parsed);
  return out;
}

// ── Spotify: https://open.spotify.com/... → spotify:... ─────────────

Uri? _spotifyFromHttps(Uri u) {
  final host = u.host.toLowerCase();
  if (host != 'open.spotify.com' && host != 'spotify.com') return null;

  var segs = u.pathSegments.where((s) => s.isNotEmpty).toList();
  while (segs.isNotEmpty && segs.first.startsWith('intl-')) {
    segs = segs.sublist(1);
  }

  if (segs.length >= 2) {
    final type = segs[0].toLowerCase();
    final id = segs[1];
    const types = {
      'track',
      'album',
      'playlist',
      'artist',
      'episode',
      'show',
    };
    if (types.contains(type) && id.isNotEmpty) {
      return Uri.parse('spotify:$type:$id');
    }
  }

  if (segs.isNotEmpty && segs[0].toLowerCase() == 'search') {
    if (segs.length >= 2) {
      final q = segs.sublist(1).map(Uri.decodeComponent).join('/');
      return Uri.parse('spotify:search:${Uri.encodeComponent(q)}');
    }
    final q = u.queryParameters['q'];
    if (q != null && q.isNotEmpty) {
      return Uri.parse('spotify:search:${Uri.encodeComponent(q)}');
    }
  }

  return null;
}

// ── YouTube ───────────────────────────────────────────────────────

Uri? _youtubeFromHttps(Uri u) {
  final host = u.host.toLowerCase();

  if (host == 'youtu.be' && u.pathSegments.isNotEmpty) {
    final id = u.pathSegments.first;
    if (id.isNotEmpty) return _youtubeWatchUri(id);
  }

  if (host.endsWith('youtube.com') || host == 'youtube.com') {
    final v = u.queryParameters['v'];
    if (v != null && v.isNotEmpty) {
      return _youtubeWatchUri(v);
    }

    final segs = u.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segs.length >= 2 && segs[0].toLowerCase() == 'shorts') {
      final id = segs[1];
      if (id.isNotEmpty) return _youtubeWatchUri(id);
    }

    if (segs.isNotEmpty && segs[0].toLowerCase() == 'results') {
      final q = u.queryParameters['search_query'];
      if (q != null && q.isNotEmpty) {
        return _youtubeSearchUri(q);
      }
    }
  }

  return null;
}

Uri _youtubeWatchUri(String videoId) {
  if (defaultTargetPlatform == TargetPlatform.android) {
    return Uri.parse('vnd.youtube:$videoId');
  }
  return Uri.parse('youtube://www.youtube.com/watch?v=$videoId');
}

Uri _youtubeSearchUri(String query) {
  final enc = Uri.encodeQueryComponent(query);
  return Uri.parse('youtube://www.youtube.com/results?search_query=$enc');
}

// ── 밀리의 서재 ────────────────────────────────────────────────────
// 공개 스킴 문서가 없어 Android는 intent + 패키지로 시도.
// iOS는 null → 원본 https + externalNonBrowserApplication(유니버설 링크).

Uri? _millieFromHttps(Uri u) {
  final host = u.host.toLowerCase();
  if (!host.endsWith('millie.co.kr')) return null;

  if (defaultTargetPlatform != TargetPlatform.android) return null;

  final path = u.path.isEmpty ? '/' : u.path;
  final pathAndQuery = u.hasQuery ? '$path?${u.query}' : path;
  final intent =
      'intent://$host$pathAndQuery#Intent;scheme=https;package=kr.co.millie.millieshelf;end';
  return Uri.parse(intent);
}
